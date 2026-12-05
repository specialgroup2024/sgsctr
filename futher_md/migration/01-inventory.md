# 01 — Application inventory

Everything below is observed from the shipped files. Byte-level object names come from scanning the
134 unique `.pbd` libraries; counts are distinct identifier tokens of at least 5 characters, so very
short or truncated names are excluded.

## 1. Launcher

| Property | Value |
|---|---|
| Executable | `future.exe` |
| Format | PE32, x86 (`machine` 0x14C), image base `0x10000000` |
| Imports | `PBVM90.dll`, `KERNEL32.dll` — PowerBuilder 9 runtime only |
| Import functions | 37 |
| Resources | RT_VERSION, RT_MANIFEST |
| Evidence | `ev_28ee5ccb…`, `ev_7059c797…` |

`future.exe` is a thin PowerBuilder launcher; all application logic lives in the `.pbd` libraries and
the database. There is no .NET or Java runtime involved.

## 2. Build variants

| Folder | `.pbd` files | `future.exe` SHA-256 | Exe date | Notes |
|---|---:|---|---|---|
| `future_25` | 114 | `2e74e029…6a98c92f` | 2012-03-18 | Baseline analysed for the save feature |
| `future_25 old` | 114 | same 2012 build | 2012-03-18 | Older copy |
| `future_25-Special` | 228 | same 2012 build | 2012-03-18 | Contains nested `future_25` copy; duplicates |
| `future Elshamy\future25` | 117 | `c941d694…af668a1` | 2018-08-27 | Only 2018 launcher; **ships the database and log** |

Total: **573 `.pbd` files, 134 unique by SHA-256**. The same library name can appear in several
folders with different content, so hashes — not names — define identity.

Library differences between `future_25` and `future Elshamy\future25`:

- only in `future Elshamy`: `inv_r10old.pbd`, `inv_r5RADY.pbd`, `mtacc 2.pbd`, `mtaccold.pbd`,
  `mtinvb-rady-amr.pbd`
- only in `future_25`: `inv_r1055.pbd`, `inv_t58.pbd`

Newest library timestamps: `pur_r2.pbd` 2021-06-21, `inv_r5.pbd` 2020-11-18 in both
`future_25` and `future_25-Special`; `mtinvb.pbd` 2021-03-17 in `future Elshamy`.

> Build authority is an open Unknown (see `07-verification-and-unknowns.md`). Pick a baseline by
> business owner confirmation, not by timestamp.

## 3. Library families (by filename prefix)

`files` counts copies across all build folders; `libraries` counts unique hashes.

| Family | Libraries | Files | Bytes | Likely domain |
|---|---:|---:|---:|---|
| `inv` | 42 | 140 | 92,913,152 | Inventory / items / transactions |
| `acc` | 16 | 65 | 14,473,216 | Accounting |
| `pay` | 13 | 70 | 11,738,112 | Payroll |
| `fas` | 12 | 60 | 4,065,280 | Fixed assets |
| `sal` | 10 | 40 | 11,018,240 | Sales |
| `pur` | 9 | 35 | 8,721,408 | Purchasing |
| `gen` | 2 | 10 | 1,895,936 | General ledger |
| `mtinv` | 2 | 5 | 4,448,256 | Inventory master tables |
| `future` | 2 | 10 | 1,153,536 | Application shell / shared |
| `mtinvb` | 2 | 5 | 1,461,760 | Inventory (branch/variant) |
| `mmmtinv` | 1 | 5 | 1,120,768 | Inventory (variant) |
| `mtgen` | 1 | 1 | 212,992 | General (variant) |
| `rlcomm` | 1 | 5 | 442,368 | Shared/common |
| `fmgances` | 1 | 5 | 731,648 | Ancestor windows/objects |
| `mtsal` | 1 | 5 | 58,368 | Sales master |
| `mtinvd` | 1 | 4 | 4,096 | Inventory stub |
| `xxmtinv` | 1 | 5 | 1,682,432 | Inventory (variant) |
| `menus2`/`menus3` | 2 | 10 | 3,859,136 | Additional menus |
| `rep` | 1 | 5 | 229,376 | Reporting helpers |

`future_25-Special` duplicates the 2012 build, which is why its file count is highest.

## 4. Object inventory (unique libraries)

| Category | Distinct names | Examples |
|---|---:|---|
| Windows | 1,168 | `w_acc_cost_center_report`, `w_master_detail`, `w_mcv_sheet`, `w_genapp_frame` |
| Menus | 737 | `m_mcv_frame`, `m_mcv_payroll`, `m_maint_header_lines` |
| DataWindows | 3,414 | `d_acc_cost_center_credit_arb`, `d_paper_follow_up1_arb` |
| DataStores | 328 | `ds_acc_values`, `ds_account_data` |
| User objects / NVOs | 178 | `n_appmanager`, `n_security`, `uo_dw_master`, `uo_dw_detail`, `uo_save_as_button` |
| Global functions | 151 | `f_translate`, `f_acc_open_balance` |
| Object functions | 620 | `of_save`, `of_save_data`, `of_checksecuritystatus` |
| Structures | 261 | `s_address`, `s_choice` |
| User events | 104 | `ue_action`, `ue_save`, `ue_presave`, `ue_postsave`, `ue_delete` |
| External functions | 19 | `uf_check_date_range`, `uf_default_sort` |
| Control names | 986 | `cb_save`, `cb_saveas`, `cb_savetoexcel` |
| Instance variables | 1,046 | `ib_saved`, `ib_issue_saved`, `is_exit_with_save` |
| Global variables | 241 | `gs_lang`, `gs_company`, `gn_manager` |

