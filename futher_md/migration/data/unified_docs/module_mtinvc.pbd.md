# Module: mtinvc.pbd

**Source file:** D:\mam\builds\unified\mtinvc.pbd
**Source folder:** builds\future_25_2026
**Last write:** 2026-09-12
**Size:** 0.1 MB (100352 bytes)
**SHA-256 prefix:** 8284b252da68
**Copies across build folders:** 6 (variants: 3)

> **Heuristic extraction.** This document was generated from printable strings
> found inside the compiled `.pbd` library. Object names may come from DataWindow
> definitions, comments, or string literals - not only from proven object definitions.
> P-code bodies (script logic) are **not** decodable with the tools available here.
> Treat every name below as a **candidate**, not a proven definition.

## Objects

### Window (6)

- `w_base_choice` (occurrences: 7)
- `w_batch_no_qty_arb` (occurrences: 4)
- `w_cus_card_data` (occurrences: 1)
- `w_mlevels_select` (occurrences: 3)
- `w_print_any` (occurrences: 3)
- `w_ven_card_data` (occurrences: 1)

### DataWindow (14)

- `d_batches_arb` (occurrences: 3)
- `d_com_cus_nature_country_help` (occurrences: 2)
- `d_com_cus_nature_help` (occurrences: 2)
- `d_com_cus_sub_of_master_country_help` (occurrences: 1)
- `d_com_cus_sub_of_master_help` (occurrences: 1)
- `d_com_ven_nature_country_help` (occurrences: 2)
- `d_com_ven_nature_help` (occurrences: 2)
- `d_com_ven_sub_of_master_help` (occurrences: 1)
- `d_company_list_rep` (occurrences: 1)
- `d_compos_ratr_issue_from_date_to_date` (occurrences: 1)
- `d_ind_master` (occurrences: 1)
- `d_ml_countries_` (occurrences: 1)
- `d_ml_countries_par` (occurrences: 1)
- `d_users_list` (occurrences: 1)

### UserObject (3)

- `uo_any_array` (occurrences: 2)
- `uo_anything` (occurrences: 2)
- `uo_save_as_button` (occurrences: 2)

### NVO (3)

- `n_appmanager` (occurrences: 2)
- `n_security` (occurrences: 2)
- `n_trans` (occurrences: 2)

## User Events

No user events extracted.
## Screens (Windows)

| Window | Type | Flags | Libraries |
|---|---|---|---|
| w_base_choice | Selection dialog |  | acc_r1.pbd; acc_r2.pbd; acc_r3.pbd; acc_s1.pbd; acc_s2.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; common.pbd; fas_r1.pbd; fas_s1.pbd; fas_t1.pbd; fmgances.pbd; gen_s1.pbd; inv_r1.pbd; inv_r10.pbd; inv_r1055.pbd; inv_r11.pbd; inv_r2.pbd; inv_r3.pbd; inv_r4.pbd; inv_r5.pbd; inv_r5RADY.pbd; inv_r6.pbd; inv_r7.pbd; inv_r8.pbd; inv_r9.pbd; inv_s1.pbd; inv_s2.pbd; inv_s3.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; mtinvc.pbd; mtpay.pbd; pay_g1.pbd; pay_r2.pbd; pay_r3.pbd; pay_r4.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pay_t4.pbd; pur_r1.pbd; pur_r2.pbd; pur_s1.pbd; pur_s2.pbd; pur_t1.pbd; sal_g1.pbd; sal_r1.pbd; sal_r2.pbd; sal_s1.pbd; sal_s2.pbd; sal_s3.pbd; sal_t1.pbd; sal_t2.pbd; XXmtinv.pbd |
| w_batch_no_qty_arb | Form | arabic | mtinvc.pbd |
| w_cus_card_data | Form |  | mtinvc.pbd; sal_r1.pbd |
| w_mlevels_select | Form |  | acc_r2.pbd; acc_r3.pbd; acc_s1.pbd; acc_s2.pbd; fmgances.pbd; gen_s1.pbd; inv_r1.pbd; inv_r10.pbd; inv_r1055.pbd; inv_r2.pbd; inv_r3.pbd; inv_r5.pbd; inv_r5RADY.pbd; inv_r7.pbd; inv_r8.pbd; inv_r9.pbd; inv_s1.pbd; inv_s2.pbd; inv_s3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtinv.pbd; mtinvb.pbd; mtinvc.pbd; mtpay.pbd; pay_g1.pbd; pay_r1.pbd; pay_r2.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pay_t4.pbd; pur_r1.pbd; pur_r2.pbd; pur_s1.pbd; pur_s2.pbd; sal_g1.pbd; sal_r1.pbd; sal_r2.pbd; sal_s1.pbd; sal_s2.pbd; sal_s3.pbd; XXmtinv.pbd |
| w_print_any | Print |  | acc_r1.pbd; acc_r2.pbd; acc_r3.pbd; acc_r4.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; gen_s1.pbd; inv_r1.pbd; inv_r10.pbd; inv_r1055.pbd; inv_r2.pbd; inv_r3.pbd; inv_r4.pbd; inv_r5.pbd; inv_r5RADY.pbd; inv_r6.pbd; inv_r7.pbd; inv_r8.pbd; inv_r9.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; mtinvc.pbd; pay_g1.pbd; pay_r1.pbd; pay_r2.pbd; pay_r3.pbd; pay_r4.pbd; pay_t1.pbd; pay_t4.pbd; pur_r1.pbd; pur_r2.pbd; pur_t1.pbd; sal_g1.pbd; sal_r1.pbd; sal_r2.pbd; sal_s2.pbd; sal_t1.pbd; sal_t2.pbd; XXmtacc.pbd; XXmtinv.pbd |
| w_ven_card_data | Form |  | mtinvc.pbd; sal_r1.pbd |

## Menus

No menus classified to this module.
## SQL Literals (sample)

No SQL literals extracted.
## UI Text Candidates (sample)

- `Error retrieving data...`
- `i.ITM_CODE AS item_code,`
- `i.ITM_NAME_L1 AS item_name,`

## Business Rule / Message Candidates (sample)

No rule/message candidates extracted.
---

Generated from D:\mam\builds\unified\mtinvc.pbd using heuristic string extraction.
See D:\mam\migration\14-unified-build-specification.md for the merge method and scope register.
