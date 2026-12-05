# 05 — Migration workflow

A phase plan with hard gates. Each gate produces an artifact that can be reviewed; nothing advances on
"looks fine". Sizes are relative (S/M/L/XL), not calendar promises.

## Phase map

```
0 Baseline ─▶ 1 Scope ─▶ 2 Schema ─▶ 3 Data ─▶ 4 Domain ─▶ 5 Slice ─▶ 6 Framework
                                                                        │
                                             8 Reports ◀─ 7 Modules ◀───┘
                                                  │
                                                  ▼
                                          9 Parallel run ─▶ 10 Cutover
```

## Phase 0 — Baseline and freeze (S)

**Goal:** one authoritative build and a reproducible evidence set.

- [ ] Business owner confirms the deployed build (`future_25`, `future_25 old`,
      `future_25-Special`, `future Elshamy\future25`).
- [ ] Hash manifest of every in-scope file (SHA-256) and archive read-only.
- [ ] Archive `fmgret.db` + `fmgret.log` and record their hashes.
- [ ] Confirm SQL Anywhere client tools availability (`dbeng9`, `dbtran`, `dbunload`).
- [ ] Freeze change requests on the legacy app for the migration window.

**Evidence:** `data/pb_libraries.csv`, `ev_bd4e17d0…`.
**Gate G0:** signed baseline manifest; no build ambiguity remains.
**Rollback:** none needed.

## Phase 1 — Scope and inventory (M — mostly done)

**Goal:** decide what is in scope and collapse variants.

- [x] Object inventory by category (`01-inventory.md`).
- [x] Library families and sizes.
- [x] Schema inventory and type census.
- [ ] Screen catalogue: group 1,168 windows into ~business screens; mark report vs. entry vs.
      utility; tag `_arb`/`_eng`/`_old` variants for collapse.
- [ ] Module ownership: assign each `w_*` and `m_*` to a business owner.
- [ ] Exclude dead libraries (`*old`, `*RADY`, `-rady-`, duplicates).
- [ ] Confirm DataWindow inventory grouping (3,414 objects → screen-level query shapes).

**Gate G1:** approved scope list with counts; out-of-scope items named and justified.
**Risk:** token counts overstate distinct classes; catalogue must be confirmed by screen walks.

## Phase 2 — Schema on PostgreSQL (M)

**Goal:** an empty PG database that structurally matches the source.

- [x] Draft DDL generated (`data/schema_postgres_draft.sql`).
- [ ] Apply to PG 15/16; verify 315 tables / 4,997 columns / 296 PK / 473 FK.
- [ ] Resolve the 16 dropped defaults, 19 no-PK tables, 7 reserved-word columns, 1 spaced identifier.
- [ ] Decide identity strategy for the 3 `autoincrement` columns.
- [ ] Recreate `promotion_view` (definition not yet recovered — Unknown).
- [ ] Add FK indexes script.
- [ ] Set collation, timezone policy, roles.

**Gate G2:** `information_schema` counts match; exception register has a decision per item.
**Rollback:** drop the schema; source untouched.

## Phase 3 — Data migration (L, blocked)

**Goal:** all in-scope rows in PostgreSQL, reconciled.

- [ ] Obtain DBA credentials, or validate `dbtran` replay, or restore a backup with known credentials.
- [ ] Per-table CSV extract (UTF-8, explicit column order, untrimmed `char`).
- [ ] Record per-table row count and CSV hash.
- [ ] Load with FK triggers disabled, then validate.
- [ ] Reset sequences; `ANALYZE`.
- [ ] Reconcile: row counts exact, per-table checksum, numeric totals, date ranges, distinct code
      counts.

**Gate G3:** 100% of in-scope tables reconciled; zero unexplained differences.
**Blocker:** DBA password is a one-way hash (`03-database-postgresql.md` §8).

## Phase 4 — Domain and data access (L)

**Goal:** EF Core model + repositories that the web layer can use.

- [ ] Generate entities from the migrated schema; review naming and types.
- [ ] Map `char(n)`, `numeric(p,s)`, `timestamp`, `date`, `time` explicitly.
- [ ] Implement `IAppContext` (company, fiscal year, user, culture).
- [ ] Implement audit interceptor (`sec_insert_*`, `sec_update_*`).
- [ ] Implement optimistic concurrency policy (matching source behaviour).
- [ ] Implement key allocation after `newcodes` behaviour is understood.
- [ ] Seed a reference company for development.

**Gate G4:** integration tests against Testcontainers PostgreSQL cover CRUD for the first 10 tables;
audit columns verified.
**Risk:** key generation; resolve before screens are built.

## Phase 5 — Vertical slice (M)

**Goal:** one complete screen through every layer, used to validate the architecture.

Pick **Item Master** (`item_master`, 104 columns; `inv_*` libraries; save path observed).

- [ ] List page with search/query (`ue_query` equivalent).
- [ ] Detail page (header + child tabs: prices, units, stores).
- [ ] Save pipeline with pre/post hooks and security check.
- [ ] CSV/xlsx export (replaces `cb_saveas` behaviour for this screen).
- [ ] Parity fixture: seed rows, perform create/edit/delete, compare with expected outputs.
- [ ] Load test with the production row count.

**Gate G5:** product owner signs off the slice; performance within agreed budget; no open P1 defects.
**Why here:** the slice proves the framework before 100+ screens depend on it.

