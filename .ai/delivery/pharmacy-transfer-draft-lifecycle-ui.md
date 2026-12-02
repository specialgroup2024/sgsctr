# Pharmacy transfer draft lifecycle UI

- Status: implemented increment; technical evidence recorded below. **Not** a transfer-lifecycle policy approval, security acceptance or release.
- Date: 2026-12-02
- Branch: `feat/pharmacy-transfer-draft-lifecycle-ui` (not merged; rebuilt only into the local Development compose stack for verification).
- Baseline: master `7883222`; prior increment `fbebfec` (draft-only create UI).
- Related gates: Q53 (transfer lifecycle/custody policy) and Q22/Q64 (role and location permission matrix) remain **open**.

## Scope delivered

1. **Deny-by-default read authorization.** Transfer list and detail reads now require the same
   Administrator policy already applied to receipt-draft reads and transfer commands. Previously any
   authenticated account could list every transfer (source/destination, actors, quantities), which was
   broader than the write policy and inconsistent with the receipt-draft API.
2. **BFF read/command routes.** Added same-origin, session-refreshing proxies for list (filters
   passthrough), detail, and an allowlisted action route (`submit`, `send-for-approval`, `approve`,
   `reject`, `cancel`). UUID and action values are validated before the upstream path is built.
3. **Draft lifecycle UI.** The Stock Transfers tab now lists requests with status filtering, shows line
   detail, and exposes only the transitions the existing API already implements. Rejection requires a
   reason. Every action result reports that no stock was posted.
4. **TypeScript fix.** Removed the duplicate `Select unit` catalogue key that failed `tsc --noEmit`
   on master after commit `521e1d8`.
5. **Paging defect fix.** The list endpoint declared non-nullable `int page, int pageSize`, which made
   both query parameters mandatory and returned HTTP 400 for the UI's request (`?pageSize=50` without
   `page`). They are now nullable and default to page 1 / 50. This was found by the new HTTP test.
6. **End-to-end authorization tests.** Added `Microsoft.AspNetCore.Mvc.Testing` 10.0.4 (test-only) with
   a Testcontainers PostgreSQL 18 fixture that hosts the real API, applies migrations and uses a
   deterministic test authentication scheme. Tests assert anonymous → 401, authenticated non-Administrator
   → 403, and Administrator → 200 with a paged payload.
7. **Multi-line drafts.** The composer now supports 1-50 line editors (product, unit, quantity, lot,
   expiry) instead of a single fixed line; the API already accepted up to 100 lines.
8. **Committed browser smoke test.** `web/transfer-smoke.mjs` seeds its own Draft product/unit, drives create → edit → detail, checks EN/AR/RTL layout and overflow, and is wired into `.github/workflows/dotnet-foundation.yml` after the RTL checks with screenshot evidence upload. It works with authentication enabled (seeded admin credentials) or disabled.
9. **Draft editing with optimistic concurrency.** `PUT /{id}` replaces a Draft's locations, reason and
   lines only while it is still Draft and the supplied `version` matches. The server increments
   `Version` (new concurrency-token column, additive migration `20261202123434_StockTransferRequestVersion`),
   audits `StockTransferRequestUpdated`, and returns 409 for stale or post-submission edits.

## What this does not do

- No dispatch, receipt, in-transit, custody, discrepancy, return, valuation or GL posting.
- Approval still creates **Draft** `StockMovement` rows only (existing server behavior); no balance changes.
- No per-user/location-scoped read model. Read access is Administrator-only until an owner-approved
  permission matrix exists; therefore the history is not exposed to branch users yet.
- No new transfer statuses, limits, separation-of-duties policy or approval thresholds beyond the
  server rules already merged in INV-04.
- No migration or schema change.

## Evidence inspected

- `src/Sgsctr.Api/PharmacyInventory/PharmacyStockTransferExtensions.cs` (routes, manager policy,
  draft movement creation, draft-only response messages).
- `src/Sgsctr.Api/PharmacyInventory/PharmacyReceiptDraftExtensions.cs` (Administrator-gated reads used
  as the consistency baseline).
- `.ai/architecture/pharmacy-transfer-api-contract.md` ("apply row-level filtering", deny by default).
- `.ai/quality/pharmacy-stock-transfer-acceptance.md` (AT-10 unauthorized location, AT-11 SoD).
- `web/app/pharmacies/inventory/ReceivingDraftManager.tsx` and existing BFF helpers for conventions.

## Verification executed (2026-12-02, this working tree)

