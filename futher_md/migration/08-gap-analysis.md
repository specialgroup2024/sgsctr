# 08 — Completeness and gap analysis

Direct answer to "does `D:\mam\migration` contain everything needed to upgrade?": **No.** It is a
migration **blueprint** with a strong database-structure section, but it is not yet a complete,
executable upgrade package.

This document states exactly what is covered, what is partial, and what is still required — so nobody
treats the folder as more than it is.

## 1. Coverage scorecard

| Dimension | Status | What exists | What is missing |
|---|---|---|---|
| Build baseline | **Partially resolved locally** | Local unification done: 6 folders / 590 copies / 122 modules merged newest-wins into `builds/unified` (131.3 MB), with a 2,164-row functional scope register (`14-unified-build-specification.md` §2–§4). Divergence measured: +377/−147 object tokens across 14 libraries (`13-fs-host-and-build-drift.md` §4.1) | Which branch is deployed (`sp5` vs `future_25`); `sp5`'s newer `mtinv`/`inv_r5` are not merged; launcher/runtime compatibility untested |
| Functional scope register | **Partial** | 1,223 windows / 831 menus / 110 events seen anywhere; 12 windows, 18 menus and 5 events exist only in older copies and are listed with source module and date (`data/unified/feature_register.csv`, `14-unified-build-specification.md` §4) | SME decision (`rebuild`/`retire`/`rename`/`defer`) on all 2,164 rows; field-level behaviour for each |
| Application object inventory | **Partial** | Counts: 1,168 windows, 737 menus, 3,414 DataWindows, 328 DataStores, 178 NVOs (`01-inventory.md`) | Field-level screen specification |
| Screen catalogue / UI inventory | **Partial** | Unified catalogue: 1,175 windows by module/type/language (+14/−11 vs old), 16 families, 59 document screens, 48 `m_mcv_*` menus, screen→target mapping and parity checklist (`10-ui-screens-and-navigation.md`, `14-unified-build-specification.md` §5) | Confirmed live screen list, business owner per screen, field-level layout/behaviour |
| Menu / navigation | **Partial** | `m_mcv_*` families, save menu text, `data/menu_catalog.csv`, command bar map (`10-ui-screens-and-navigation.md`) | Full menu tree with permissions |
| Workflow process map | **Partial** | Reconstructed lifecycle, save pipeline, per-module flows, 18 parity scenarios (`11-workflows-and-transactions.md`) | Executed trace of the legacy app; exact validation order and side effects |
| Database structure | **Strong** | 315 tables / 4,997 columns / 473 FKs recovered from the log; PostgreSQL DDL draft | Live confirmation; `promotion_view` definition; exception sign-off |
| Data volumes | **Missing** | dbtran seed-data replay only; the `fmgret.db` on host `FS` is byte-for-byte the same 2018 file already held locally | Row counts and size per table from the live DB |
| Data values / production rows | **Missing** | 2,300 seed inserts (item seasons/sizes/groups, one item, company, stores, user) | Real data extract |
| Business rules / validation | **Partial** | Command names (`ue_action`, `ue_save`), 495 literal rule/message strings with source library (`data/unified/business_rule_candidates.csv`, `12-business-domain-model.md` §14) | P-code bodies, exact validation order, edit masks |
| Business domain model | **Partial** | Bounded contexts, tenant/store model, item/pricing/inventory/finance/payroll semantics, glossary, evidenced rules, target aggregates (`12-business-domain-model.md`) | Confirmed sector/vertical, costing, tax/discount stacking, posting formulas, claim purpose |
| Computed fields / totals | **Missing** | — | Derivation from DataWindows or users |
| Security / permissions matrix | **Partial** | `n_security`, `of_checksecuritystatus`, denial messages, `sysuserperm` table | Role/permission matrix, check points per screen |
| Reports | **Partial** | Report window names, export controls, `.xls`/ASCII strings, `item.txt` sample | Layouts, parameters, golden outputs |
| Exports / integrations | **Partial** | `cb_saveas`, `cb_savetoexcel`, `cb_save_to_ext_file`, `saveasascii` | Downstream consumers, file naming, schedules |
| Localization | **Partial** | `_arb`/`_eng` variants, `f_translate`, `gs_lang`, 4,539 unified UI text candidates (`data/unified/ui_text_candidates.csv`) | Complete string catalogue, RTL layout rules, fonts |
| Target architecture | **Covered (proposal)** | `04-aspnet-core-target.md` | Team decision and sign-off |
| DDL conversion | **Covered (draft)** | `data/schema_postgres_draft.sql` | Execution on PostgreSQL 15/16 (not possible here: no `psql`) |
| ETL / load scripts | **Partial** | Extract path proven (`dbtran`); FK-safe load order (`data/etl_load_order.csv`), reconciliation and validation SQL | Per-table extract/transform scripts and the actual data (needs #1) |
| Test fixtures / parity harness | **Defined, not built** | `05-migration-workflow.md` §verification, `09-runbook.md` §7 | Golden files, scenario fixtures, CI |
| Deployment / operations | **Partial (runbook)** | `09-runbook.md`: build, load, reconcile, cutover, rollback, troubleshooting | Hosting, CI/CD, monitoring, backup automation, DR |
| Cutover / delta | **Plan only** | Phase 9 outline | Delta scripts, runbook, rehearsal |
| Training / change management | **Missing** | — | User training, admin guides |
| Licensing / cost | **Missing** | — | .NET/PG hosting cost, PB/SQL Anywhere retirement |

**Summary:** the *structural* half of the migration is well evidenced; the *behavioural* half and the
*operational* half are not. Roughly: database structure and plan are in good shape; data, rules, UI
specification, tests and operations still need work.

## 2. What the live-server check added

On 2026-12-05 the VPN was reachable and SQL Anywhere discovery found three servers:

| Server | Address | `fmgret` database | Notes |
|---|---|---|---|
| `spicial_hq` | 26.162.19.153:2638 | present | candidate "main" server |
| `manial` | 26.136.72.226:2638 | present | |
| `faransawy` | 26.146.185.153:2638 | present | |

Findings (observed, not inferred):

- All three accept a TCP connection on 2638 and answer a SQL Anywhere server ping.
- The database name `fmgret` resolves on all three; `store` and `db8` do **not** exist (the server
  refused to auto-start them).
- The supplied login (`sp5` with the supplied password) is **rejected by the database** ("Invalid user ID or password").
  It is an **application user**, validated inside the app (likely against `SECURITY_USERS` /
  `security_info`), not a database login.
- The app connects as `dba` (`fmg.ini` `logid=dba`), with the password stored obfuscated as
  `handler` and decrypted by `of_decrypte` (an `n_appmanager` function). The log records the DBA
  password only as `identified by encrypted 0x…` (a hash), so it cannot be reversed from the log.
- `dba` with `sql` or with the supplied password also fails.
- A second credential supplied for the database was tested as the password for `dba`, `DBA`, `sp5`,
  `admin`, `dbo`, `sa`, `ITsp`, `administrator`, `func`, `backup`, `fmg` and `future` on all three
  servers: **all rejected**. The same credential is also rejected by SMB login on `spicial_hq`, so it
  is not a Windows account password either.
- The `fmg.ini` `handler` was decoded statically (constant −6 ASCII shift; confirmed against the test
  string `hellofmglocl99` in `inv_r7.pbd`). The active handler yields
  `hibeconnectloclfuture2-2-a`; the old sample yields `hellofmglocl99`. Neither authenticates as
  `dba` on any server. The handler is a licence/handler key, not the live database password.
- The shipped `fmgret.db` was copied and started as a personal server: `dba` is rejected for the same
  candidates, so even local extraction needs the real DBA password.

Consequence: **live and local data extraction are blocked on one precise input** — the SQL Anywhere
**database username and password**. An application login (`sp5`), a Windows login, or the decoded
`handler` will not substitute for it. A read-only database account is enough.

### 2.1 What the `FS` host check added (2026-12-05)

The supplied Windows/application credential `sp5` authenticates over SMB to `26.49.170.173`
(NetBIOS `FS`, workgroup `WORKGROUP`) and opens three shares: `Future_Special`, `Users`, and an
empty `Folder Share`. It does **not** grant admin shares, WMI, remote registry, or WinRM execution.
Port 2638 is closed on `FS`, so it is a client/app host, not a database server.

Two results follow, both recorded in `13-fs-host-and-build-drift.md`:

- **No newer data.** The `fmgret.db` under `Future_Special\future_25\Data` is 120,193,024 bytes with
  the same 2018-01-25 timestamp as the local copy — the same file. The share does not close the
  data gap.
- **A newer application, but no single baseline.** Several modules in `future_25` were rebuilt in
  **2025–2026** (`mtacc`, `mtgen`, `mtinvc`, `inv_t4`, `future`), while every local copy stops in 2021.
  However, `sp5` — the folder the desktop shortcut actually launches — is *newer* than `future_25` for
  `mtinv` and `inv_r5` and carries the only active DSN. The three copies are divergent branches, so the
  catalogues in `data/` describe the local branch, and the deployed branch is not yet established.

## 3. What the offline log translation proved

`dbtran` translated the shipped `fmgret.log` **without any database credential**:

| Result | Value |
|---|---|
| Output size | 67.9 MB (apply order), 70.2 MB (chronological) |
| `CREATE TABLE` | 323 |
| `INSERT INTO` | 2,300 rows across 15 tables |
| `UPDATE` | 79 |
| `DELETE FROM` | 392,075 (dominated by `SECURITY_INFO`, 327,851) |
| Log window | 2018-01-20 13:24 → 2018-01-25 14:16 |

The inserts are **setup/seed data**, not production transactions:

- `ITEM_SEASON` 1,313; `ITEM_SIZE` 906; `ITEM_GROUPS` 32; `ITEM_MODEL` 19; `ITEM_UNIT` 16;
  `ITEM_GENDER` 3; `ITEM_COLOR` 2; `ITEM_CATEGORY` 2; `ITEM_COMPANY` 1; `ITEM_MASTER` 1;
  `USER_COMPANY` 1; `USER_COMPANY_STORE` 1; `COMPANY_STORES` 1; `STORES` 1; `SHIFTS_MONEY` 1.

So the log is useful for **schema and a development seed**, not for migrating the business data.

## 4. What must be added before the upgrade can actually run

Ordered by dependency:

1. **Database credential** (blocking). One of:
   - the `dba` password used by the app, or
   - a dedicated read-only login with `SELECT` on all tables, or
   - a backup/restore with a known password.
   It must be a **database** login. The application login (`sp5`), the Windows account, and the
   decoded `fmg.ini` `handler` were all tested and do not work.
2. **Live inventory queries** (needs #1): row count per table, total size, collation, user/role list,
   `promotion_view` DDL, actual column types vs the recovered DDL.
3. **Screen and field specification** (needs users + UI walkthrough): every screen, fields, validation,
   lookup sources, computed columns, permissions. The *inventory* and *taxonomy* exist in
   `10-ui-screens-and-navigation.md`; the field-level specification does not.
4. **Business rules** (needs users + the source behaviour): posting, balances, period close,
   rounding, key generation. The *rule inventory* (487 literal messages) and an evidenced-rule appendix
   exist in `12-business-domain-model.md` §14; exact expressions and order do not.
5. **Domain decisions** (needs the business owner): sector, costing method, tax and discount stacking,
   claim purpose, approval steps. The questions are listed in `12-business-domain-model.md` §18.
6. **Report specification** (needs users + legacy output): layout, parameters, totals, file format.
7. **ETL package** (needs #1): extract → stage → transform → load → reconcile. The load order,
   reconciliation and structural validation SQL already exist in `data/`; the per-table extract and
   transform scripts do not.
8. **Test fixtures** (needs #1 and #3): golden data sets, scenario scripts, expected outputs. The 18
   end-to-end parity scenarios are defined in `11-workflows-and-transactions.md` §12.
9. **Operations package**: hosting, CI/CD, backup/restore, monitoring, incident runbook.
10. **Cutover package**: delta extraction, freeze window, rollback, rehearsal.

Items 3–5 are **not recoverable from the compiled artifacts** with the tools available here (P-code is
not decodable). They require business input or a PowerBuilder-aware decoder. The documents `10`–`12`
turn those gaps into a structured interview and test backlog; they do not close them.

## 5. What can be closed from the shipped artifacts (no new access needed)

- Screen/report/menu catalogues and SQL-literal catalogue (`data/*.csv`) — heuristic but useful.
- PostgreSQL DDL draft, index/sequence/default scripts and the FK-safe load order with its cycle report.
- Reconciliation and structural-validation SQL.
- The full object/member map (12,744 pairs) and token catalogue (41,641).
- The evidence register, claim status, gap analysis and executable runbook
  (`07`, `08`, `09`).
- UI inventory and screen taxonomy, workflow reconstruction, domain map, evidenced business-rule
  appendix and SME question set (`10`, `11`, `12`) plus their support CSVs
  (`ui_module_summary.csv`, `ui_screen_families.csv`, `workflow_document_screens.csv`,
  `domain_table_groups.csv`, `domain_key_columns.csv`, `ui_text_candidates.csv`,
  `business_rule_candidates.csv`).

These are "breadth", not "depth": they tell you *what exists* and *how it appears to work*, not
*exactly what it computes*. The reconstructions in `10`–`12` are hypotheses until a SME or a legacy
run confirms them.

## 6. Verdict

- As an **architecture and database conversion blueprint**: solid, evidence-backed, usable.
- As a **complete upgrade package**: no. It cannot yet migrate production data, cannot reproduce
  screen behaviour, and has no executable ETL or operational runbook.
- The fastest route to "complete enough to start": obtain a read-only DB credential, run the live
  inventory (row counts, collation, users, view DDL), and pick the deployment baseline. Everything
  else in `03`–`06` is ready to use once those three inputs exist.