## Phase 6 — Framework replication (L)

**Goal:** shell, navigation, security, localization, grids.

- [ ] Layout with RTL/LTR support.
- [ ] Menu tree from permission-filtered configuration (replaces 48 `m_mcv_*` menus).
- [ ] `MasterDetailPage` + `MasterGrid`/`DetailGrid` components.
- [ ] Command handlers: New, Edit, Delete, Save, SaveSilent, Query, ClearQuery, Retrieve.
- [ ] Pre/post save pipeline with named behaviours.
- [ ] Authorization policies + denial messages.
- [ ] Resource files for Arabic and English.
- [ ] Global error handling and `dberror` equivalent.

**Gate G6:** framework acceptance tests pass for both cultures; a second screen is built with no
framework changes.

## Phase 7 — Module port (XL, iterative)

Order by business value and dependency:

1. **Master data** — items, units, groups, prices, customers, vendors, employees, company setup
   (`mtinv`, `mtacc`, `mtinvd` families).
2. **Inventory transactions** — issue/receipt/transfer/adjust (`inv_*`, 42 libraries, largest area).
3. **Sales** (`sal_*`) and **Purchasing** (`pur_*`).
4. **Accounting / GL** (`acc_*`, `gen_*`).
5. **Fixed assets** (`fas_*`).
6. **Payroll** (`pay_*`).
7. **Reports** (see Phase 8).

Per module:

- [ ] Screen catalogue and acceptance criteria.
- [ ] Domain rules extracted with business owners + fixture data.
- [ ] Pages built on the Phase 6 framework.
- [ ] Golden-file tests for exports and postings.
- [ ] UAT with representative data.

**Gate G7 (per module):** UAT sign-off; reconciliation report for postings/balances.
**Parallel run:** keep the legacy module available until the module's reconciliation passes.

## Phase 8 — Reports and exports (L)

- [ ] Inventory of report windows (`w_*_report*`, `cb_saveas`/`cb_savetoexcel` families).
- [ ] Rebuild each report on the shared report model.
- [ ] Golden-file comparisons for xlsx/CSV/PDF.
- [ ] Replace `saveasascii` CSV dialect exactly where downstream consumers depend on it.

**Gate G8:** every report has a golden file and an owner acceptance.

## Phase 9 — Parallel run and cutover (L)

- [ ] Dual-run read-only comparisons for one full accounting period.
- [ ] Data delta scripts (records created in legacy after the initial load).
- [ ] Cutover rehearsal with a timed runbook.
- [ ] Rollback plan (legacy remains runnable; PG snapshot).
- [ ] Freeze, final delta, switch, smoke tests.

**Gate G9:** zero unexplained reconciliation differences for the period; rollback rehearsed.

## Phase 10 — Decommission (S)

- [ ] Read-only archive of the legacy app + DB.
- [ ] Export final data set.
- [ ] Retire PB runtime and SQL Anywhere licences.

## Verification harness (runs from Phase 2 onward)

| Layer | Method | Tool |
|---|---|---|
| Schema | Count/constraint comparison | SQL against `information_schema` |
| Data | Row counts + checksums + totals | SQL scripts per table |
| SQL behaviour | Golden statement corpus | `Future.ParityTests` |
| Command behaviour | Scenario fixtures (create/edit/delete/save/silent save) | Integration tests |
| UI | Screenshot/DOM fixtures per screen and culture | Playwright |
| Reports | Golden xlsx/CSV/PDF files | File comparison |
| Runtime (legacy) | Controlled replay capture | REA `compare_process_captures` when available |

## Effort and dependency notes

| Phase | Size | Depends on | Critical path |
|---|---|---|---|
| 0 | S | — | yes |
| 1 | M | 0 | yes |
| 2 | M | 0 | yes |
| 3 | L | 2 + credentials | **yes (blocker)** |
| 4 | L | 2, 3 sample | yes |
| 5 | M | 4 | yes |
| 6 | L | 5 | yes |
| 7 | XL | 6 | yes |
| 8 | L | 6, 7 | no (can start early) |
| 9 | L | 7, 8 | yes |

## Risk register

| # | Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|---|
| R1 | Data cannot be extracted (password) | High | Blocking | Credentials from owner; `dbtran` probe; backup restore |
| R2 | DataWindow update rules unrecoverable statically | High | High | Runtime SQL capture on a disposable copy; PB-aware decoder |
| R3 | Framework behaviour differs from assumptions | Medium | High | Phase 5 slice; business-owner fixtures |
| R4 | Case-sensitivity/collation differences break lookups | Medium | High | Early PG collation test with real code data |
| R5 | Key generation mismatch (duplicates/gaps) | Medium | High | Investigate `newcodes`/generator tables before Phase 4 |
| R6 | Report output drift | High | Medium | Golden files; downstream consumer sign-off |
| R7 | Scope explosion (1,168 windows) | High | High | Variant collapse in Phase 1; module gating |
| R8 | Bilingual layout regressions | Medium | Medium | RTL tests from Phase 6 |
| R9 | Posting/accounting rounding differences | Medium | High | Numeric reconciliation per period |

## Definition of done (project)

1. All in-scope modules run on ASP.NET Core against PostgreSQL.
2. Reconciled data and postings for one full period.
3. Every report has an owner-accepted golden file.
4. Security policies match the source's observed gates, with denial messages preserved where needed.
5. Legacy app is read-only archived and no longer used for new transactions.
