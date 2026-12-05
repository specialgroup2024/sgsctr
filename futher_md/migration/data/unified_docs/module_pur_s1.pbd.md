# Module: pur_s1.pbd

**Source file:** D:\mam\builds\unified\pur_s1.pbd
**Source folder:** future Elshamy\future25
**Last write:** 2012-03-19
**Size:** 0.5 MB (523776 bytes)
**SHA-256 prefix:** fc6c080e6c6d
**Copies across build folders:** 5 (variants: 1)

> **Heuristic extraction.** This document was generated from printable strings
> found inside the compiled `.pbd` library. Object names may come from DataWindow
> definitions, comments, or string literals - not only from proven object definitions.
> P-code bodies (script logic) are **not** decodable with the tools available here.
> Treat every name below as a **candidate**, not a proven definition.

## Objects

### Window (17)

- `w_base_choice` (occurrences: 6)
- `w_maint_company_vendors_arb` (occurrences: 25)
- `w_maint_company_vendors_eng` (occurrences: 4)
- `w_maint_item_company_vendors_arb` (occurrences: 19)
- `w_maint_item_company_vendors_eng` (occurrences: 4)
- `w_maint_vendor_open_bal_arb` (occurrences: 18)
- `w_maint_vendor_open_bal_eng` (occurrences: 4)
- `w_master_detail_tab` (occurrences: 20)
- `w_mcv_sheet` (occurrences: 2)
- `w_mdt_vendor_arb` (occurrences: 26)
- `w_mdt_vendor_eng` (occurrences: 4)
- `w_mlevels_help` (occurrences: 3)
- `w_mlevels_select` (occurrences: 6)
- `w_ven_nature_help_arb` (occurrences: 3)
- `w_ven_nature_help_eng` (occurrences: 3)
- `w_vendor_without_gl_arb` (occurrences: 3)
- `w_vendor_without_gl_eng` (occurrences: 3)

### Menu (3)

- `m_maint_master_detail` (occurrences: 2)
- `m_mcv_purchasing_master_detail` (occurrences: 6)
- `m_mcv_purchasing_master_detail_arb` (occurrences: 6)

### DataWindow (37)

- `d_acc_open_bal_arb` (occurrences: 1)
- `d_com_chart_of_acc_select` (occurrences: 1)
- `d_company_customers` (occurrences: 1)
- `d_company_vendors` (occurrences: 1)
- `d_company_vendors_open_bal` (occurrences: 2)
- `d_composit_r1_text7` (occurrences: 2)
- `d_list_vendor` (occurrences: 4)
- `d_mdt_shifts_master_arb` (occurrences: 1)
- `d_mdt_vendor_detail` (occurrences: 1)
- `d_mdt_vendor_detail_arb` (occurrences: 3)
- `d_mdt_vendor_detail_eng` (occurrences: 2)
- `d_mdt_vendor_master` (occurrences: 1)
- `d_mdt_vendor_master_arb` (occurrences: 3)
- `d_mdt_vendor_master_eng` (occurrences: 1)
- `d_ml_account_chart_tree` (occurrences: 1)
- `d_ml_com_chart_tree_par` (occurrences: 1)
- `d_ml_countries_` (occurrences: 3)
- `d_ml_countries_par` (occurrences: 3)
- `d_ml_item_groub_par` (occurrences: 1)
- `d_ml_item_group` (occurrences: 1)
- `d_update_item_sales_price` (occurrences: 2)
- `d_ven_nature_help_arb` (occurrences: 1)
- `d_ven_nature_help_eng` (occurrences: 1)
- `d_ven_open_bal_arb` (occurrences: 3)
- `d_ven_open_bal_eng` (occurrences: 1)
- `d_ven_sub_of_gen_help_arb` (occurrences: 1)
- `d_ven_sub_of_gen_help_eng` (occurrences: 1)
- `d_vendor_choice` (occurrences: 1)
- `d_vendor_company_list` (occurrences: 1)
- `d_vendor_company_list_arb` (occurrences: 2)
- `d_vendor_company_list_eng` (occurrences: 1)
- `d_vendor_company_maint` (occurrences: 1)
- `d_vendor_company_maint_arb` (occurrences: 3)
- `d_vendor_company_maint_eng` (occurrences: 2)
- `d_vendor_help_list` (occurrences: 1)
- `d_vendors_not_in_company_arb` (occurrences: 1)
- `d_vendors_not_in_company_eng` (occurrences: 1)

### DataStore (1)

- `ds_company_vendors` (occurrences: 1)

### UserObject (10)

