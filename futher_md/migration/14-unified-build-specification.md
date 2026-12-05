# 14 — Unified build specification (all local versions merged)

**Status:** working specification, built 2026-12-05 from six build folders under `D:\mam`.
**Scope:** the PowerBuilder application libraries, not the database (schema authority is
`data/schema/*.csv`) and not the live data (still not accessible).
**Nature:** every count and name below is **token evidence** — a name found in a compiled
library. It is a candidate object, not a proven definition. Field-level behaviour and script
bodies remain Unknown (P-code is not decodable with the tools available).

This document replaces the "one baseline" assumption in `01-inventory.md` and resolves the
"which build?" problem *within the local material*. It does not replace `10`–`12`; it tells
them which catalogue to read and what changed.

---

## 1. The problem this solves

`D:\mam` does not hold one application. It holds **six folders** containing **590 `.pbd`
copies** of **122 distinct module names**, and no folder is a superset of the others:

| Folder | `.pbd` files | Size | Newest module |
|---|---:|---:|---|
| `future Elshamy\future25` | 117 | 120.5 MB | 2021-03-17 |
| `future_25` | 114 | 110.5 MB | 2021-06-21 |
| `future_25-Special` | 114 | 110.5 MB | 2021-06-21 |
| `future_25-Special\future_25` (nested copy) | 114 | 110.5 MB | 2021-06-21 |
| `future_25 old` | 114 | 109.6 MB | 2020-11-18 |
| `builds\future_25_2026` (copied from host `FS`) | 17 | 28.3 MB | 2026-09-12 |

The divergence is per module, not per folder. `mtacc.pbd` exists in **four** different
contents (2012 → 2026); `mtinv`, `mtgen`, `mtinvc`, `inv_t2`, `inv_t4` each exist in three.
A single "newest folder" choice therefore loses real functionality — which is exactly the
"same app with other functions" problem.

---

## 2. What "unified" means here: two layers

A merge has to answer two different questions, so this folder carries two layers.

| Layer | Question | Artifact |
|---|---|---|
| **A — deployable set** | What is the newest copy of each module, assembled into a loadable application? | `D:\mam\builds\unified` (122 `.pbd`) + `data/unified/module_winners.csv` |
| **B — functional union** | Which screens, menus and events exist *anywhere* in the six folders? | `data/unified/screens_union.csv`, `menus_union.csv`, `events_union.csv` |

Layer A answers "what do we rebuild from"; Layer B answers "what must the new application
cover". Neither is sufficient alone: Layer A is the cleanest code, Layer B is the complete
scope. The upgrade must use **A as the source and B as the checklist**.

A third artifact, `data/unified/feature_register.csv` (2,164 rows), is the sign-off sheet:
one row per window, menu and event, with empty `decision` and `notes` columns.

---

## 3. Layer A — selection method and result

### 3.1 Method (deterministic, reproducible)

1. **Newest `LastWriteTime` wins.**
2. On a date tie, the **hash shared by the most folders** wins (consensus content).
3. Final tie-break: **folder path, alphabetical** (reproducibility).

Identity is by content hash, never by file name alone — the same name can hold different
code (`01-inventory.md` §2). Identical copies (e.g. `common.pbd`, byte-identical in all six
folders) are chosen arbitrarily by rule 3; this is harmless.

Produced by `scripts/unify_builds.ps1 -Materialize`.

### 3.2 Result

- **122 modules, 131.3 MB, in `D:\mam\builds\unified`.**
- **33 modules** had more than one distinct content; **73 variant rows** are recorded in
  `module_conflicts.csv`.
- Winners by source folder:

| Source | Modules won | Note |
|---|---:|---|
| `future Elshamy\future25` | 88 | mostly 2012 libraries; the only folder with the 2018 launcher and the database |
| `future_25` | 17 | the 2018–2021 rebuilds (`inv_r5`, `sal_r1`, `pur_r2`, `acc_t2`…) |
| `builds\future_25_2026` | 17 | `mtacc`, `mtgen`, `mtinv`, `mtinvc`, `inv_t2/t4/t6`, `menus1`–`menus4`, `future` |

**86 of 122 winners are still dated 2012.** The local material is old for most modules;
the newer code exists only for the 33 conflicted ones. This is a property of the source
folders, not of the merge.

### 3.3 Core conflicts (full list in `module_conflicts.csv`)

