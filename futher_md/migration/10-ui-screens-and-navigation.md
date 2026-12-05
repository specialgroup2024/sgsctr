# 10 - UI inventory, screens and navigation

**Purpose.** Capture everything the shipped PowerBuilder client shows and how a user moves through it,
so the ASP.NET Core rewrite can reproduce the UI deliberately instead of re-inventing it.

**Evidence status.** This is a **static inventory**. Window, menu and event names are observed; counts
come from the frozen catalogues in `data/`. The P-code is not decoded, so layout, field-level
behaviour, tab order, conditional enablement and DataWindow expressions are **not** specified here.
Those remain Unknowns (§9) and must be captured in a UI walkthrough.

Related documents: `02-architecture.md` (framework), `06-mapping-matrix.md` (module mapping),
`11-workflows-and-transactions.md` (what each screen does), `12-business-domain-model.md` (domain
meaning of the screens).

---

## 1. What the UI is

| Element | Observed | Evidence |
|---|---:|---|
| Client technology | PowerBuilder 9, MDI desktop, DataWindow rendering | `future.exe` imports only `PBVM90.dll` + `KERNEL32.dll` (`01-inventory.md` §1) |
| Window names | **1,172** | `data/screen_catalog.csv` |
| Menu names | **738** | `data/menu_catalog.csv` |
| DataWindow definitions | **3,414** | `data/pb_object_counts_clean.csv` |
| Non-visual DataStores | **328** | same |
| Controls (distinct names) | **986** | same |
| Structures | **261** | same |
| Event names | **104** distinct, **5,142** occurrences | `data/event_catalog.csv` |
| Languages | Arabic + English variants | `_arb` / `_eng` names and `f_translate` |

The UI is not 1,172 bespoke designs. It is a **framework plus a very large configuration surface**:
one MDI frame, a menu shell, reusable master-detail windows, and hundreds of screens built from the
same patterns. That is the single most important fact for the rewrite.

---

## 2. Screen volume and shape

### 2.1 By classified type

| Type | Screens | Share |
|---|---:|---:|
| Form | 687 | 58.6% |
| Report | 230 | 19.6% |
| Framework | 150 | 12.8% |
| Selection dialog | 42 | 3.6% |
| Transaction entry | 40 | 3.4% |
| Print | 23 | 2.0% |
| **Total** | **1,172** | **100%** |

### 2.2 By module heuristic

| Module | Screens | Forms | Reports | Framework | Transaction | Selection | Print |
|---|---:|---:|---:|---:|---:|---:|---:|
| Unclassified | 334 | 237 | 0 | 72 | 21 | 4 | 0 |
| Reports | 230 | 0 | 230 | 0 | 0 | 0 | 0 |
| Items | 117 | 112 | 0 | 0 | 0 | 3 | 2 |
| Inventory | 100 | 63 | 0 | 25 | 3 | 9 | 0 |
| Accounting | 74 | 52 | 0 | 3 | 13 | 3 | 3 |
| Customers | 60 | 48 | 0 | 6 | 0 | 6 | 0 |
| Sales | 54 | 50 | 0 | 4 | 0 | 0 | 0 |
| Employees | 50 | 32 | 0 | 12 | 3 | 3 | 0 |
| Vendors | 36 | 23 | 0 | 7 | 0 | 6 | 0 |
| Fixed assets | 29 | 23 | 0 | 4 | 0 | 0 | 2 |
| System setup | 27 | 17 | 0 | 10 | 0 | 0 | 0 |
| Printing | 21 | 1 | 0 | 1 | 0 | 3 | 16 |
| Security | 12 | 6 | 0 | 3 | 0 | 3 | 0 |
| Payroll | 12 | 9 | 0 | 3 | 0 | 0 | 0 |
| Lookups | 8 | 6 | 0 | 0 | 0 | 2 | 0 |
| Purchasing | 8 | 8 | 0 | 0 | 0 | 0 | 0 |

