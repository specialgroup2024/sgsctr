# Module: sal_g1.pbd

**Source file:** D:\mam\builds\unified\sal_g1.pbd
**Source folder:** future Elshamy\future25
**Last write:** 2012-03-19
**Size:** 0.32 MB (338432 bytes)
**SHA-256 prefix:** f9a019261165
**Copies across build folders:** 5 (variants: 2)

> **Heuristic extraction.** This document was generated from printable strings
> found inside the compiled `.pbd` library. Object names may come from DataWindow
> definitions, comments, or string literals - not only from proven object definitions.
> P-code bodies (script logic) are **not** decodable with the tools available here.
> Treat every name below as a **candidate**, not a proven definition.

## Objects

### Window (8)

- `w_base_choice` (occurrences: 4)
- `w_customer_dis_report_arb` (occurrences: 4)
- `w_header_line_contracts` (occurrences: 1)
- `w_header_line_contracts_arb` (occurrences: 3)
- `w_header_lines` (occurrences: 13)
- `w_mlevels_select` (occurrences: 4)
- `w_print_any` (occurrences: 6)
- `w_special_items_dist` (occurrences: 4)

### Menu (6)

- `m_co` (occurrences: 1)
- `m_company` (occurrences: 1)
- `m_company_price` (occurrences: 1)
- `m_mcv_frame` (occurrences: 2)
- `m_mcv_sales_orders_master_detail_arb` (occurrences: 3)
- `m_test_fmg_maintenance` (occurrences: 1)

### DataWindow (25)

- `d_choice_comp_contract_customer_arb` (occurrences: 1)
- `d_choice_comp_customer_arb` (occurrences: 1)
- `d_choice_comp_customer_eng` (occurrences: 1)
- `d_choice_dist_man_arb` (occurrences: 1)
- `d_choice_dist_man_eng` (occurrences: 1)
- `d_choice_sales_man_report_arb` (occurrences: 1)
- `d_choice_sales_man_sd_arb` (occurrences: 1)
- `d_choice_sales_man_sd_eng` (occurrences: 1)
- `d_com_cus_help` (occurrences: 1)
- `d_com_cus_nature_help` (occurrences: 1)
- `d_contract_detail_arb` (occurrences: 2)
- `d_contract_line_master` (occurrences: 1)
- `d_contract_line_master_arb` (occurrences: 2)
- `d_contract_master` (occurrences: 1)
- `d_contract_master_arb` (occurrences: 2)
- `d_contract_master_eng` (occurrences: 1)
- `d_contract_master_help_arb` (occurrences: 1)
- `d_cus_contract_header_detail_arb` (occurrences: 1)
- `d_cus_contract_header_master_arb` (occurrences: 1)
- `d_cus_dis_status_report_arb` (occurrences: 1)
- `d_ml_item_groub_par` (occurrences: 1)
- `d_ml_item_group` (occurrences: 1)
- `d_ml_medical_ins` (occurrences: 1)
- `d_ml_medical_ins_par` (occurrences: 1)
- `d_secound_customer` (occurrences: 1)

### DataStore (1)

- `ds_cus_contract` (occurrences: 1)

### UserObject (11)

- `uo_any_array` (occurrences: 4)
- `uo_anything` (occurrences: 4)
- `uo_dw_finder` (occurrences: 11)
- `uo_dw_header_detail` (occurrences: 2)
- `uo_dw_header_master` (occurrences: 2)
- `uo_dw_lines_detail` (occurrences: 2)
- `uo_dw_lines_master` (occurrences: 2)
- `uo_dw_sorter` (occurrences: 6)
- `uo_finder` (occurrences: 6)
- `uo_save_as_button` (occurrences: 2)
- `uo_sorter` (occurrences: 6)

### NVO (3)

- `n_appmanager` (occurrences: 14)
- `n_security` (occurrences: 4)
- `n_trans` (occurrences: 16)

## User Events

- `ue_choice` (occurrences: 2)
- `ue_delete_line` (occurrences: 2)
- `ue_edit` (occurrences: 2)
- `ue_mode` (occurrences: 2)
- `ue_new` (occurrences: 2)
- `ue_new_line` (occurrences: 2)
- `ue_pre_refresh` (occurrences: 2)
- `ue_predelete` (occurrences: 2)
- `ue_preprint` (occurrences: 2)
- `ue_presave` (occurrences: 2)
- `ue_print` (occurrences: 2)
- `ue_refresh_header_detail` (occurrences: 2)
- `ue_refresh_lines_master` (occurrences: 2)
- `ue_save` (occurrences: 2)
- `ue_serialize` (occurrences: 2)
- `ue_validate` (occurrences: 2)
- `ue_validate_lines_maint` (occurrences: 2)
- `ue_validation` (occurrences: 2)

## Screens (Windows)