| Module | Variant 1 | Variant 2 | Variant 3 | Variant 4 | Winner |
|---|---|---|---|---|---|
| `mtacc.pbd` | 2026-09-12, 1.49 MB | 2020-09-27, 1.00 MB | 2019-12-22, 0.82 MB | 2012-12-12, 0.31 MB | 2026 |
| `mtinv.pbd` | 2020-02-18, 8.03 MB | 2012-12-12, 2.15 MB | 2011-05-23, 2.30 MB | — | 2020-02-18 |
| `mtgen.pbd` | 2026-09-12, 0.50 MB | 2019-05-19, 0.21 MB | 2012-03-19, 0.004 MB | — | 2026 |
| `mtinvc.pbd` | 2026-09-12, 0.10 MB | 2013-07-21, 0.03 MB | 2012-03-19, 0.004 MB | — | 2026 |
| `inv_t2.pbd` | 2020-02-18, 3.20 MB | 2012-03-19, 3.67 MB | 2010-09-22, 2.96 MB | — | 2020-02-18 |
| `inv_t4.pbd` | 2026-09-12, 0.87 MB | 2012-03-19, 0.82 MB | 2010-09-22, 0.80 MB | — | 2026 |
| `future.pbd` | 2025-05-15, 1.10 MB | 2018-03-22, 1.09 MB | — | — | 2025 |
| `menus1.pbd` | 2019-02-09, 1.64 MB | 2011-10-16, 1.63 MB | — | — | 2019 |
| `inv_r5.pbd` | 2020-11-18, 10.39 MB | 2020-10-18, 10.38 MB | — | — | 2020-11-18 |
| `sal_r1.pbd` | 2020-11-18 | 2015-11-21 (holds the sales follow-up screens, §4) | — | — | 2020-11-18 |

**Observation:** in three cases the *older* copy is **larger** (`inv_t2` 3.67 MB in 2012 vs
3.20 MB in 2020; `mtinv` 2.30 MB in 2011 vs 2.15 MB in 2012). Size alone is not a version
signal.

### 3.4 Modules that exist in only one folder

These are **not** merged from anywhere — they are single-source names, mostly deliberate
variant copies:

| Module | Only in | Date |
|---|---|---|
| `inv_r10old.pbd` | `future Elshamy\future25` | 2012-03-19 |
| `inv_r5RADY.pbd` | `future Elshamy\future25` | 2020-02-09 |
| `mtacc 2.pbd` | `future Elshamy\future25` | 2020-09-27 |
| `mtaccold.pbd` | `future Elshamy\future25` | 2012-12-12 |
| `mtinvb-rady-amr.pbd` | `future Elshamy\future25` | 2012-03-19 |
| `RADY_inv_t4.pbd` | `builds\future_25_2026` | 2012-03-19 |
| `RADY_mtgen.pbd` | `builds\future_25_2026` | 2012-03-19 |
| `inv_t4oooo.pbd` | `builds\future_25_2026` | 2012-03-19 |

Treat these as **reference copies**: do not delete them, and do not assume they must ship.
`RADY_*`, `*old`, `*oooo`, `mtacc 2` naming marks them as personal/branch copies.

---

## 4. Layer B — what a newest-wins merge would drop

Union over all six folders vs the unified set:

| Kind | In any folder | In unified | **Absent from unified** |
|---|---:|---:|---:|
| Windows (`w_*`) | 1,223 | 1,211 | **12** |
| Menus (`m_*`) | 831 | 813 | **18** |
| User events (`ue_*`) | 110 | 105 | **5** |

At the object level (all prefixes, including DataWindows and NVOs) the union is 12,400
tokens against 12,079 in the unified set — **321 tokens exist only in older copies**
(`feature_union_summary.csv`, `features_dropped.csv`).

### 4.1 The 12 windows

| Window | Last seen in | Date |
|---|---|---|
| `w_customer_followup1_arb` | `sal_r1.pbd` | 2015-11-21 |
| `w_follow_rater_from_date_to_date` | `pur_r1.pbd` | 2015-11-21 |
| `w_follow_ratr_from_date_to_date_arb` | `pur_r1.pbd` | 2015-11-21 |
| `w_follow_recessions_customer_sales_arb` | `sal_r1.pbd` | 2015-11-21 |
| `w_follow_recessions_customer_sales_eng` | `sal_r1.pbd` | 2015-11-21 |
| `w_header_lines_claim_print_arb` | `sal_r1.pbd` | 2015-11-21 |
| `w_sal_visits_report1_arb` | `sal_r1.pbd` | 2015-11-21 |
| `w_session_report2_arb` | `sal_r1.pbd` | 2015-11-21 |
| `w_print_graph1` | `pur_r2.pbd` | 2015-11-21 |
| `w_h9` | `mtinv.pbd` | 2012-12-12 |
| `w_redraw` | `inv_t2.pbd` | 2012-03-19 |
| `w_maint_menus_tabes` | `menus3.pbd` | 2012-12-12 |

