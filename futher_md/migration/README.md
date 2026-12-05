# Future 25 — migration documentation

Target: **PostgreSQL** database + **ASP.NET Core** web application, replacing a PowerBuilder 9
desktop client over SQL Anywhere 9.

This folder is the working documentation set for that upgrade. It is built from shipped-artifact
evidence only: the PE launcher, the compiled PowerBuilder libraries (`.pbd`), the recovered SQL
Anywhere schema, and the shipped data/log files.

> Status: **draft / decision-support**. The database side is largely evidenced (schema, keys, types).
> The application side is **not** decompiled: PowerBuilder P-code is not readable with the tools
> available here, so behaviour, event bodies and DataWindow update rules are recorded as Unknowns,
> not as facts. Treat the UI migration as a re-implementation with parity testing, not a mechanical
> translation.
>
> **Completeness:** this folder is a blueprint, not a finished upgrade package. `08-gap-analysis.md`
> scores every dimension and lists the ordered missing inputs; `09-runbook.md` is the executable path.
> Two items are open: a working database credential (the supplied application user was rejected by
> the database) and a **baseline decision** — the host `FS` runs a 2025–2026 build of the app, while
> the catalogues here were built from pre-2021 libraries (`13-fs-host-and-build-drift.md`).

## Document set

| File | Purpose |
|---|---|
| `01-inventory.md` | What the shipped application is: builds, libraries, object counts, database size and shape |
| `02-architecture.md` | Evidence-based description of how the PB app is layered and wired (frames, menus, master-detail, command bus, save, security, i18n) |
| `03-database-postgresql.md` | SQL Anywhere → PostgreSQL conversion workflow: type mapping, keys, defaults, identifier problems, validation gates |
| `04-aspnet-core-target.md` | Target ASP.NET Core architecture and a construct-by-construct mapping from PB to .NET |
| `05-migration-workflow.md` | The phased plan with inputs, outputs, exit gates and rollback per phase |
| `06-mapping-matrix.md` | Module → libraries → tables → target area, plus the save-path mapping |
| `07-verification-and-unknowns.md` | Evidence register, claim status, verification plan, unknown registry |
| `08-gap-analysis.md` | **What this folder does and does not contain** — coverage scorecard, live-server findings, ordered missing inputs |
| `09-runbook.md` | Executable runbook: prerequisites, access steps, DDL build order, extract/load/reconcile, parity harness, cutover, troubleshooting |
| `10-ui-screens-and-navigation.md` | UI inventory: screen families and counts, navigation/menu shell, command bar, localisation, screen-to-target mapping, UI parity checklist |
| `11-workflows-and-transactions.md` | Reconstructed workflows: universal window lifecycle, save pipeline, document header/lines, inventory, purchasing, sales, accounting, assets, payroll, claims, security, parity scenarios |
| `12-business-domain-model.md` | Business domain: bounded contexts, tenant/store model, item/pricing/inventory/finance/payroll semantics, evidenced business rules, glossary, target model guidance, SME questions |
| `13-fs-host-and-build-drift.md` | Host `FS` (`26.49.170.173`) reconnaissance: shares, access limits, the identical 2018 database, and the **2025–2026 build drift** that makes the local catalogue a stale baseline |

## Generated data (this folder)