| Window | Type | Flags | Libraries |
|---|---|---|---|
| w_base_choice | Selection dialog |  | acc_r1.pbd; acc_r2.pbd; acc_r3.pbd; acc_s1.pbd; acc_s2.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; common.pbd; fas_r1.pbd; fas_s1.pbd; fas_t1.pbd; fmgances.pbd; gen_s1.pbd; inv_r1.pbd; inv_r10.pbd; inv_r1055.pbd; inv_r11.pbd; inv_r2.pbd; inv_r3.pbd; inv_r4.pbd; inv_r5.pbd; inv_r5RADY.pbd; inv_r6.pbd; inv_r7.pbd; inv_r8.pbd; inv_r9.pbd; inv_s1.pbd; inv_s2.pbd; inv_s3.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; mtinvc.pbd; mtpay.pbd; pay_g1.pbd; pay_r2.pbd; pay_r3.pbd; pay_r4.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pay_t4.pbd; pur_r1.pbd; pur_r2.pbd; pur_s1.pbd; pur_s2.pbd; pur_t1.pbd; sal_g1.pbd; sal_r1.pbd; sal_r2.pbd; sal_s1.pbd; sal_s2.pbd; sal_s3.pbd; sal_t1.pbd; sal_t2.pbd; XXmtinv.pbd |
| w_customer_dis_report_arb | Report | arabic | sal_g1.pbd |
| w_header_line_contracts | Transaction entry |  | menus2.pbd; sal_g1.pbd |
| w_header_line_contracts_arb | Transaction entry | arabic | sal_g1.pbd |
| w_header_lines | Framework |  | acc_r2.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; fas_t1.pbd; fmgances.pbd; future.pbd; gen_s1.pbd; inv_r1.pbd; inv_s1.pbd; inv_s3.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; pay_r2.pbd; pay_r4.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pur_t1.pbd; sal_g1.pbd; sal_s2.pbd; sal_s3.pbd; sal_t1.pbd; sal_t2.pbd; XXmtacc.pbd; XXmtinv.pbd |
| w_mlevels_select | Form |  | acc_r2.pbd; acc_r3.pbd; acc_s1.pbd; acc_s2.pbd; fmgances.pbd; gen_s1.pbd; inv_r1.pbd; inv_r10.pbd; inv_r1055.pbd; inv_r2.pbd; inv_r3.pbd; inv_r5.pbd; inv_r5RADY.pbd; inv_r7.pbd; inv_r8.pbd; inv_r9.pbd; inv_s1.pbd; inv_s2.pbd; inv_s3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtinv.pbd; mtinvb.pbd; mtinvc.pbd; mtpay.pbd; pay_g1.pbd; pay_r1.pbd; pay_r2.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pay_t4.pbd; pur_r1.pbd; pur_r2.pbd; pur_s1.pbd; pur_s2.pbd; sal_g1.pbd; sal_r1.pbd; sal_r2.pbd; sal_s1.pbd; sal_s2.pbd; sal_s3.pbd; XXmtinv.pbd |
| w_print_any | Print |  | acc_r1.pbd; acc_r2.pbd; acc_r3.pbd; acc_r4.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; gen_s1.pbd; inv_r1.pbd; inv_r10.pbd; inv_r1055.pbd; inv_r2.pbd; inv_r3.pbd; inv_r4.pbd; inv_r5.pbd; inv_r5RADY.pbd; inv_r6.pbd; inv_r7.pbd; inv_r8.pbd; inv_r9.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; mtinvc.pbd; pay_g1.pbd; pay_r1.pbd; pay_r2.pbd; pay_r3.pbd; pay_r4.pbd; pay_t1.pbd; pay_t4.pbd; pur_r1.pbd; pur_r2.pbd; pur_t1.pbd; sal_g1.pbd; sal_r1.pbd; sal_r2.pbd; sal_s2.pbd; sal_t1.pbd; sal_t2.pbd; XXmtacc.pbd; XXmtinv.pbd |
| w_special_items_dist | Form |  | sal_g1.pbd |

## Menus

- `m_company` (libraries: inv_r1.pbd; inv_r3.pbd; inv_r4.pbd; inv_r5.pbd; inv_r5RADY.pbd; inv_r8.pbd; inv_s1.pbd; inv_s2.pbd; inv_s3.pbd; inv_t1.pbd; inv_t2.pbd; inv_t58.pbd; inv_t6.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtinv.pbd; mtinvb.pbd; pur_t1.pbd; sal_g1.pbd; XXmtinv.pbd)
- `m_company_price` (libraries: inv_r4.pbd; inv_t58.pbd; mtinv.pbd; sal_g1.pbd; sal_s3.pbd)
- `m_mcv_frame` (libraries: acc_r2.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; fas_t1.pbd; fmgances.pbd; future.pbd; gen_s1.pbd; inv_r1.pbd; inv_s1.pbd; inv_s3.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; menus1.pbd; menus2.pbd; menus3.pbd; menus4.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; pay_r2.pbd; pay_r4.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pur_t1.pbd; sal_g1.pbd; sal_s2.pbd; sal_s3.pbd; sal_t1.pbd; sal_t2.pbd; XXmenus3.pbd; XXmtacc.pbd; XXmtinv.pbd)
- `m_mcv_sales_orders_master_detail_arb (Arabic variant)` (libraries: acc_s1.pbd; future.pbd; menus2.pbd; mtinv.pbd; pay_t2.pbd; sal_g1.pbd; sal_s1.pbd; sal_s2.pbd; sal_s3.pbd; sal_t1.pbd; sal_t2.pbd)
- `m_test_fmg_maintenance` (libraries: acc_r2.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; fas_t1.pbd; fmgances.pbd; future.pbd; gen_s1.pbd; inv_r1.pbd; inv_s1.pbd; inv_s3.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; pay_r2.pbd; pay_r4.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pur_t1.pbd; sal_g1.pbd; sal_s2.pbd; sal_s3.pbd; sal_t1.pbd; sal_t2.pbd; XXmtinv.pbd)

## SQL Literals (sample)

No SQL literals extracted.
## UI Text Candidates (sample)

- `Dist. Man Name`
- `Enter The Contract Name ...`
- `Enter The Contract Type Please ...`
- `Enter The Customer's Percent ...`
- `g Cus Max Year Value`
- `lding Cus Percent`
- `There is no sales price for this item`
- `This Contract Name is Entered befor ...`

## Business Rule / Message Candidates (sample)

No rule/message candidates extracted.
---

Generated from D:\mam\builds\unified\sal_g1.pbd using heuristic string extraction.
See D:\mam\migration\14-unified-build-specification.md for the merge method and scope register.