**Observation:** seven of the twelve are customer/sales follow-up and visit reports that
existed in `sal_r1` (2015) and are absent from the 2020 `sal_r1` that wins selection. They
may have been renamed, superseded, or genuinely removed. This is a **business decision**,
not a technical one: the upgrade must ask whether "follow-up / recession / visits / session
report" is still required. If it is, the feature exists only in the 2015 library.

### 4.2 The 18 menus and 5 events

`menus_union.csv` and `events_union.csv` list them with source module and date. They are
mostly `m_*` tokens that may be DataWindow names rather than menu objects (`m_6_t`,
`m_in_avrg`, `m_unit_a`, `m_scientific_name_l1`…), so treat them as **screen-field
candidates** until an SME confirms. The five missing events are `ue_re`, `ue_refresh_line`,
`ue_se`, `ue_t`, `ue_tem` in `inv_t7`, `sal_g1`, `inv_t4`, `mtinv`, `inv_t5`.

### 4.3 Rule

Do not delete a Layer B name from the target scope without a recorded decision. The
`feature_register.csv` columns `decision` and `notes` exist for that purpose. Allowed
decisions:

`rebuild` · `retire` · `rename` (with target name) · `defer` (with reason) · `unknown`

---

## 5. Unified catalogue — the numbers to use

Generated from `D:\mam\builds\unified` into `data/unified/` with the same scripts that
produced the earlier catalogues, so the two are directly comparable.

| Catalogue | Old baseline | **Unified** | Delta |
|---|---:|---:|---|
| Screens (heuristic) | 1,172 | **1,175** | +14 / −11 |
| Report candidates | 253 | **252** | −1 |
| Menus | 738 | **737** | +12 / −13 |
| Library object rows | 11,779 | **11,905** | +126 |
| Event rows | 1,006 | **1,022** | +33 / −17 |
| SQL literals | 752 | **657** | −95 |
| UI text candidates | 4,443 | **4,539** | +96 |
| Business-rule candidates | 487 | **495** | +8 |
| Document-entry screens | 57 | **59** | +2 |

The deltas are **not** drift in the application; they are the effect of adding the 2019
menus and the 2025–2026 modules to the same catalogue.

### 5.1 Screens by module (unified)

| Module | Screens | Forms | Reports | Framework | Trans. entry | Selection | Print |
|---|---:|---:|---:|---:|---:|---:|---:|
| Unclassified | 335 | 236 | 0 | 74 | 21 | 4 | 0 |
| Reports | 230 | 0 | 230 | 0 | 0 | 0 | 0 |
| Items | 117 | 112 | 0 | 0 | 0 | 3 | 2 |
| Inventory | 107 | 63 | 0 | 32 | 3 | 9 | 0 |
| Accounting | 74 | 52 | 0 | 3 | 13 | 3 | 3 |
| Customers | 59 | 47 | 0 | 6 | 0 | 6 | 0 |
| Sales | 52 | 48 | 0 | 4 | 0 | 0 | 0 |
| Employees | 50 | 32 | 0 | 12 | 3 | 3 | 0 |
| Vendors | 36 | 23 | 0 | 7 | 0 | 6 | 0 |
| Fixed assets | 29 | 23 | 0 | 4 | 0 | 0 | 2 |
| System setup | 27 | 17 | 0 | 10 | 0 | 0 | 0 |
| Printing | 19 | 1 | 0 | 0 | 0 | 3 | 15 |
| Security | 12 | 6 | 0 | 3 | 0 | 3 | 0 |
| Payroll | 12 | 9 | 0 | 3 | 0 | 0 | 0 |
| Lookups | 8 | 6 | 0 | 0 | 0 | 2 | 0 |
| Purchasing | 8 | 8 | 0 | 0 | 0 | 0 | 0 |
| **Total** | **1,175** | **683** | **230** | **158** | **40** | **42** | **22** |

`module_guess` is a name-prefix heuristic. "Unclassified" (335) is large because many
transaction windows are named by document, not by module.

### 5.2 Screen families (unified)