Full table: `data/ui_module_summary.csv`.

> **Inference, medium confidence.** The module labels are filename heuristics, not application
> metadata. "Unclassified" (334) means the name did not contain a module keyword; it does **not**
> mean those screens are unused. Confirm against the live menu tree in Phase 1.

### 2.3 Arabic / English split

| Variant | Count | Note |
|---|---:|---|
| `_arb` suffix | 417 | Arabic UI / report variant |
| `_eng` suffix | 334 | English UI / report variant |
| Base name (neither) | 421 | May be bilingual, legacy, or a framework screen |
| Base screens with at least one twin | 293 of 421 | Strong evidence of paired localization |
| Base screens with no twin | 128 | Single-language or unfinished variant |

The pairing rule is usually `w_x`, `w_x_arb`, `w_x_eng`. Some names use non-standard forms such as
`_arbmaster`, `_arb_0702`, `_arb_or`, `_xx_arb`, and `_old`; these must be normalized by a human.

### 2.4 Report candidates

`report_catalog.csv` lists **253** report-window candidates using a broader filename heuristic;
`screen_catalog.csv` classifies **230** as `Report`. The difference is naming overlap (`w_*_rep*`
versus `w_*_report*`). Treat 230-253 as the planning range and confirm the actual report inventory
with users.

---

## 3. Screen families (the naming taxonomy)

Patterns overlap, so the counts below must **not** be summed. Base counts exclude `_arb` / `_eng`.

| Family | Pattern | Total | Base | Arabic | English | Typical example |
|---|---|---:|---:|---:|---:|---|
| Document entry (header + lines) | `w_header_lines_*` | 145 | 57 | 50 | 38 | `w_header_lines_issue` |
| Reference-data maintenance | `w_maint_*` | 197 | 67 | 65 | 65 | `w_maint_item_units` |
| Master-detail maintenance | `w_mdt_*` | 65 | 22 | 22 | 21 | `w_mdt_items` |
| Selection / lookup dialog | `w_choice_*` | 11 | 7 | 2 | 2 | `w_choice_item_company` |
| Printing / preview | `w_print*` | 13 | 8 | 4 | 1 | `w_print_any` |
| Report window | `w_*_report*` | 227 | 66 | 97 | 64 | `w_balance_report` |
| Report window (short suffix) | `w_*_rep*` | 244 | 69 | 104 | 71 | `w_aging_report` |
| Accounting | `w_acc_*` | 21 | 6 | 9 | 6 | `w_acc_trans_detailed` |
| Fixed assets | `w_fas_*` | 22 | 8 | 7 | 7 | `w_fas_asset_card` |
| Employee / HR | `w_emp_*` | 34 | 10 | 13 | 11 | `w_emp_vac_detail` |
| Item | `w_item*` | 79 | 23 | 31 | 25 | `w_item_codes` |
| Customer | `w_cus*` | 28 | 7 | 12 | 9 | `w_cus_card_data` |
| Vendor | `w_ven*` | 14 | 3 | 6 | 5 | `w_ven_card_data` |
| Purchasing | `w_pur*` | 5 | 1 | 3 | 1 | `w_purchasing_item_report1` |
| Sales | `w_sal*` | 37 | 12 | 14 | 11 | `w_sales_item_report_cus` |
| Store / stock | `w_sto*` | 7 | 1 | 3 | 3 | `w_stores` |

Full table: `data/ui_screen_families.csv`.

### 3.1 What each family means for the target