Raw totals: **41,641 distinct identifier tokens**, **12,744 distinct `object`member` pairs**.
Token-level counts overstate real class counts (variables and truncated fragments share prefixes),
so use these as scale indicators, not as an exact component census.

### Framework classes confirmed present

`n_appmanager`, `n_security`, `w_master_detail`, `w_mcv_sheet`, `uo_dw_master`, `uo_dw_detail`,
`uo_any_array`, `m_maint_master_detail`, `m_maint_header_lines`, `w_genapp_frame`, `f_translate`,
`uo_save_as_button`.

### Menu framework

48 menu objects follow the `m_mcv_*` pattern, e.g. `m_mcv_frame`, `m_mcv_fixed_assets`,
`m_mcv_general_ledger`, `m_mcv_main_sheet`, `m_mcv_payroll`, each with `_arb` (Arabic) and usually
`_master_detail` / `_sheet` variants. Note the shipped typo `m_mcv_payroll_master_delail`.

## 5. Database inventory

Source: `D:\mam\future Elshamy\future25\Data\fmgret.db` (120,193,024 bytes) and recovered DDL in
`fmgret.log` (16,842,752 bytes); engine confirmed as **SQL Anywhere 9.0.2.2451**.

| Metric | Value |
|---|---:|
| Tables | 315 |
| Columns | 4,997 |
| Tables with primary key | 296 |
| Tables without primary key | 19 |
| Foreign-key constraints | 473 |
| Explicit non-PK indexes | 30 |
| Views | 1 (`promotion_view`) |
| Average columns/table | 15.9 |

### Column types

| Type | Columns |
|---|---:|
| `char` | 1,641 |
| `varchar` | 1,028 |
| `numeric` | 993 |
| `timestamp` | 604 |
| `double` | 418 |
| `integer` | 151 |
| `date` | 54 |
| `time` | 38 |
| `smallint` | 31 |
| `real` | 14 |
| `decimal` | 12 |
| `datetime` | 11 |
| `long varchar` | 2 |

The schema is character-heavy and numeric-heavy: most business data is fixed-width codes plus
`numeric(p,s)` amounts, not free text. Maximum `char`/`varchar` length is **1,000**; no text column
exceeds 4,000 characters.

### Largest tables

| Table | Columns |
|---|---:|
| `item_master` | 104 |
| `shifts_money` | 75 |
| `customer` | 71 |
| `employee` | 68 |
| `company` | 66 |
| `issue_trans_header` | 61 |
| `item_company` | 58 |
| `general_rule` | 57 |

### Most-referenced parent tables (FK fan-in)

`company` 55, `company_chart_of_account` 35, `item_unit` 26, `item_store_company` 21,
`currency` 21, `item_company` 19, `employee` 18, `customer_comapny` 16, `company_stores` 12,
`company_vendors` 11, `company_cost_centers` 10, `salesman` 10, `company_account_chart_tree` 10,
`item_master` 8.

The tenant/company entity is the hub of the model — multi-company is a first-class concept, and the
target schema and authorization model must preserve it.

### Tables by name prefix

| Prefix | Tables | Prefix | Tables |
|---|---:|---|---:|
| `item` | 39 | `issue` | 5 |
| `gl` | 18 | `demand` | 4 |
| `company` | 15 | `sales` | 4 |
| `balance` | 12 | `security` | 4 |
| `emp` | 9 | `choice` | 4 |
| `fa` | 7 | `purchase` | 4 |
| `ratr` | 6 | `cur` | 4 |
| `customer` | 6 | `characteristic` | 4 |
| `payslip` | 5 | `year` | 3 |
| `module` | 5 | `store` | 3 |
| `vendor` | 5 | | |
| `promotion` | 5 | | |

### Tables without a primary key

`alico`, `bal_trace`, `branch_items`, `branch_items_temp`, `credit_report`, `current_settings`,
`item_vendor_dowload`, `item_vendor_dowload_temp`, `lupdate`, `newcodes`, `pbcatcol`, `pbcatedt`,
`pbcatfmt`, `pbcatvld`, `quta`, `shift_report`, `sysuserperm`, `t_db`, `trans_details`.

Four of these (`pbcatcol`, `pbcatedt`, `pbcatfmt`, `pbcatvld`) are PowerBuilder catalogue tables, not
business data. `*_temp`, `lupdate`, `newcodes` look like staging/utility tables. The rest need an
explicit decision (surrogate key or accept no key).

## 6. Shipped data artifacts

`D:\mam\future Elshamy\future25\Data\`:

| File | Size | Meaning |
|---|---:|---|
| `fmgret.db` | 120,193,024 | The application database (password-protected DBA account) |
| `fmgret.log` | 16,842,752 | SQL Anywhere transaction log; source of the recovered DDL |
| `item.txt` | 279 | One comma-separated `item_master` row (104 fields), written 2018-01-25 |

`item.txt` proves the application writes CSV text exports beside the database (consistent with the
report windows' `saveasascii` / `Excel file (*.xls)` strings).

## 7. Inventory limits

- `pbd` is rejected by REA (`unsupported binary format`); names are read from raw bytes at cp1252.
- PBD junk markers (`DAT*`) truncate some identifiers; names containing `_mcv_warehouse_arb`,
  `nts_arb`, `es_item_report_salman_cus_arb` are extraction artifacts, not real object names.
- Token counts include variables, controls and fragments; they are not a class census.
- The database was not opened live; all schema facts come from the recovered log DDL.