| Family | Pattern | Windows | Base (non-variant) |
|---|---|---:|---:|
| Document entry (header + lines) | `w_header_lines_*` | 153 | 59 |
| Reference maintenance | `w_maint_*` | 196 | 66 |
| Master-detail maintenance | `w_mdt_*` | 65 | 22 |
| Report window | `w_*_report*` | 227 | 68 |
| Report window (short suffix) | `w_*_rep*` | 245 | 71 |
| Item | `w_item*` | 79 | 23 |
| Sales | `w_sal*` | 36 | 12 |
| Employee / HR | `w_emp_*` | 34 | 10 |
| Customer | `w_cus*` | 27 | 7 |
| Fixed assets | `w_fas_*` | 22 | 8 |
| Accounting | `w_acc_*` | 21 | 6 |
| Vendor | `w_ven*` | 14 | 3 |
| Printing / preview | `w_print*` | 12 | 7 |
| Selection / lookup | `w_choice_*` | 11 | 7 |
| Store / stock | `w_sto*` | 7 | 1 |
| Purchasing | `w_pur*` | 5 | 1 |

Families overlap deliberately: a screen is counted in its functional prefix family and in
the structural family it matches.

---

## 6. What this changes in documents 10, 11 and 12

`10`–`12` describe the old catalogue. Their **structure, workflows and domain analysis
remain valid**; their counts and specific screen lists are now superseded by the unified
catalogue. Concretely:

### 6.1 Screens added (14)

`w_arb`, `w_balance_report_elmaged`, `w_batch_no_qty_arb`,
`w_header_lines_cash_out_light`, `w_header_lines_cash_rec_light`,
`w_header_lines_issue_before_arb`, `w_header_lines_issue_cash_arb`,
`w_header_lines_issue_crm_arb`, `w_header_lines_issue_crm_wo_replic_arb`,
`w_header_lines_issue_dr_arb`, `w_header_lines_issue_mstr_bfr_play_arb`,
`w_header_lines_issue_pharma_arb`, `w_in_out_trans_report`, `w_line`.

Most are Arabic inventory-issue variants (`*_arb`) plus two "light" cash entry frames and a
balance report. If the target is bilingual, these are part of the screen inventory.

### 6.2 Screens whose only version is older (11)

`w_customer_followup1_arb`, `w_follow_rater_from_date_to_date`,
`w_follow_ratr_from_date_to_date_arb`, `w_follow_recessions_customer_sales_arb`,
`w_follow_recessions_customer_sales_eng`, `w_header_lines_claim_print_arb`,
`w_maint_menus_tabes`, `w_print_graph1`, `w_redraw`, `w_sal_visits_report1_arb`,
`w_session_report2_arb` — see §4.1 for the business question.

### 6.3 Menus added (12)

`m_code4`, `m_country`, `m_din_num`, `m_gender`, `m_in5`, `m_light`,
`m_master_itm_code21`, `m_net`, `m_report_elmaged`, `m_siz`, `m_size_isp_name_l1`,
`m_user`.

### 6.4 Practical instruction

- Take **counts, families and screen names** for `10`–`12` from `data/unified/`, not `data/`.
- Keep the old catalogue as the historical baseline (`data/` is still referenced by the
  earlier analysis and by `13`).
- Add the 14 new screens to the screen-family tables and navigation map.
- Put the 11 older-only screens into the open-decisions list, not into the build.

---

## 7. How the upgrade should use this document

1. **Freeze the reference libraries.** Layer A (`builds/unified`, recorded in
   `module_winners.csv` with date/size/hash prefix) is the code to re-read when writing
   screen and rule specifications. Do not pick a folder per task.
2. **Freeze the scope.** Layer B (`feature_register.csv`, 2,164 rows) is the coverage
   checklist. Every row needs `rebuild`, `retire`, `rename`, `defer` or `unknown` before
   development starts. A screen missing from the register is out of scope by definition.
3. **Do not derive the schema from libraries.** The schema authority stays
   `data/schema/schema.csv` (315 tables, 4,997 columns). The libraries only tell you which
   tables and columns are *used*, via `data/unified/sql_literals.csv` (657 snippets).
4. **Build parity tests from families, not individual windows.** 16 families and 59
   document-entry screens cover the application far better than 1,175 ad-hoc checks.
5. **Regenerate, don't hand-edit.** Any change to the source folders must be followed by
   the commands in §9; the CSVs are outputs, not sources.
6. **Re-read the baseline caveat.** The unified set is the union of *local* folders. The
   host `FS` has newer copies of some modules that are **not** merged (§8.1).

---

## 8. Limits and unknowns

### 8.1 The `sp5` branch is not merged

`FS` (`26.49.170.173`) holds a `sp5` folder that is newer than every local copy for
`mtinv.pbd` (2020-08-31, 8.3 MB) and `inv_r5.pbd` (2022-07-03, 8.9 MB), and it is the target
of the desktop shortcut (`13-fs-host-and-build-drift.md` §4.3). Those two modules were
**not** copied or merged here. The unified set is therefore "all local versions", not "all
versions that exist".