| Family | Meaning | Target page type |
|---|---|---|
| `w_header_lines_*` | Transaction entry: a header block plus an editable line grid | **Document page**: header form + line grid + totals + Post/Print |
| `w_maint_*` | One record at a time, reference data | **CRUD page**: list + edit drawer or master form |
| `w_mdt_*` | Master record with dependent child records | **Master-detail page**: master form + child tabs/grids |
| `w_choice_*` | Modal lookup with filters | **Lookup dialog** component, reusable |
| `w_print*` / `w_*_report*` | Parameter screen, preview, print | **Report viewer**: parameter panel + server-rendered report |
| `w_genapp_frame`, `w_genapp_toolbars` | Application shell | **Layout + navigation + command bar**, built once |
| `w_master_detail`, `w_mcv_sheet` | Generic framework windows | One reusable **MasterDetailPage** component |

### 3.2 Document-entry screens observed

The `w_header_lines_*` family is the clearest map of business documents. Base names include:

`issue`, `issue_return`, `issue_transfere`, `issue_cont_*`, `adding_transfere`, `adjustment`,
`adjustment_price`, `receive`, `receive_po`, `receive_issue`, `receive_price`, `receive_qty`,
`po`, `requisition`, `rfq`, `ven_quotation`, `ven_return`, `orders`, `sales_order`, `promotion`,
`jv_setup`, `gen_adjust`, `cash_rec`, `cash_out`, `cash_adjust`, `paper_rec`, `paper_out`,
`paper_dep`, `paper_collec`, `paper_adjust`, `asset_trans`, `salary_transaction`, `payslip_setup`,
`emp_all_ded`, `emp_benefits`, `emp_banks`, `store_op`, `users`, `workstation`, `cus_facility`,
`cust_diseases`, `holiday_rule`, `sheets_setup`.

Full list with inferred document kind: `data/workflow_document_screens.csv`.

---

## 4. Navigation and the command bar

### 4.1 Frame and menu shell

| Object | Role | Evidence |
|---|---|---|
| `w_genapp_frame` | MDI frame window | present in all builds |
| `w_genapp_toolbars` | Toolbar container | present |
| `m_mcv_frame` / `m_mcv_frame_arb` | Main menu bar, English/Arabic | `data/menu_catalog.csv` |
| 48 `m_mcv_*` menus | Module menu families | see below |
| `w_master_detail` | Generic master-detail window | framework family |
| `w_mcv_sheet` | Generic sheet window | framework family |

### 4.2 The 48 `m_mcv_*` menus

There are **8 menu families**, each with a base and an Arabic variant, and most with
`master_detail` and `sheet` layout variants:

| Family | Variants | Menus |
|---|---|---:|
| Frame | `frame` | 2 |
| Main sheet | `main_sheet`, `master_detail`, `sheet` | 6 |
| Warehouse | `warehouse`, `master_detail`, `master_detail_issue`, `master_detail_purch`, `sheet` | 10 |
| Sales orders | `sales_orders`, `master_detail`, `sheet` | 6 |
| Purchasing | `purchasing`, `master_detail`, `sheet` | 6 |
| General ledger | `general_ledger`, `master_detail`, `sheet` | 6 |
| Fixed assets | `fixed_assets`, `master_detail`, `sheet` | 6 |
| Payroll | `payroll`, `master_delail` [sic], `sheet` | 6 |
| **Total** | | **48** |

The `master_delail` spelling is in the shipped names; preserve it only as a legacy alias, not in the
target model.

### 4.3 Menu volume by module

| Module | Menus |
|---|---:|
| Unclassified | 381 |
| Inventory | 52 |
| Sales | 51 |
| Accounting | 38 |
| Reports | 38 |
| Items | 32 |
| Fixed assets | 29 |
| Purchasing | 25 |
| System setup | 24 |
| Employees | 16 |
| Payroll | 16 |
| Customers | 16 |
| Vendors | 8 |
| Security | 7 |
| Printing | 4 |
| Lookups | 1 |

The 381 "Unclassified" menus are mostly report/action menus whose names do not contain a module
keyword. They are not missing functionality.

### 4.4 Command bar

Menus and toolbar buttons do not call business logic directly. They pass a string command to the
window's `ue_action` event. The dispatch table is visible in `fmgances.pbd` around offset 406,928:

