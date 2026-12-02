"use client";

import { useCallback, useEffect, useState, type FormEvent } from "react";
import { useI18n } from "@/components/locale-provider";

type Location = { id: string; code: string; name: string; sectorCode: string; isActive: boolean };
type Product = { id: string; displayName: string; status: string };
type Unit = { id: string; code: string; name: string; symbol: string | null };
type DraftResult = { id: string; status: string; version: number; lineCount: number; stockPosted: boolean; message: string };
type TransferRow = {
  id: string; sourceLocationId: string; sourceLocationCode: string; sourceLocationName: string;
  destinationLocationId: string;
  destinationLocationCode: string; destinationLocationName: string;
  status: string; reason: string | null; requestedBySubject: string; approvedBySubject: string | null;
  requestedAtUtc: string; approvedAtUtc: string | null; updatedBySubject: string; updatedAtUtc: string;
  version: number; lineCount: number;
};
type TransferLine = {
  id: string; productId: string; productName: string; unitId: string; unitCode: string;
  quantity: number; lotNumber: string | null; expiryDate: string | null;
};
type TransferDetail = TransferRow & { lines: TransferLine[] };
type TransferList = { total: number; page: number; pageSize: number; items: TransferRow[] };
type Action = "submit" | "send-for-approval" | "approve" | "reject" | "cancel";
type LineInput = { productId: string; unitId: string; quantity: string; lotNumber: string; expiryDate: string };
type EditState = { id: string; version: number };

const actionLabels: Record<Action, string> = {
  submit: "Submit",
  "send-for-approval": "Send for approval",
  approve: "Approve",
  reject: "Reject",
  cancel: "Cancel"
};

const actionsFor = (status: string): Action[] =>
  status === "Draft" ? ["submit", "cancel"] :
  status === "Submitted" ? ["send-for-approval", "cancel"] :
  status === "PendingApproval" ? ["approve", "reject", "cancel"] : [];

const emptyLine = (productId = "", unitId = ""): LineInput =>
  ({ productId, unitId, quantity: "1", lotNumber: "", expiryDate: "" });

async function payload<T>(response: Response): Promise<T> {
  const body = await response.json().catch(() => null);
  if (!response.ok) throw new Error(body?.error ?? body?.title ?? body?.detail ?? `Request failed (${response.status}).`);
  return body as T;
}