| Command | Result |
|---|---|
| `dotnet build Sgsctr.slnx --configuration Release` | Passed, 0 errors, 2 pre-existing warnings |
| `dotnet test Sgsctr.slnx --configuration Release` | Passed 171/171 (3 access-rule + 4 HTTP tests, including draft edit/concurrency) |
| `cd web && npm run typecheck` | Passed (was failing on master) |
| `cd web && npm run build` | Passed; new API routes emitted |
| `cd web && node ../scripts/check-i18n.mjs` | Passed |
| `python3 scripts/check_ai_governance.py` | Passed |
| `python3 scripts/ai_context_index.py --check` | Passed after regeneration |
| `python3 scripts/check_markdown_line_limit.py` | **Fails** on vendored `.agents/skills/**` and untracked `.opencode/**` Markdown added by `7883222` |
| `python3 scripts/check_markdown_links.py` | **Fails** on 4 anchors inside `.agents/skills/**/references/shared/*.md` |
| `cd web && node transfer-smoke.mjs` (local rebuilt stack) | Passed: create → edit → detail, AR/RTL, no overflow |
| Playwright (Chromium 140) against the rebuilt stack | Passed: EN desktop create → edit → detail; AR/RTL desktop; EN mobile; no overflow, no console errors |

The two Markdown failures are pre-existing at baseline `7883222`, not introduced by this increment.
They need an owner decision: either the agent-tooling corpora are declared out of scope for
project-documentation checks, or the skill copies are restructured. The checkers were not weakened.

## Runtime verification (local Development, 2026-12-02)

- Rebuilt `sgsctr-api` and `sgsctr-web` from this branch and recreated the compose services; the PostgreSQL 18 data volume was retained.
- API startup applied `20261202123434_StockTransferRequestVersion`; `__EFMigrationsHistory` contains 19 rows and `/health/ready` reported healthy before web start.
- Playwright drove `http://localhost:3000/pharmacies/inventory` → Stock transfers: created a draft, edited it to quantity 3 (version 1→2), opened details, and checked AR/RTL and 390px viewports. No console errors; no horizontal overflow.
- Database assertions after the run: newest `StockTransferRequests` row `Draft` with `Version = 2`; `StockMovements` linked to transfer requests = 0; audit actions `StockTransferRequestCreated` and `StockTransferRequestUpdated` present.
- The verification seeded local Development catalogue/unit and draft transfer rows; they are Development-only records, not fixtures or production data.
- This is one Development observation, not staging/production deployment evidence. No merge or release occurred.

## CI workflow repair

While wiring the browser check it was found that `.github/workflows/dotnet-foundation.yml` at HEAD did **not parse as YAML**: the BuildKit/`Start API` step had been truncated and an entire diagnostic job was duplicated, so GitHub Actions could not have scheduled this workflow. The file was repaired back to two valid jobs (`build-and-smoke-test`, `appdbcontext-model-parity-diagnostic`) with the runtime steps intact, then the transfer smoke step was added. YAML parsing was validated locally; the first real CI run remains to be observed.

## CI evidence and authentication fix (2026-12-02)

- PR **#122** (`Restore CI workflow and scope documentation checks (Q67)`) triggered the repaired workflow. Run `46894399879`: **Documentation integrity passed**, **Web quality passed**, .NET tests/build passed, and the new workflow started the compose stack successfully. The run then failed at the **pre-existing** `rtl-smoke.mjs` step because the sign-in page returned `invalid_credentials`.
- Root cause: when `Authentication:Enabled=true`, the application-wide fallback policy also applied to the Identity API's own credential endpoints (`/login`, `/register`, `/refresh`, password reset/confirmation). They had no `AllowAnonymous` metadata, so `POST /api/v1/auth/login` itself returned **401 with `WWW-Authenticate: Bearer`**. The seeded administrator existed; authentication was simply blocked. This is a pre-existing defect that would make any authentication-enabled deployment unusable; local Development had authentication disabled, which masked it.
- Fix in `Program.cs`: a group convention marks the seven credential endpoints anonymous; `/api/v1/auth/me` and `/api/v1/auth/manage/*` remain protected by the fallback policy.
- Added a regression test asserting the anonymous/protected metadata split. Suite now passes **172/172**.
- Verified locally against a rebuilt auth-enabled stack: login returns `200` with a Bearer token; `/auth/me` is `401` anonymous and `200` with the token; anonymous transfer reads are `401`. `web/transfer-smoke.mjs` passed with authentication enabled (including localized sign-in) and with authentication disabled.
- The CI rerun on the fix is pending; no pass is claimed until observed.

## Residual risks

- The HTTP fixture still substitutes a test authentication scheme; real Identity login is covered by
  the CI RTL/transfer browser runs and the local auth-enabled verification above, not by the API fixture.
- The location-scoped permission model is still unapproved (Q22/Q64).
- Reject/approve concurrency and idempotency remain unimplemented (AT-14/AT-15) and were not touched;
  only draft edits use the new version token.
- The draft edit test covers create → edit → stale edit → submit → edit-after-submit; it does not cover
  two concurrent edits racing on the same version (the database constraint is exercised indirectly).
- The action buttons assume the logged-in user is the Administrator; a non-Administrator sees the
  fail-closed message instead of a location-scoped subset.