- `uo_any_array` (occurrences: 10)
- `uo_anything` (occurrences: 6)
- `uo_dw_detail` (occurrences: 8)
- `uo_dw_finder` (occurrences: 40)
- `uo_dw_master` (occurrences: 8)
- `uo_dw_sorter` (occurrences: 19)
- `uo_finder` (occurrences: 16)
- `uo_finder2` (occurrences: 14)
- `uo_sorter` (occurrences: 16)
- `uo_sorter2` (occurrences: 14)

### NVO (6)

- `n_appmanager` (occurrences: 6)
- `n_ds` (occurrences: 6)
- `n_nl` (occurrences: 1)
- `n_security` (occurrences: 2)
- `n_tr` (occurrences: 1)
- `n_trans` (occurrences: 8)

## User Events

- `ue_choice` (occurrences: 4)
- `ue_edit` (occurrences: 4)
- `ue_feedbacks` (occurrences: 4)
- `ue_mode` (occurrences: 4)
- `ue_new` (occurrences: 4)
- `ue_point_detail` (occurrences: 4)
- `ue_postsave` (occurrences: 2)
- `ue_pre_refresh` (occurrences: 4)
- `ue_presave` (occurrences: 4)
- `ue_query` (occurrences: 2)
- `ue_refresh_detail` (occurrences: 4)
- `ue_refresh_master` (occurrences: 2)
- `ue_retrieve` (occurrences: 2)
- `ue_serialize` (occurrences: 2)

## Screens (Windows)

| Window | Type | Flags | Libraries |
|---|---|---|---|
| w_base_choice | Selection dialog |  | acc_r1.pbd; acc_r2.pbd; acc_r3.pbd; acc_s1.pbd; acc_s2.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; common.pbd; fas_r1.pbd; fas_s1.pbd; fas_t1.pbd; fmgances.pbd; gen_s1.pbd; inv_r1.pbd; inv_r10.pbd; inv_r1055.pbd; inv_r11.pbd; inv_r2.pbd; inv_r3.pbd; inv_r4.pbd; inv_r5.pbd; inv_r5RADY.pbd; inv_r6.pbd; inv_r7.pbd; inv_r8.pbd; inv_r9.pbd; inv_s1.pbd; inv_s2.pbd; inv_s3.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; mtinvc.pbd; mtpay.pbd; pay_g1.pbd; pay_r2.pbd; pay_r3.pbd; pay_r4.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pay_t4.pbd; pur_r1.pbd; pur_r2.pbd; pur_s1.pbd; pur_s2.pbd; pur_t1.pbd; sal_g1.pbd; sal_r1.pbd; sal_r2.pbd; sal_s1.pbd; sal_s2.pbd; sal_s3.pbd; sal_t1.pbd; sal_t2.pbd; XXmtinv.pbd |
| w_maint_company_vendors_arb | Form | arabic | pur_s1.pbd |
| w_maint_company_vendors_eng | Form | english | pur_s1.pbd |
| w_maint_item_company_vendors_arb | Form | arabic | pur_s1.pbd |
| w_maint_item_company_vendors_eng | Form | english | pur_s1.pbd |
| w_maint_vendor_open_bal_arb | Form | arabic | pur_s1.pbd |
| w_maint_vendor_open_bal_eng | Form | english | pur_s1.pbd |
| w_master_detail_tab | Framework |  | acc_s1.pbd; acc_s2.pbd; fas_s1.pbd; fmgances.pbd; gen_s1.pbd; inv_r9.pbd; inv_s1.pbd; inv_s2.pbd; inv_s3.pbd; MMmtinv.pbd; mtinv.pbd; mtpay.pbd; pay_r2.pbd; pay_r3.pbd; pay_r4.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pay_t4.pbd; pur_s1.pbd; sal_s1.pbd; sal_s2.pbd; sal_s3.pbd; sal_t2.pbd; XXmtinv.pbd |
| w_mcv_sheet | Framework |  | acc_s1.pbd; acc_s2.pbd; common.pbd; fmgances.pbd; gen_g1.pbd; gen_s1.pbd; inv_r9.pbd; inv_s1.pbd; inv_s2.pbd; inv_s3.pbd; MMmtinv.pbd; mtinv.pbd; mtpay.pbd; pay_r2.pbd; pay_r3.pbd; pay_r4.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pay_t4.pbd; pur_s1.pbd; sal_r1.pbd; sal_s1.pbd; sal_s2.pbd; sal_t2.pbd; XXmtinv.pbd |
| w_mdt_vendor_arb | Form | arabic | menus2.pbd; pur_s1.pbd |
| w_mdt_vendor_eng | Form | english | menus2.pbd; pur_s1.pbd |
| w_mlevels_help | Form |  | acc_r1.pbd; acc_r2.pbd; acc_r3.pbd; acc_s1.pbd; acc_s2.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; fas_r1.pbd; fas_s1.pbd; fas_t1.pbd; fmgances.pbd; inv_s1.pbd; inv_s3.pbd; inv_t1.pbd; inv_t3.pbd; inv_t5.pbd; mtacc.pbd; mtinvb.pbd; pay_s1.pbd; pay_t1.pbd; pur_s1.pbd; sal_s2.pbd; sal_s3.pbd; XXmtinv.pbd |
| w_mlevels_select | Form |  | acc_r2.pbd; acc_r3.pbd; acc_s1.pbd; acc_s2.pbd; fmgances.pbd; gen_s1.pbd; inv_r1.pbd; inv_r10.pbd; inv_r1055.pbd; inv_r2.pbd; inv_r3.pbd; inv_r5.pbd; inv_r5RADY.pbd; inv_r7.pbd; inv_r8.pbd; inv_r9.pbd; inv_s1.pbd; inv_s2.pbd; inv_s3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtinv.pbd; mtinvb.pbd; mtinvc.pbd; mtpay.pbd; pay_g1.pbd; pay_r1.pbd; pay_r2.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pay_t4.pbd; pur_r1.pbd; pur_r2.pbd; pur_s1.pbd; pur_s2.pbd; sal_g1.pbd; sal_r1.pbd; sal_r2.pbd; sal_s1.pbd; sal_s2.pbd; sal_s3.pbd; XXmtinv.pbd |
| w_ven_nature_help_arb | Form | arabic | pur_s1.pbd; pur_s2.pbd |
| w_ven_nature_help_eng | Form | english | pur_s1.pbd; pur_s2.pbd |
| w_vendor_without_gl_arb | Form | arabic | pur_s1.pbd; pur_s2.pbd |
| w_vendor_without_gl_eng | Form | english | pur_s1.pbd; pur_s2.pbd |