| Command | Handler | Evidence |
|---|---|---|
| `NEW` | `ue_new` | 49 libraries / 342 occurrences |
| `EDIT` | `ue_edit` | 40 / 272 |
| `DELETE` | `ue_delete` | 21 / 73 |
| `SAVE` | `ue_save` | 30 / 126 |
| `SAVESILENT` | silent-save branch | dispatch table |
| `QUERY` | `ue_query` / retrieve path | 4 / 10, plus `ue_retrieve` 49 / 319 |
| `CLEARQUERY` | clear-query branch | dispatch table |
| `RETRIEVE` | `ue_refresh_master` | 5 / 10 |
| `CHOICE` | `ue_choice` | 50 / 380 |
| `PRINT` | `ue_print` / `ue_preprint` | 28 / 153 and 27 / 130 |

Observed UI labels and shortcuts:

- `&Save`, toolbar `Save!`, `Ctrl+S`, `F8` -> save.
- `&New`, `&Add`, `&Add Line`, `&Insert Line`, `&Delete`, `&Delete Line` -> record/line commands.
- `&Clear Query`, `&Choice`, `&Print`, `&Cancel`, `&Close`, `&Exit`.
- `&Language` -> language switch; `&Change Password` -> password change.

**Inference, high confidence.** The target should expose one command abstraction
(`IWindowCommand` / `DocumentCommand`) with handlers for New, Edit, Delete, Save, SilentSave, Query,
ClearQuery, Retrieve, Choice, Print. This reproduces the PB command bus and prevents each page from
inventing its own toolbar.

---

## 5. Screen behaviour patterns

### 5.1 Document entry (header + lines)

Observed in 57 base screens. The pattern is:

1. Select context (company, store, fiscal year, currency).
2. Enter or select the header (customer/vendor, date, document number, type).
3. Add lines (`ue_new_line` 34 libraries / 184 occurrences).
4. Choose an item / account / asset through a lookup (`ue_choice` 50 / 380).
5. Enter quantity, price, discount, tax, expiry, remarks.
6. Validate (`ue_validate` 31 / 161; `ue_validate_lines_maint` 33 / 174).
7. Save (`ue_presave` 46 / 332 -> `ue_save` 30 / 126 -> `ue_postsave` 39 / 175).
8. Post and print (`ue_print` 28 / 153, `ue_preprint` 27 / 130).

### 5.2 Maintenance

`w_maint_*` (67 base) is a record-at-a-time editor with lookup fields and code/name pairs. It is the
natural home of a generic CRUD page. Many screens carry explicit duplicate checks and length checks
(see §6).

### 5.3 Master-detail

`w_mdt_*` (22 base) shows one master and dependent children. The generic `w_master_detail` and
`w_mcv_sheet` windows are the framework implementation; `uo_dw_master` and `uo_dw_detail` are the
reusable DataWindow user objects. The target can implement this once as a `MasterDetailPage<TMaster,
TDetail>`.

### 5.4 Selection dialogs

`w_choice_*` (7 base) are modal pickers. Examples: `w_choice_item_company`,
`w_choice_item_company_vendor`, `w_choice_vendor_company`, `w_choice_currencies`,
`w_choice_it_un_convr`, `w_choice_rfq_vendor`, `w_choice_item_this_order`. These should become one
reusable lookup component, not seven copies.

### 5.5 Mode and dirty state

- `ue_mode` occurs in 47 libraries / 341 times: the window has an explicit view/edit/new mode.
- `ue_check_changes` occurs in 3 libraries / 14 times: the window detects unsaved edits.
- Observed guard messages: `"Changes not saved"`, `"Save changes ?"`,
  `"You must save first the current invoice before making a new one"`,
  `"You must save first the current invoice before closing"`.

**Inference, high confidence.** The target needs an explicit page mode (`View`, `Edit`, `New`) and a
dirty guard on navigation/close. Do not rely on browser unload alone.

