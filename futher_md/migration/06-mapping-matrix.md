# 06 — Object and module mapping matrix

Two views: **module → target workstream**, and **save path → target artifacts**. Everything on the
left is observed; everything on the right is the proposed target.

## 1. Module → target workstream

Table counts are by name prefix in the 315-table schema. Library counts are unique hashes from
`data/pb_library_families.csv`.

| Module | PB libraries | Libs | Tables (prefix) | Target workstream | Priority |
|---|---|---:|---|---|---|
| Shell / framework | `future`, `fmgances`, `menus1..4`, `rlcomm`, `rep` | ~12 | `module`, `security`, `choice`, `current_settings` | Web shell, menu, security, i18n | P0 |
| Master data | `mtinv`, `mtinvb`, `mmmtinv`, `xxmtinv`, `mtinvd` | 7 | `item*` (39), `company*` (15), `customer*` (6), `vendor*` (5), `cur*` (4), `characteristic*` (4) | Reference data admin | P1 |
| Inventory transactions | `inv_*` (42 libraries) | 42 | `issue*` (5), `demand*` (4), `store*` (3), `balance*` (12) | Stock issue/receipt/transfer/adjust | P2 |
| Sales | `sal_*`, `mtsal` | 11 | `sales*` (4), `customer*` | Sales orders / invoices | P3 |
| Purchasing | `pur_*` | 9 | `purchase*` (4), `vendor*` | Purchase orders / receiving | P3 |
| Accounting / GL | `acc_*`, `gen_*`, `mtgen` | 19 | `gl*` (18), `balance*` (12), `year*` (3) | Journals, balances, period close | P4 |
| Fixed assets | `fas_*` | 12 | `fa*` (7) | Asset register, depreciation, posting | P5 |
| Payroll | `pay_*` | 13 | `emp*` (9), `payslip*` (5), `ratr*` (6) | Payroll runs, payslips | P6 |
| Reports | report windows in all families + `rep` | — | cross-module | Shared report model + exporters | P1 (continuous) |

`P0` is required before any other module; `P1` unlocks data for the rest.

### Framework objects to port once

| PB object | Count / evidence | Target |
|---|---|---|
| `w_genapp_frame` | present | `_Layout` + navigation |
| `n_appmanager` | present | `IAppContext` |
| `n_security` | present | Policy-based authorization |
| `w_master_detail`, `w_mcv_sheet` | present | `MasterDetailPage` |
| `uo_dw_master`, `uo_dw_detail` | present | `MasterGrid`, `DetailGrid` |
| `m_mcv_frame` + 48 `m_mcv_*` menus | 48 menus | Permission-filtered menu config |
| `m_maint_master_detail`, `m_maint_header_lines` | present | Toolbar configuration for master-detail |
| `f_translate`, `gs_lang` | present | `IStringLocalizer` + culture switch |
| `*_arb` / `*_eng` pairs | widespread | One page + resources |

## 2. Save path mapping

The save feature was the subject of the earlier investigation; this table turns it into target work.

| PB artifact | Observed evidence | Target artifact | Confidence |
|---|---|---|---|
| `m_save` menu item | `menus1.pbd` `&Save`, `Ctrl+S`/`F8`, toolbar `Save!`, `"SAVE" ue_action` | Menu item → `SaveCommand` | High (operands adjacent) |
| `m_msave` | menu member alongside `m_save` | `SaveCommand` with mode flag | Low — semantics unknown |
| `m_savewithoutpost(ing)` | menu/security names | `SaveCommand` with `Post=false` + permission | Medium |
| `ue_action` dispatcher | `fmgances.pbd` ~406,928: `NEW/EDIT/DELETE/SAVE/SAVESILENT/QUERY/CLEARQUERY/RETRIEVE` | `IWindowCommand` handlers | High (literal case table) |
| `ue_save` | declared in 29 `future_25` libraries | `SaveHandler` | Medium |
| `ue_presave` | 371 occurrences; DataWindow event table | `PreSave` pipeline behaviour | Medium |
| `ue_postsave` | 191 occurrences | `PostSave` pipeline behaviour | Medium |
| `of_save` | 20 libraries | `SaveService` | Medium |
| `of_save_data` | 8 references in `fas_s1.pbd` | `FixedAssetPostingService` (save-with-posting) | Low |
| `of_checksecuritystatus`, `inv_security` | `fmgances.pbd`, messages | `IAuthorizationService` policy check | High (names + message) |
| `"You are not allowed to save the data"` | stored literal | Localized 403/denial | High (literal) |
| `"Changes not saved"` / `"Save changes?"` | stored literal | Navigation/unsaved-changes guard | High (literal) |
| `SAVESILENT` | dispatch table | `SaveCommand { Silent = true }` | Medium |
| `ib_saved`, `ib_issue_saved`, `is_exit_with_save` | variable names | `IsDirty` / `HasSaved` state | Medium |