export default function StockTransferDraftManager() {
  const { t, formatDate } = useI18n();
  const [locations, setLocations] = useState<Location[]>([]);
  const [products, setProducts] = useState<Product[]>([]);
  const [units, setUnits] = useState<Unit[]>([]);
  const [transfers, setTransfers] = useState<TransferRow[]>([]);
  const [sourceLocationId, setSourceLocationId] = useState("");
  const [destinationLocationId, setDestinationLocationId] = useState("");
  const [reason, setReason] = useState("");
  const [lines, setLines] = useState<LineInput[]>([emptyLine()]);
  const [editing, setEditing] = useState<EditState | null>(null);
  const [statusFilter, setStatusFilter] = useState("");
  const [loading, setLoading] = useState(true);
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState("");
  const [historyError, setHistoryError] = useState("");
  const [historyLoading, setHistoryLoading] = useState(false);
  const [historyBlocked, setHistoryBlocked] = useState(false);
  const [result, setResult] = useState<DraftResult | null>(null);
  const [notice, setNotice] = useState("");
  const [detail, setDetail] = useState<TransferDetail | null>(null);
  const [detailLoadingId, setDetailLoadingId] = useState("");
  const [busyId, setBusyId] = useState("");
  const [rejectingId, setRejectingId] = useState("");
  const [rejectReason, setRejectReason] = useState("");

  const loadReferences = useCallback(async () => {
    setLoading(true);
    setError("");
    try {
      const [organizationResponse, productResponse, unitResponse] = await Promise.all([
        fetch("/api/organization", { cache: "no-store" }),
        fetch("/api/pharmacy/catalogue", { cache: "no-store" }),
        fetch("/api/pharmacy/catalogue/units", { cache: "no-store" })
      ]);
      if ([organizationResponse, productResponse, unitResponse].some(response => response.status === 401)) {
        window.location.assign("/login");
        return;
      }
      const [organization, productRows, unitRows] = await Promise.all([
        payload<{ locations?: Location[] }>(organizationResponse),
        payload<Product[]>(productResponse),
        payload<Unit[]>(unitResponse)
      ]);
      const activeLocations = (organization.locations ?? []).filter(location =>
        location.sectorCode === "PHARMACIES" && location.isActive);
      const draftProducts = productRows.filter(product => product.status === "Draft");
      setLocations(activeLocations);
      setProducts(draftProducts);
      setUnits(unitRows);
      setSourceLocationId(current => current || activeLocations[0]?.id || "");
      setDestinationLocationId(current => current || activeLocations.find(location => location.id !== activeLocations[0]?.id)?.id || "");
      setLines(current => current.map(line => ({
        ...line,
        productId: line.productId || draftProducts[0]?.id || "",
        unitId: line.unitId || unitRows[0]?.id || ""
      })));
    } catch (cause) {
      setError(cause instanceof Error ? cause.message : t("Transfer reference data could not be loaded."));
    } finally {
      setLoading(false);
    }
  }, [t]);

  const loadTransfers = useCallback(async (status: string) => {
    setHistoryLoading(true);
    setHistoryError("");
    try {
      const query = `?pageSize=50${status ? `&status=${encodeURIComponent(status)}` : ""}`;
      const response = await fetch(`/api/pharmacy/inventory/stock-transfers${query}`, { cache: "no-store" });
      if (response.status === 401) { window.location.assign("/login"); return; }
      if (response.status === 403) {
        setHistoryBlocked(true);
        setTransfers([]);
        return;
      }
      setHistoryBlocked(false);
      const data = await payload<TransferList>(response);
      setTransfers(data.items ?? []);
    } catch (cause) {
      setHistoryError(cause instanceof Error ? cause.message : t("Transfer history could not be loaded."));
    } finally {
      setHistoryLoading(false);
    }
  }, [t]);

  useEffect(() => { void loadReferences(); }, [loadReferences]);
  useEffect(() => { void loadTransfers(statusFilter); }, [loadTransfers, statusFilter]);

  function updateLine(index: number, patch: Partial<LineInput>) {
    setLines(current => current.map((line, i) => i === index ? { ...line, ...patch } : line));
  }

  function resetForm() {
    setEditing(null);
    setReason("");
    setResult(null);
    setError("");
    setLines([emptyLine(products[0]?.id ?? "", units[0]?.id ?? "")]);
  }

  async function saveForm(event: FormEvent<HTMLFormElement>) {
    event.preventDefault();
    setError("");
    setResult(null);
    setNotice("");
    const invalidLine = lines.some(line => !line.productId || !line.unitId ||
      !Number.isFinite(Number(line.quantity)) || Number(line.quantity) <= 0 || line.lotNumber.trim().length > 64);
    if (!sourceLocationId || !destinationLocationId || sourceLocationId === destinationLocationId ||
        !lines.length || lines.length > 100 || invalidLine || reason.trim().length > 500) {
      setError(t("Choose different active locations, at least one complete line, and enter a positive quantity."));
      return;
    }
    setSaving(true);
    try {
      const body = {
        sourceLocationId,
        destinationLocationId,
        reason: reason.trim() || null,
        lines: lines.map(line => ({
          productId: line.productId,
          unitId: line.unitId,
          quantity: Number(line.quantity),
          lotNumber: line.lotNumber.trim() || null,
          expiryDate: line.expiryDate || null
        })),
        ...(editing ? { version: editing.version } : {})
      };
      const response = await fetch(editing
        ? `/api/pharmacy/inventory/stock-transfers/${encodeURIComponent(editing.id)}`
        : "/api/pharmacy/inventory/stock-transfers", {
        method: editing ? "PUT" : "POST",
        headers: { "content-type": "application/json" },
        body: JSON.stringify(body)
      });
      if (response.status === 401) { window.location.assign("/login"); return; }
      const saved = await payload<DraftResult>(response);
      if (editing) {
        setNotice(`${t("Draft transfer request updated. No stock balance or movement was affected.")} (${t("Version")} ${saved.version})`);
        resetForm();
      } else {
        setResult(saved);
        setReason("");
        setLines([emptyLine(products[0]?.id ?? "", units[0]?.id ?? "")]);
      }
      await loadTransfers(statusFilter);
    } catch (cause) {
      setError(cause instanceof Error ? cause.message : t(editing ? "The transfer request could not be updated." : "Draft transfer request could not be saved."));
    } finally {
      setSaving(false);
    }
  }

  async function startEdit(row: TransferRow) {
    setError("");
    setNotice("");
    setDetailLoadingId(row.id);
    try {
      const response = await fetch(`/api/pharmacy/inventory/stock-transfers/${encodeURIComponent(row.id)}`, { cache: "no-store" });
      if (response.status === 401) { window.location.assign("/login"); return; }
      const loaded = await payload<TransferDetail>(response);
      if (loaded.status !== "Draft") throw new Error(t("Only Draft transfer requests can be edited."));
      setEditing({ id: loaded.id, version: loaded.version });
      setSourceLocationId(loaded.sourceLocationId);
      setDestinationLocationId(loaded.destinationLocationId);
      setReason(loaded.reason ?? "");
      setLines(loaded.lines.map(line => ({
        productId: line.productId,
        unitId: line.unitId,
        quantity: String(line.quantity),
        lotNumber: line.lotNumber ?? "",
        expiryDate: line.expiryDate ?? ""
      })));
      setResult(null);
    } catch (cause) {
      setError(cause instanceof Error ? cause.message : t("Transfer details could not be loaded."));
    } finally {
      setDetailLoadingId("");
    }
  }

  async function runAction(id: string, action: Action, rejectionReason?: string) {
    setBusyId(id);
    setHistoryError("");
    setNotice("");
    try {
      const response = await fetch(`/api/pharmacy/inventory/stock-transfers/${encodeURIComponent(id)}/${action}`, {
        method: "POST",
        headers: { "content-type": "application/json" },
        body: JSON.stringify(action === "reject" ? { reason: (rejectionReason ?? "").trim() } : {})
      });
      if (response.status === 401) { window.location.assign("/login"); return; }
      const body = await response.json().catch(() => null) as
        { error?: string; title?: string; detail?: string; status?: string } | null;
      if (!response.ok) throw new Error(body?.error ?? body?.title ?? body?.detail ?? t("The transfer request could not be updated."));
      setNotice(`${t("Request updated to")} ${t(body?.status ?? "")}. ${t("No stock was posted.")}`);
      setRejectingId("");
      setRejectReason("");
      if (detail?.id === id) setDetail(null);
      if (editing?.id === id) resetForm();
      await loadTransfers(statusFilter);
    } catch (cause) {
      setHistoryError(cause instanceof Error ? cause.message : t("The transfer request could not be updated."));
    } finally {
      setBusyId("");
    }
  }

  function chooseAction(id: string, action: Action) {
    if (action === "reject") {
      setRejectingId(id);
      setRejectReason("");
      return;
    }
    void runAction(id, action);
  }

  async function toggleDetail(id: string) {
    if (detail?.id === id) { setDetail(null); return; }
    setDetailLoadingId(id);
    setHistoryError("");
    try {
      const response = await fetch(`/api/pharmacy/inventory/stock-transfers/${encodeURIComponent(id)}`, { cache: "no-store" });
      if (response.status === 401) { window.location.assign("/login"); return; }
      setDetail(await payload<TransferDetail>(response));
    } catch (cause) {
      setHistoryError(cause instanceof Error ? cause.message : t("Transfer details could not be loaded."));
    } finally {
      setDetailLoadingId("");
    }
  }

  const canCompose = !loading && locations.length >= 2 && products.length > 0 && units.length > 0;

  return <section className="inventory-workspace-panel">
    <div className="inventory-section-heading">
      <div><p className="eyebrow">{t("LOCATION MOVEMENT")}</p><h2>{t("Stock transfers")}</h2>
        <p>{t("Create a non-posting draft request for warehouse-to-branch or direct branch-to-branch movement.")}</p></div>
      <span className="inventory-status-chip">{t("Draft request only")}</span>
    </div>
    <div className="inventory-gate" role="note">
      <span className="inventory-gate-icon">!</span>
      <div><strong>{t("No dispatch, receipt or stock posting is available here.")}</strong>
        <p>{t("This screen creates and edits Draft requests and records lifecycle states only. Approval creates Draft stock-movement rows. It does not dispatch, receive, change custody, create a stock balance or calculate transfer valuation. Lifecycle and professional approvals remain pending.")}</p>
      </div>
    </div>
    {error && <p className="form-error" role="alert">{t(error)}</p>}
    {result && <div className="inventory-panel" role="status">
      <strong>{t("Draft transfer request saved")}</strong>
      <p><code>{result.id}</code> · {t(result.status)} · {result.lineCount} {t("line")}</p>
      <p>{t(result.message)} {result.stockPosted ? t("Unexpected stock posting status; stop and report this result.") : ""}</p>
    </div>}
    <form className="receiving-draft-form" onSubmit={saveForm}>
      <div className="inventory-section-heading">
        <div><p className="eyebrow">{editing ? t("EDIT DRAFT") : t("NEW DRAFT")}</p>
          <h3>{editing ? t("Edit draft transfer request") : t("New draft transfer request")}</h3></div>
        {editing && <button type="button" className="subtle-button" onClick={resetForm}>{t("Cancel edit")}</button>}
      </div>
      <div className="receiving-draft-fields">
        <label>{t("Source location")}
          <select required value={sourceLocationId} onChange={event => setSourceLocationId(event.target.value)} disabled={loading || saving}>
            <option value="">{t("Select source")}</option>
            {locations.map(location => <option key={location.id} value={location.id}>{location.name} · {location.code}</option>)}
          </select>
        </label>
        <label>{t("Destination location")}
          <select required value={destinationLocationId} onChange={event => setDestinationLocationId(event.target.value)} disabled={loading || saving}>
            <option value="">{t("Select destination")}</option>
            {locations.filter(location => location.id !== sourceLocationId).map(location =>
              <option key={location.id} value={location.id}>{location.name} · {location.code}</option>)}
          </select>
        </label>
        <label>{t("Reason (optional)")}
          <input maxLength={500} value={reason} onChange={event => setReason(event.target.value)} disabled={loading || saving} />
        </label>
      </div>
      <div className="receiving-lines-heading">
        <h3>{t("Transfer lines")}</h3>
        <button type="button" className="subtle-button" disabled={!canCompose || lines.length >= 50}
          onClick={() => setLines(current => [...current, emptyLine(products[0]?.id ?? "", units[0]?.id ?? "")])}>{t("Add line")}</button>
      </div>
      {lines.map((line, index) => <div className="transfer-draft-line" key={index}>
        <label>{t("Draft catalogue product")}
          <select required value={line.productId} onChange={event => updateLine(index, { productId: event.target.value })} disabled={loading || saving}>
            <option value="">{t("Select product")}</option>
            {products.map(product => <option key={product.id} value={product.id}>{product.displayName}</option>)}
          </select>
        </label>
        <label>{t("Unit of measure")}
          <select required value={line.unitId} onChange={event => updateLine(index, { unitId: event.target.value })} disabled={loading || saving}>
            <option value="">{t("Select unit")}</option>
            {units.map(unit => <option key={unit.id} value={unit.id}>{unit.code}</option>)}
          </select>
        </label>
        <label>{t("Requested quantity")}
          <input type="number" min="0.000001" step="any" required value={line.quantity}
            onChange={event => updateLine(index, { quantity: event.target.value })} disabled={loading || saving} />
        </label>
        <label>{t("Lot number (optional)")}
          <input maxLength={64} value={line.lotNumber} onChange={event => updateLine(index, { lotNumber: event.target.value })} disabled={loading || saving} />
        </label>
        <label>{t("Expiry date (optional)")}
          <input type="date" value={line.expiryDate} onChange={event => updateLine(index, { expiryDate: event.target.value })} disabled={loading || saving} />
        </label>
        <button type="button" className="receiving-remove-line" aria-label={t("Remove line")}
          disabled={lines.length === 1 || saving} onClick={() => setLines(current => current.filter((_, i) => i !== index))}>×</button>
      </div>)}
      <div className="receiving-draft-actions">
        <small>{t("Only active Pharmacies locations, existing Draft catalogue products and registered units can be selected. The API enforces Administrator permission for draft edits.")}</small>
        <button type="submit" className="primary-button" disabled={loading || saving || !canCompose}>
          {saving ? t("Saving…") : editing ? t("Update draft transfer request") : t("Save draft transfer request")}
        </button>
      </div>
      {!loading && !canCompose &&
        <p className="inventory-empty">{t("Two active pharmacy locations, one Draft catalogue product and one unit are required before a draft request can be created.")}</p>}
      {loading && <p className="loading-state">{t("Loading transfer reference data…")}</p>}
    </form>

    <div className="receiving-draft-list-heading">
      <h3>{t("Transfer requests")}</h3>
      <div className="table-actions">
        <select aria-label={t("Filter by status")} value={statusFilter} onChange={event => setStatusFilter(event.target.value)}>
          <option value="">{t("All statuses")}</option>
          {["Draft", "Submitted", "PendingApproval", "Approved", "Rejected", "Cancelled"].map(value =>
            <option key={value} value={value}>{t(value)}</option>)}
        </select>
        <button type="button" className="subtle-button" onClick={() => void loadTransfers(statusFilter)} disabled={historyLoading}>{t("Refresh")}</button>
      </div>
    </div>
    {notice && <p className="form-success" role="status" aria-live="polite">{notice}</p>}
    {historyError && <p className="form-error" role="alert">{t(historyError)}</p>}
    {historyBlocked
      ? <div className="inventory-empty-state compact-empty"><h3>{t("Transfer history requires the Administrator role")}</h3>
        <p>{t("Read access is fail-closed until an owner-approved, location-scoped permission matrix exists. Draft creation and lifecycle commands use the same Administrator policy.")}</p></div>
      : historyLoading ? <p className="loading-state">{t("Loading transfer requests…")}</p>
      : transfers.length
        ? <div className="register-table-wrap"><table className="register-table">
          <thead><tr><th>{t("Requested")}</th><th>{t("Route")}</th><th>{t("Lines")}</th><th>{t("Status")}</th><th>{t("Actions")}</th></tr></thead>
          <tbody>{transfers.map(row => <tr key={row.id}>
            <td>{formatDate(row.requestedAtUtc)}</td>
            <td><strong>{row.sourceLocationName}</strong> <small>{row.sourceLocationCode}</small> → <strong>{row.destinationLocationName}</strong> <small>{row.destinationLocationCode}</small></td>
            <td>{row.lineCount}</td>
            <td><span className="inventory-status-chip">{t(row.status)}</span></td>
            <td><div className="table-actions">
              <button type="button" className="table-action" disabled={detailLoadingId === row.id} onClick={() => void toggleDetail(row.id)}>
                {detail?.id === row.id ? t("Close") : t("Details")}
              </button>
              {row.status === "Draft" && <button type="button" className="table-action" disabled={busyId === row.id}
                onClick={() => void startEdit(row)}>{t("Edit")}</button>}
              {actionsFor(row.status).map(action => <button key={action} type="button" className={"table-action" + (action === "cancel" ? " danger-action" : "")}
                disabled={busyId === row.id || editing?.id === row.id} onClick={() => chooseAction(row.id, action)}>{t(actionLabels[action])}</button>)}
            </div></td>
          </tr>)}</tbody>
        </table></div>
        : <div className="inventory-empty-state compact-empty"><h3>{t("No transfer requests yet")}</h3>
          <p>{t("Saved draft requests will appear here with their lifecycle state. Approval creates Draft movement rows only; no stock balance is affected.")}</p></div>}

    {rejectingId && <section className="inventory-panel" style={{ marginTop: 16 }} role="group" aria-label={t("Reject transfer request")}>
      <div className="inventory-panel-heading"><div><p className="eyebrow">{t("REJECTION")}</p><h3>{t("Reject transfer request")}</h3></div>
        <button type="button" className="subtle-button" onClick={() => { setRejectingId(""); setRejectReason(""); }}>{t("Close")}</button></div>
      <form className="location-form catalogue-form" onSubmit={event => { event.preventDefault(); void runAction(rejectingId, "reject", rejectReason); }}>
        <label>{t("Rejection reason")}<input required maxLength={500} value={rejectReason} onChange={event => setRejectReason(event.target.value)} /></label>
        <button className="primary-button" type="submit" disabled={busyId === rejectingId || !rejectReason.trim()}>{t("Confirm rejection")}</button>
      </form>
    </section>}

    {detail && <section className="inventory-panel" style={{ marginTop: 16 }}>
      <div className="inventory-panel-heading"><div><p className="eyebrow">{t("TRANSFER DETAIL")}</p><h3>{detail.sourceLocationName} → {detail.destinationLocationName}</h3></div>
        <button type="button" className="subtle-button" onClick={() => setDetail(null)}>{t("Close")}</button></div>
      <p className="catalogue-footer-note"><strong>{t("Status")}:</strong> {t(detail.status)} · <strong>{t("Version")}:</strong> {detail.version} · <strong>{t("Requested by")}:</strong> {detail.requestedBySubject} · <strong>{t("Updated")}:</strong> {formatDate(detail.updatedAtUtc)}{detail.reason ? <> · <strong>{t("Reason")}:</strong> {detail.reason}</> : null}</p>
      <div className="register-table-wrap"><table className="register-table">
        <thead><tr><th>{t("Product")}</th><th>{t("Unit")}</th><th>{t("Quantity")}</th><th>{t("Lot number")}</th><th>{t("Expiry date")}</th></tr></thead>
        <tbody>{detail.lines.map(line => <tr key={line.id}>
          <td>{line.productName}</td><td>{line.unitCode}</td><td>{line.quantity}</td><td>{line.lotNumber ?? "—"}</td><td>{line.expiryDate ?? "—"}</td>
        </tr>)}</tbody>
      </table></div>
    </section>}
  </section>;
}