### 5.6 Security gate

`security_info` stores `(user_code, com_code, window, control, status)`. `security_template` describes
window/control/object types, and `security_groupings` links users. Denial messages are stored in the
libraries (`"You are not allowed to save the data"`, `"You are not allowed to use this screen"`,
`"This user is not allowed to logon to the current company"`).

The target should enforce permission at **page + command + field** level, not only at menu level.

### 5.7 Localization and RTL

- 417 `_arb`, 334 `_eng`, 421 base names.
- `f_translate`, `gs_lang`, `module_language`, `module_lang_tran_type_1/2` and `system_messages`
  provide translated module/transaction/message text.
- Arabic screens imply right-to-left layout, but the static artifacts do not prove which controls
  mirror or which fonts are used.

The target should use one page with culture resources, not separate `_arb` / `_eng` pages. Keep
Arabic as a first-class locale (RTL, number/date formatting), not a later skin.

### 5.8 Printing

`w_print`, `w_print_any`, `w_print_any_withsql`, `w_print_generic`, `w_print_graph1`,
`w_print_graph6`, `w_print_redraw`, `w_print_shared_dw` are the print framework. Report windows and
`ue_print` / `ue_preprint` show that printing is a first-class command, not an afterthought.

The target needs a report service and a viewer with parameters, preview, print, and export. Report
layout is **Unknown** until golden outputs are collected.

---

## 6. UI text evidence

`scripts/extract_ui_text.ps1` scans the 114 baseline libraries and extracts printable strings that
look like labels or messages. It produced:

- **4,443** de-duplicated text candidates -> `data/ui_text_candidates.csv`
- **487** rule-like candidates -> `data/business_rule_candidates.csv`

These are **candidates**, not a complete string catalogue. Strings can be truncated by the binary
scanner, and the first library that contains a string is recorded. Use them to seed the localization
and validation backlog, then confirm with users.

Examples that directly describe UI behaviour:

| Wording (observed) | Library | What it implies |
|---|---|---|
| `You are not allowed to save the data` | `fas_g3.pbd` | Save is permission-gated |
| `You must save first the current invoice before making a new one` | `inv_t2.pbd` | Dirty-document guard |
| `Changes not saved` / `Save changes?` | `fmgances.pbd` | Unsaved-changes confirmation |
| `The data has been changed than the retrieved data` | `fmgances.pbd` | Optimistic concurrency check |
| `This Month Has Been Closed` | `pay_t1.pbd` | Period lock |
| `You can not exceed Credit limit` | `inv_t2.pbd` | Customer credit check |
| `This item is expired` | `inv_t2.pbd` | Expiry validation |
| `Not allowed to save with Item price is less than item cost` | `inv_t2.pbd` | Margin rule |
| `Both Debit & Credit sides must be equal` | `acc_s2.pbd` | Journal balance rule |
| `Working on this store is only allowed in its location` | `inv_t1.pbd` | Store/location restriction |
| `Can not modify, because you have posted before` | `sal_s3.pbd` | Posted documents are immutable |
| `All items that have no quantity have been deleted` | `inv_t5.pbd` | Line cleanup on save |

The full set is the best available substitute for the missing P-code when writing validation tests.

---

## 7. Screen-to-target mapping rules

| PB screen family | Target artifact | Rule |
|---|---|---|
| `w_genapp_frame`, `w_genapp_toolbars` | `MainLayout`, `NavigationMenu`, `CommandBar` | Build once |
| `w_master_detail`, `w_mcv_sheet` | `MasterDetailPage` | Build once |
| `w_maint_*` | `CrudPage<T>` | Generate from metadata |
| `w_mdt_*` | `MasterDetailPage<TMaster,TDetail>` | Generate from metadata |
| `w_header_lines_*` | `DocumentPage<THeader,TLine>` | Generate per document type |
| `w_choice_*` | `LookupDialog<T>` | One component, many data sources |
| `w_print*`, `w_*_report*` | `ReportViewer` | One viewer, many report definitions |
| `_arb` / `_eng` pairs | `IStringLocalizer` + culture | One page, two resources |
| `m_mcv_*` | Permission-filtered menu configuration | Data-driven, not code |