**Consequence:** the two most complex inventory modules may be out of date even after this
merge. If the site confirms `sp5` is the live client, its `mtinv`/`inv_r5` must be added and
the merge re-run.

### 8.2 No executable application

`builds/unified` contains **only `.pbd` libraries**. It has no `future.exe`, no `fmg.ini`,
no database. The only 2018 launcher is in `future Elshamy\future25`. Whether that launcher
runs the 2026 libraries is **Unknown** (PowerBuilder build/runtime compatibility was not
tested).

### 8.3 Heuristics

- Names are extracted by regex from compiled binaries; a name can come from a string, a
  comment or a DataWindow column, not only from a defined object.
- `w_h9`-style short names are excluded by the catalogue filter, so raw union counts
  (1,223) and catalogue counts (1,175) differ by design.
- `m_*` tokens are not all menus — some are DataWindow names.
- The module/type classification is name-based.

### 8.4 Still blocked

- **Live data:** no SQL Anywhere credential (`08-gap-analysis.md`, `09-runbook.md`).
- **Business rules:** P-code bodies are not decodable; only string-level evidence exists.
- **Field-level UI:** masks, validation, lookup wiring and update rules are not in any
  artifact here.

---

## 9. Reproduce

```powershell
# 1. merge all local build folders (newest wins) into D:\mam\builds\unified
powershell -NoProfile -ExecutionPolicy Bypass -File D:\mam\migration\scripts\unify_builds.ps1 -Materialize

# 2. measure what the merge drops (functional union per module)
powershell -NoProfile -ExecutionPolicy Bypass -File D:\mam\migration\scripts\union_features.ps1

# 3. full union inventory + sign-off register
powershell -NoProfile -ExecutionPolicy Bypass -File D:\mam\migration\scripts\union_inventory.ps1

# 4. catalogues from the unified libraries
powershell -NoProfile -ExecutionPolicy Bypass -File D:\mam\migration\scripts\make_catalogs.ps1 `
  -Root 'D:\mam\builds\unified' -Out 'D:\mam\migration\data\unified'
powershell -NoProfile -ExecutionPolicy Bypass -File D:\mam\migration\scripts\extract_ui_text.ps1 `
  -Root 'D:\mam\builds\unified' -OutDir 'D:\mam\migration\data\unified'
powershell -NoProfile -ExecutionPolicy Bypass -File D:\mam\migration\scripts\make_ui_workflow_catalogs.ps1 `
  -DataDir 'D:\mam\migration\data\unified'

# 5. delta against the old catalogue (10–12 baseline)
powershell -NoProfile -ExecutionPolicy Bypass -File D:\mam\migration\scripts\compare_baselines.ps1 `
  -OldDir 'D:\mam\migration\data' -NewDir 'D:\mam\migration\data\unified'
```

### Artifacts

| File | Content |
|---|---|
| `data/unified/module_matrix.csv` | every `.pbd` copy: module, folder, date, size, hash prefix |
| `data/unified/module_winners.csv` | chosen copy per module, with copy/variant counts |
| `data/unified/module_conflicts.csv` | all 73 variant rows for the 33 conflicted modules |
| `data/unified/unified_files.csv` | the 122 files materialised in `builds/unified` |
| `data/unified/unify_summary.json` | totals for the merge |
| `data/unified/feature_union_summary.csv` | per module: union vs unified token counts, dropped |
| `data/unified/features_dropped.csv` | every token present only in older copies |
| `data/unified/screens_union.csv` / `menus_union.csv` / `events_union.csv` | Layer B inventory |
| `data/unified/feature_register.csv` | 2,164-row scope register with `decision`/`notes` |
| `data/unified/screen_catalog.csv` … `business_rule_candidates.csv` | unified catalogues |
| `data/unified/screens_added.csv` / `screens_removed.csv` / `menus_*` | deltas vs `data/` |

---

## 10. Open decisions

1. **`sp5` branch** — merge `mtinv` (2020-08-31) and `inv_r5` (2022-07-03) from the live
   client, or confirm the local copies are equivalent?
2. **Follow-up features** — the seven sales/purchase follow-up and session screens exist
   only in the 2015 `sal_r1`/`pur_r1`/`pur_r2`. Rebuild, retire or rename?
3. **`m_*` tokens** — 18 names are absent from the unified set; decide which are menus and
   which are DataWindow fields.
4. **Bilingual scope** — the union adds 8 Arabic inventory-issue variants and 2 "light"
   cash frames. Confirm bilingual is in scope before costing screens.
5. **Variant modules** — `RADY_*`, `*old`, `mtacc 2`, `inv_t4oooo` are single-folder copies.
   Confirm they are not required in the target.
