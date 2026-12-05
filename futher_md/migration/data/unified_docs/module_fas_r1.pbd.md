# Module: fas_r1.pbd

**Source file:** D:\mam\builds\unified\fas_r1.pbd
**Source folder:** future Elshamy\future25
**Last write:** 2012-03-19
**Size:** 0.46 MB (477184 bytes)
**SHA-256 prefix:** 3cf6f9744fd0
**Copies across build folders:** 5 (variants: 1)

> **Heuristic extraction.** This document was generated from printable strings
> found inside the compiled `.pbd` library. Object names may come from DataWindow
> definitions, comments, or string literals - not only from proven object definitions.
> P-code bodies (script logic) are **not** decodable with the tools available here.
> Treat every name below as a **candidate**, not a proven definition.

## Objects

### Window (8)

- `w_asset_barcode_print_arb` (occurrences: 12)
- `w_asset_barcode_print_eng` (occurrences: 4)
- `w_base_choice` (occurrences: 10)
- `w_base_multichoice` (occurrences: 3)
- `w_fas_anc_report_` (occurrences: 1)
- `w_fas_anc_report_arb` (occurrences: 46)
- `w_fas_anc_report_eng` (occurrences: 4)
- `w_mlevels_help` (occurrences: 3)

### DataWindow (20)

- `d_asset_barcode_print_arb` (occurrences: 3)
- `d_asset_barcode_print_eng` (occurrences: 2)
- `d_asset_class_list` (occurrences: 1)
- `d_com_chart_of_acc_select` (occurrences: 1)
- `d_company_vendors` (occurrences: 1)
- `d_cus_company_list` (occurrences: 1)
- `d_fas_003_d_02` (occurrences: 2)
- `d_fas_003_s_02` (occurrences: 2)
- `d_fas_asset_card_list` (occurrences: 2)
- `d_fas_card_subserial_list` (occurrences: 2)
- `d_fas_card_subserial_list_nf` (occurrences: 1)
- `d_fas_group_assets_list` (occurrences: 1)
- `d_fas_group_subserial_list` (occurrences: 1)
- `d_fas_group_subserial_list_nf` (occurrences: 1)
- `d_ml_account_chart_tree` (occurrences: 1)
- `d_ml_com_chart_tree_par` (occurrences: 1)
- `d_print_s6_d5_format1` (occurrences: 4)
- `d_print_s6_d5_format2` (occurrences: 1)
- `d_print_s6_d6_format1` (occurrences: 3)
- `d_print_s7_d5_format1` (occurrences: 2)

### DataStore (1)

- `ds_laser_label` (occurrences: 1)

### UserObject (4)

- `uo_any_array` (occurrences: 4)
- `uo_anything` (occurrences: 2)
- `uo_report_print` (occurrences: 22)
- `uo_save_as_button` (occurrences: 2)

### NVO (8)

- `n_appmanager` (occurrences: 4)
- `n_autoequation` (occurrences: 3)
- `n_barcode` (occurrences: 5)
- `n_ds` (occurrences: 3)
- `n_mm` (occurrences: 1)
- `n_name_l2` (occurrences: 1)
- `n_security` (occurrences: 4)
- `n_trans` (occurrences: 2)

## User Events

- `ue_keydown` (occurrences: 2)

## Screens (Windows)

| Window | Type | Flags | Libraries |
|---|---|---|---|
| w_asset_barcode_print_arb | Print | arabic | fas_r1.pbd |
| w_asset_barcode_print_eng | Print | english | fas_r1.pbd |
| w_base_choice | Selection dialog |  | acc_r1.pbd; acc_r2.pbd; acc_r3.pbd; acc_s1.pbd; acc_s2.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; common.pbd; fas_r1.pbd; fas_s1.pbd; fas_t1.pbd; fmgances.pbd; gen_s1.pbd; inv_r1.pbd; inv_r10.pbd; inv_r1055.pbd; inv_r11.pbd; inv_r2.pbd; inv_r3.pbd; inv_r4.pbd; inv_r5.pbd; inv_r5RADY.pbd; inv_r6.pbd; inv_r7.pbd; inv_r8.pbd; inv_r9.pbd; inv_s1.pbd; inv_s2.pbd; inv_s3.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; mtinvc.pbd; mtpay.pbd; pay_g1.pbd; pay_r2.pbd; pay_r3.pbd; pay_r4.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pay_t4.pbd; pur_r1.pbd; pur_r2.pbd; pur_s1.pbd; pur_s2.pbd; pur_t1.pbd; sal_g1.pbd; sal_r1.pbd; sal_r2.pbd; sal_s1.pbd; sal_s2.pbd; sal_s3.pbd; sal_t1.pbd; sal_t2.pbd; XXmtinv.pbd |
| w_base_multichoice | Form |  | fas_g1.pbd; fas_r1.pbd; pay_r1.pbd |
| w_fas_anc_report_ | Report |  | fas_r1.pbd |
| w_fas_anc_report_arb | Report | arabic | fas_r1.pbd |
| w_fas_anc_report_eng | Report | english | fas_r1.pbd |
| w_mlevels_help | Form |  | acc_r1.pbd; acc_r2.pbd; acc_r3.pbd; acc_s1.pbd; acc_s2.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; fas_r1.pbd; fas_s1.pbd; fas_t1.pbd; fmgances.pbd; inv_s1.pbd; inv_s3.pbd; inv_t1.pbd; inv_t3.pbd; inv_t5.pbd; mtacc.pbd; mtinvb.pbd; pay_s1.pbd; pay_t1.pbd; pur_s1.pbd; sal_s2.pbd; sal_s3.pbd; XXmtinv.pbd |

## Menus

No menus classified to this module.
## SQL Literals (sample)

No SQL literals extracted.
## UI Text Candidates (sample)

- `Addition Depriciation Accum.`
- `Are you sure you want to exit ?`
- `Asset Addition & Expenses Report`
- `Asset Addition Adjust.`
- `Asset Addition Return`
- `Asset Barcode Print`
- `Asset Class code`
- `Asset Class name`
- `Asset Depriciation Accum.`
- `Asset Expenses Adj.`
- `Asset Financial Status`
- `Asset serial :`
- `Asset Serial Has Expired`
- `Asset Transaction Report`
- `Asset Type :`
- `asset_card.fa_as_name_2 as col6 ,`
- `Assets Not used`
- `Cost Center :`
- `Cost Center Transfer`
- `Data entry error`
- _â€¦and 55 more_

## Business Rule / Message Candidates (sample)

- `Asset Serial Has Expired`
- `Serial already exist`
- `This Field Is required`

---

Generated from D:\mam\builds\unified\fas_r1.pbd using heuristic string extraction.
See D:\mam\migration\14-unified-build-specification.md for the merge method and scope register.