**Planning consequence:** do not plan 1,172 pages. Plan roughly **421 base screens**, minus duplicates
(`_old`, `_1`, `_2`, `_temp`, `_copy`, `_ext`, `_arbmaster`) after SME confirmation, plus one framework
implementation. Many base screens will collapse into a handful of generated patterns.

---

## 8. UI parity checklist (per screen)

For every screen kept in scope, capture:

- [ ] Screen name, module, Arabic/English variants, and the live menu path.
- [ ] Purpose, primary user role, and frequency of use.
- [ ] Header fields: label, data type, mandatory, default, lookup source, edit mask.
- [ ] Grid columns: order, width, label, computed/derived, sort, filter.
- [ ] Buttons/commands: New, Edit, Delete, Save, SilentSave, Query, ClearQuery, Choice, Print.
- [ ] Keyboard shortcuts and toolbar behaviour.
- [ ] Validation rules and exact messages (including spelling).
- [ ] Enable/disable and visible/hidden rules by mode and permission.
- [ ] Totals, rounding, currency, tax and discount calculations.
- [ ] Save side effects (posting, balances, serials, audit columns, downstream documents).
- [ ] Print/report output and export format.
- [ ] Arabic RTL behaviour and translated labels.
- [ ] Concurrency/refresh behaviour.
- [ ] Error paths and recovery.

Store the completed checklist next to the screen name so it can become an acceptance test.

---

## 9. Unknowns and what would close them

| Unknown | Why it matters | How to close it |
|---|---|---|
| Pixel layout, control positions, tab order | Visual parity and usability | Screen captures or a recorded walkthrough of each base screen |
| Field-level enable/visible rules | Behaviour parity | Walkthrough + DataWindow expressions (`d_*`) if they can be exported |
| DataWindow computed columns and display formats | Totals, masks, colours | Export DataWindow syntax from PowerBuilder; or observe outputs |
| Actual report layouts | Report rewrite | Print/PDF golden outputs for every report |
| Which screens are live | Scope control | Menu usage statistics or SME interviews |
| Which `_old` / `_1` / `_2` / `_temp` screens are obsolete | Avoid porting dead code | SME confirmation |
| Arabic RTL details and fonts | Bilingual UX | Captures of Arabic screens |
| Screen-level permissions in practice | Security parity | `security_info` extract + role matrix |
| Dynamic windows / DataWindows created at runtime | Completeness | Runtime instrumentation or PB source export |

**Bottom line:** the screen *inventory* and *taxonomy* are strong enough to plan and estimate. The
screen *specification* is not. A UI walkthrough with users is the next evidence step, and it can run
in parallel with the database work.

---

## 10. Generated artifacts for this document

| File | Content |
|---|---|
| `data/screen_catalog.csv` | 1,172 windows with module/type/flags |
| `data/report_catalog.csv` | 253 report candidates |
| `data/menu_catalog.csv` | 738 menus |
| `data/event_catalog.csv` | event names per library and occurrence counts |
| `data/ui_module_summary.csv` | screens per module x type |
| `data/ui_screen_families.csv` | naming-family counts and examples |
| `data/workflow_document_screens.csv` | document-entry screens with inferred kind |
| `data/ui_text_candidates.csv` | 4,443 UI text candidates |
| `data/business_rule_candidates.csv` | 487 rule-like strings |
| `scripts/extract_ui_text.ps1` | regenerates the two text catalogues |
| `scripts/make_ui_workflow_catalogs.ps1` | regenerates the summary/family/document tables |