## Menus

- `m_maint_master_detail` (libraries: acc_s1.pbd; acc_s2.pbd; fas_s1.pbd; fmgances.pbd; gen_s1.pbd; inv_r9.pbd; inv_s1.pbd; inv_s2.pbd; inv_s3.pbd; menus1.pbd; MMmtinv.pbd; mtinv.pbd; mtpay.pbd; pay_r2.pbd; pay_r3.pbd; pay_r4.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pay_t4.pbd; pur_s1.pbd; sal_s1.pbd; sal_s2.pbd; sal_s3.pbd; sal_t2.pbd; XXmtinv.pbd)
- `m_mcv_purchasing_master_detail` (libraries: future.pbd; menus2.pbd; pur_s1.pbd; pur_t1.pbd)
- `m_mcv_purchasing_master_detail_arb (Arabic variant)` (libraries: future.pbd; menus2.pbd; pur_s1.pbd; pur_t1.pbd)

## SQL Literals (sample)

- Kind: `update` | Offset: `355085` | `update Vendors cards vob_debit_amount vob_credit_amount vob_base_debit_amount vob_base_credit_amount 4 & cb_2 . enabled â€¦`

## UI Text Candidates (sample)

- `Advances from balance`
- `aling with this Customer has been canceled`
- `Can not modify , it has been posted from Accounting open balance`
- `Can not modify, it has been posted before`
- `Cash paid to vendor`
- `Cash received from vendor`
- `Chart of Accounts Tree`
- `Enter the facilities peried Please...`
- `Enter the facilities value Please...`
- `Enter the holding vendor please...`
- `Enter the vendor code Please...`
- `er in charge 1`
- `G.L. account number`
- `It will be deleted from the old vendor.... Are you sure`
- `Maintenance Company Vendors`
- `Manager in charge 1`
- `Manager in charge 2`
- `Manager in charge 3`
- `n not save`
- `Notes paid to vendor`
- _â€¦and 20 more_

## Business Rule / Message Candidates (sample)

- `aling with this Customer has been canceled`
- `Can not modify , it has been posted from Accounting open balance`
- `Can not modify, it has been posted before`
- `Now posting to vendors cards and you can not modify after that`
- `This Customer has been choosen before for vendor`
- `You must open the Accounting open balance first`

---

Generated from D:\mam\builds\unified\pur_s1.pbd using heuristic string extraction.
See D:\mam\migration\14-unified-build-specification.md for the merge method and scope register.