| File | Content |
|---|---|
| `data/pb_libraries.csv` | 134 unique libraries: SHA-256, size, copy count, all paths |
| `data/pb_object_counts_clean.csv` | object counts by prefix (windows, menus, DataWindows, …) |
| `data/pb_object_counts.csv` | same, unfiltered (includes short/noise tokens) |
| `data/pb_library_families.csv` | library count / file count / bytes per module family |
| `data/pb_tokens.txt` | every distinct identifier token found in the unique libraries (41,641) |
| `data/pb_member_pairs.txt` | distinct `object`member` pairs (12,744) |
| `data/schema_type_histogram.csv` | column type distribution with length samples |
| `data/schema_fk_parents.csv` | foreign-key fan-in per parent table |
| `data/schema_tables_without_pk.csv` | the 19 tables with no declared primary key |
| `data/schema_postgres_reserved_columns.csv` | columns whose names are PostgreSQL reserved words |
| `data/schema_postgres_draft.sql` | generated PostgreSQL DDL draft (315 tables, 4,997 columns, 473 FKs) |
| `data/schema_postgres_draft_stats.json` | counts produced by the DDL generator |
| `data/schema_fk_coverage.json` | proof that all 473 FKs have a unique parent key set (0 uncovered) |
| `data/schema/schema.csv`, `schema_tables.csv`, `schema_foreign_keys.csv`, `schema_indexes.csv` | frozen snapshot of the recovered schema — input to every generator |
| `data/screen_catalog.csv` | 1,172 windows with module/type heuristics |
| `data/report_catalog.csv` | 253 report-window candidates |
| `data/menu_catalog.csv` | 738 menus |
| `data/library_objects.csv` | object → library map (11,779 rows) |
| `data/event_catalog.csv` | event names per object family |
| `data/sql_literals.csv` | 752 SQL literals recovered from the libraries |
| `data/schema_indexes_postgres.sql` | 23 explicit indexes (7 primary-key duplicates kept as comments) |
| `data/schema_sequences_postgres.sql` | the 3 AUTOINCREMENT columns as owned sequences |
| `data/schema_defaults_manual.sql` | the 13 non-literal defaults the draft dropped (the other 3 are AUTOINCREMENT → sequences) |
| `data/schema_view_postgres.sql` | `promotion_view` placeholder — definition not recoverable |
| `data/reconciliation_rowcounts_postgres.sql` / `_sqlanywhere.sql` | per-table row counts for source/target comparison |
| `data/etl_load_order.csv` / `.sql` | derived load order: 211 tables orderable, 104 in FK cycles |
| `data/validate_schema_postgres.sql` | expected-vs-actual structural checks |
| `data/ui_module_summary.csv` | screen counts per module × type (form/report/framework/transaction/selection/print) |
| `data/ui_screen_families.csv` | screen naming families with base/Arabic/English counts and examples |
| `data/workflow_document_screens.csv` | the 57 `w_header_lines_*` document screens with inferred document kind |
| `data/domain_table_groups.csv` | tables grouped by business context (item, inventory, purchasing, finance, …) |
| `data/domain_key_columns.csv` | frequency of recurring tenant/key/audit columns across the schema |
| `data/ui_text_candidates.csv` | 4,443 de-duplicated UI label/message candidates with source library |
| `data/business_rule_candidates.csv` | 487 rule-like message strings used as validation-test seeds |
| `data/live/` | placeholder + usage notes; receives `scripts/probe_live.ps1` output once a DB credential exists |
| `data/fs_vs_local_pbd.csv` | host `FS` deployment vs the local build folders (118 files): dates, sizes, SAME/DIFF/MISSING, and which files are newer than every local copy (`13-fs-host-and-build-drift.md`) |
| `data/baseline_2026/` | 2026 baseline package: `library_diff_summary.csv`, `objects_added.csv`, `objects_removed.csv`, `library_diff.json`, plus `pbl_source_fragments.csv` (12,986 fragments from `inv_t2.pbl`) |

Reusable scripts are in `scripts/`; regeneration instructions are in `09-runbook.md` §10.

## Evidence used

| Evidence | What it establishes |
|---|---|
| `ev_bd4e17d09b222be011e10ea7d39d97604fa0a5ad20ae8eb84782348f1ccb21df` | Complete directory inventory of `D:\mam`: 692 files, 10 directories, 0 integrity contradictions |
| `ev_60e9e0775abe49ba3727d99b3c63187742790ad8ba62f5873fabf21c90bd65c6` | Parent `inspect_artifact` record for the folder |
| `ev_28ee5ccb9efbab370365c8850c91cd74aa79ba6a4b25370c29fdb04244695f26` | `future_25\future.exe`: PE32 x86, imports `PBVM90.dll` + `KERNEL32.dll`, 37 functions |
| `ev_7059c79781b9bcc3f7bfa165e4f3facabbe19f7f788a857020dc822f637f56bc` | `future.exe` resources: RT_VERSION + RT_MANIFEST |
| `ev_1fd5e616cc24b0631d20d85fa8f2be88e841be6314d597bd2a544e4bde79373e` | `future Elshamy\future25\future.exe`: same two DLLs, 37 functions, different build |
| `D:\mam\export\schema.csv` etc. | Recovered SQL Anywhere 9.0.2 schema from `fmgret.log` (see `D:\mam\export\README.md`) |

## What is proven vs. what is planned

**Proven (observed):**

- The client is a PowerBuilder 9 application; the launcher imports only `PBVM90.dll`.
- It is a large system: ~1,168 windows, ~737 menus, ~3,414 DataWindows, ~328 DataStores.
- The database has 315 tables, 4,997 columns, 473 foreign keys; 296 tables have a primary key.
- The UI exposes a master-detail framework (`w_master_detail`, `w_mcv_sheet`, `uo_dw_master`,
  `uo_dw_detail`), a frame/menu shell (`w_genapp_frame`, `m_mcv_frame`), a global app manager
  (`n_appmanager`) and a security object (`n_security`).
- Save is a shared command (`ue_action("SAVE")` → `ue_save`) with pre/post hooks and a security gate.
- The UI is a framework plus a configuration surface: 687 form, 230 report, 150 framework,
  42 selection-dialog, 40 transaction-entry and 23 print screens; 417 `_arb` / 334 `_eng` variants
  over 421 base names (`10-ui-screens-and-navigation.md`).
- 57 base document-entry screens share one header/lines pattern; 48 `m_mcv_*` menus form 8 menu
  families with layout variants (`master_detail`, `sheet`).
- The window lifecycle is uniform: `ue_retrieve` → `ue_new`/`ue_edit` → `ue_choice` → `ue_validate`
  → `ue_presave` → `ue_save` → `ue_postsave` → `ue_print`, measured across 30-50 libraries per event.
- `com_code` scopes 201/315 tables and `sto_code` 55; posting/receipt/close flags exist in 22 tables;
  237 tables carry insert-audit and 227 update-audit columns (`12-business-domain-model.md`).

**Planned (not proven behaviour):**

- Every mapping in `04-aspnet-core-target.md` and `06-mapping-matrix.md` is a proposed target design.
- Workflows in `11-workflows-and-transactions.md` are **reconstructed** from event names, schema and
  stored messages — the statement order, validation expressions and posting side effects are inferred,
  not traced.
- Domain meanings in `12-business-domain-model.md` are inferred from names and structure. Costing,
  tax/discount stacking, posting formulas, status-code meanings and the purpose of claims/medical are
  Unknown until confirmed by the business owner.
- Event bodies, validation rules, DataWindow update properties and report layout are Unknown.
- Which build folder is the deployed one is Unknown (four near-identical copies exist).

## Read this first

1. `08-gap-analysis.md` + `09-runbook.md` for the honest status and the exact next actions.
2. `03-database-postgresql.md` if the immediate goal is the PostgreSQL move — the schema is the most
   complete evidence available and can start now.
3. `05-migration-workflow.md` for the phase plan and gates.
4. `02-architecture.md` + `04-aspnet-core-target.md` before writing any .NET code.
5. `10-ui-screens-and-navigation.md` + `11-workflows-and-transactions.md` +
   `12-business-domain-model.md` when planning the web UI, the process rewrite and the domain model.

## Open decisions for the project owner

1. **Baseline build.** `future_25`, `future_25 old`, `future_25-Special`, `future Elshamy\future25`.
   `future Elshamy` has the only 2018 launcher and the shipped database/log, but 5 libraries the
   others lack and 2 they have are missing. Host `FS` adds a **2025–2026 deployment** that differs from
   every local copy by **+377 / −147 object tokens** across 14 libraries, including all four `menus`
   libraries and `mtacc`/`mtgen`/`mtinvc` (`13-fs-host-and-build-drift.md` §4.1). The accessible copies
   are **three divergent branches** — `sp5` (the desktop-shortcut target, with the only active DSN),
   `future_25` (2026 rebuilds, no DSN) and the local folders — so the deployed baseline must be named
   by the site. Do not regenerate the catalogues until it is (§4.3).
2. **Parity target.** Full behavioural parity, or "business-equivalent" with accepted UI changes.
3. **Localization.** The app ships Arabic and English window variants (`*_arb`, `*_eng`) and a
   `f_translate` function. Decide whether the target is bilingual from day one.
4. **Reports.** Decide whether report output must match byte-for-byte or just content.