### Save controls by family

| Control | Parent windows (observed) | Target |
|---|---|---|
| `cb_save` | `w_select_dw` (9 libraries), `w_item_store_open_bal_arb`, `w_update_reorder_max_item_arb`, `w_select_company_items_arb`, `w_select_items_company_stores_arb` | Primary save button on forms/grids |
| `cb_saveas` | `w_sales_item_report1_arb` (9), `es_item_report_salman_cus_arb`, `w_follow_of_total_trans_report_arb`, + report windows | Export as xlsx/csv/pdf |
| `cb_save_to_ext_file` | `w_balance_report_arb`, `w_balance_report_sha3r_arb`, `w_ocasyon_report_arb` | CSV/ASCII export |
| `cb_savetoexcel` | `w_one_trans_item_report_arb` | xlsx export |
| `cb_save_to_file` | `w_not_posted_items_arb` | File export |
| `cb_savedat` | `w_ven_sales_item_report_arb` | Dataset snapshot — semantics unknown, investigate |
| `cb_save_as` / `cb_save_open_balance` | `w_sales_of_itemgroup_arb`, `w_request_arb`, open-balance windows | Save-as / special save |
| `uo_save_as_button` | 148 occurrences | Reusable `ExportButton` component |

### Table-level writes seen as literals

These are **embedded SQL literals**, not proof of the live write path (they contain placeholder
values and 2012-era timestamps):

| Statement (literal) | File | Table |
|---|---|---|
| `update item_master set itm_din_num =' ' …` | `inv_s2.pbd` | `item_master` |
| `update customer set cus_telephone_1 …` | `sal_t2.pbd` | `customer` |
| `update …` fragments | `inv_r9.pbd` | `characteristic_dat`, `characteristic_rep_form_i` |
| `update …` fragments | `fas_g2.pbd` | `licenses_modules` |
| `update …` fragments | `rep_branchs.pbd` | `serials` |
| `update …` fragments | `future.pbd` | `company`, `current_settings` |
| `insert into t_db` ×124 | `future.pbd` | `t_db` |

The target must re-derive the write mapping per screen (see `07-verification-and-unknowns.md`).

## 3. Screen-level mapping template

For each screen in the Phase 1 catalogue, fill one row:

| Field | Example (`w_item_data`) |
|---|---|
| Legacy window | `w_item_data` |
| Menu entry | `m_mcv_*` → item maintenance |
| Primary tables | `item_master`, `item_company`, `item_company_price`, `item_unit` |
| Child relations | prices, units, stores (via FKs to `item_master`) |
| Commands | New, Edit, Delete, Save, SaveSilent, Query, Retrieve, Export |
| Validation | *Unknown — derive from DataWindow rules and users* |
| Computed fields | *Unknown — derive from users and fixtures* |
| Security policy | `Item.Edit` / `Item.Save` (derived from `n_security` checks) |
| Target route | `/inventory/items/{id}` |
| Parity fixtures | create/edit/delete + export golden file |
| Status | not started / in progress / UAT / done |

## 4. Variant collapse rules

| Pattern | Action |
|---|---|
| `*_arb` + `*_eng` | One page + `ar`/`en` resources |
| `*old`, `*RADY`, `*-rady-`, `* 2` | Exclude as dead/experimental unless owner confirms |
| `*_temp`, `*_dowload` tables | Staging; exclude from business schema unless referenced by live screens |
| `pbcat*` | PowerBuilder catalogue; do not migrate |
| Duplicate libraries across build folders | Use the Phase 0 baseline hash |

## 5. Deliverables per module

1. Screen catalogue with acceptance criteria.
2. Domain rules document (validated with business owner).
3. Pages/components built on the Phase 6 framework.
4. Integration + parity tests.
5. UAT sign-off and reconciliation report.
