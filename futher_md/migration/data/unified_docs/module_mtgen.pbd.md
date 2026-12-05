# Module: mtgen.pbd

**Source file:** D:\mam\builds\unified\mtgen.pbd
**Source folder:** builds\future_25_2026
**Last write:** 2026-09-12
**Size:** 0.48 MB (502272 bytes)
**SHA-256 prefix:** c2f05c05abdb
**Copies across build folders:** 6 (variants: 3)

> **Heuristic extraction.** This document was generated from printable strings
> found inside the compiled `.pbd` library. Object names may come from DataWindow
> definitions, comments, or string literals - not only from proven object definitions.
> P-code bodies (script logic) are **not** decodable with the tools available here.
> Treat every name below as a **candidate**, not a proven definition.

## Objects

### Window (11)

- `w_barcode` (occurrences: 3)
- `w_base_choice` (occurrences: 5)
- `w_genapp_frame` (occurrences: 4)
- `w_handle` (occurrences: 1)
- `w_he` (occurrences: 1)
- `w_header_detail` (occurrences: 1)
- `w_header_lines` (occurrences: 14)
- `w_header_lines_issue_transfere` (occurrences: 3)
- `w_header_lines_issue_transfere_arb` (occurrences: 4)
- `w_lines_detail` (occurrences: 1)
- `w_print_any` (occurrences: 3)

### Menu (14)

- `m_browse` (occurrences: 2)
- `m_code` (occurrences: 1)
- `m_edit` (occurrences: 1)
- `m_input_code_no` (occurrences: 1)
- `m_lu` (occurrences: 1)
- `m_master_itm_code21` (occurrences: 1)
- `m_mcv_frame` (occurrences: 2)
- `m_mcv_warehouse_master_detail_arb` (occurrences: 3)
- `m_name_l2` (occurrences: 1)
- `m_print` (occurrences: 1)
- `m_s7` (occurrences: 1)
- `m_save` (occurrences: 1)
- `m_store_company` (occurrences: 1)
- `m_test_fmg_maintenance` (occurrences: 1)

### DataWindow (29)

- `d_choice_company_other_store` (occurrences: 1)
- `d_choice_company_store` (occurrences: 1)
- `d_choice_company_store_transfere` (occurrences: 1)
- `d_choice_item_company_store` (occurrences: 1)
- `d_dcinput` (occurrences: 1)
- `d_expiry_arb` (occurrences: 6)
- `d_expiry_iss_trans_outo_arb` (occurrences: 1)
- `d_issue_header_transfere` (occurrences: 1)
- `d_issue_header_transfere_arb` (occurrences: 1)
- `d_issue_header_transfere_l` (occurrences: 1)
- `d_issue_header_transfere_l_arb` (occurrences: 1)
- `d_issue_header_transfere_p026_arb` (occurrences: 1)
- `d_issue_items_transfere` (occurrences: 1)
- `d_issue_items_transfere_arb` (occurrences: 2)
- `d_issue_items_transfere_d` (occurrences: 1)
- `d_issue_items_transfere_d_arb` (occurrences: 1)
- `d_issue_items_transfere_itmsspicial_arb` (occurrences: 2)
- `d_issue_items_transfere_master2025_arb` (occurrences: 1)
- `d_issue_items_transfere_p_arb` (occurrences: 1)
- `d_issue_items_transfere_p_cpy_arb` (occurrences: 1)
- `d_issue_items_transfere_printitms_arb` (occurrences: 1)
- `d_item_stok_balance_store_item_elmgd` (occurrences: 1)
- `d_item_stok_balance_store_ven_elmgd` (occurrences: 1)
- `d_multicode_item` (occurrences: 1)
- `d_multicode_item_arb` (occurrences: 1)
- `d_reorder_point_without_sal_price_arb` (occurrences: 1)
- `d_st_receive_detail_itemsxxxxxxxxxxx_arb` (occurrences: 1)
- `d_store_name` (occurrences: 1)
- `d_unit_select_arb` (occurrences: 7)

### DataStore (2)

- `ds_laser_label` (occurrences: 4)
- `ds_monarchcodepage` (occurrences: 1)

### UserObject (6)

- `uo_any_array` (occurrences: 2)
- `uo_dw_header_detail` (occurrences: 2)
- `uo_dw_header_master` (occurrences: 2)
- `uo_dw_headerdetail` (occurrences: 1)
- `uo_dw_lines_detail` (occurrences: 1)
- `uo_dw_lines_master` (occurrences: 2)

### NVO (10)

- `n_accautomaticgenerator` (occurrences: 2)
- `n_appmanager` (occurrences: 4)
- `n_barcode` (occurrences: 1)
- `n_barcode_new` (occurrences: 7)
- `n_ds` (occurrences: 12)
- `n_inventorymanager` (occurrences: 2)
- `n_security` (occurrences: 2)
- `n_trans` (occurrences: 4)
- `n_ty` (occurrences: 1)
- `n_type_code_level1` (occurrences: 1)

## User Events

- `ue_action` (occurrences: 2)
- `ue_choice` (occurrences: 3)
- `ue_delete_line` (occurrences: 2)
- `ue_downkey` (occurrences: 2)
- `ue_feedbacks` (occurrences: 2)
- `ue_keydown` (occurrences: 2)
- `ue_mode` (occurrences: 2)
- `ue_new` (occurrences: 2)
- `ue_new_line` (occurrences: 1)
- `ue_postsave` (occurrences: 2)
- `ue_preprint` (occurrences: 2)
- `ue_presave` (occurrences: 2)
- `ue_print` (occurrences: 2)
- `ue_retrieve` (occurrences: 2)
- `ue_serialize` (occurrences: 2)
- `ue_validate` (occurrences: 2)
- `ue_validate_lines_maint` (occurrences: 2)

## Screens (Windows)

| Window | Type | Flags | Libraries |
|---|---|---|---|
| w_barcode | Form |  | common.pbd; inv_r5.pbd; inv_r5RADY.pbd; inv_t3.pbd; inv_t5.pbd; mtacc.pbd; mtgen.pbd; mtinvb.pbd; XXmtinv.pbd |
| w_base_choice | Selection dialog |  | acc_r1.pbd; acc_r2.pbd; acc_r3.pbd; acc_s1.pbd; acc_s2.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; common.pbd; fas_r1.pbd; fas_s1.pbd; fas_t1.pbd; fmgances.pbd; gen_s1.pbd; inv_r1.pbd; inv_r10.pbd; inv_r1055.pbd; inv_r11.pbd; inv_r2.pbd; inv_r3.pbd; inv_r4.pbd; inv_r5.pbd; inv_r5RADY.pbd; inv_r6.pbd; inv_r7.pbd; inv_r8.pbd; inv_r9.pbd; inv_s1.pbd; inv_s2.pbd; inv_s3.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; mtinvc.pbd; mtpay.pbd; pay_g1.pbd; pay_r2.pbd; pay_r3.pbd; pay_r4.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pay_t4.pbd; pur_r1.pbd; pur_r2.pbd; pur_s1.pbd; pur_s2.pbd; pur_t1.pbd; sal_g1.pbd; sal_r1.pbd; sal_r2.pbd; sal_s1.pbd; sal_s2.pbd; sal_s3.pbd; sal_t1.pbd; sal_t2.pbd; XXmtinv.pbd |
| w_genapp_frame | Form |  | acc_t4.pbd; common.pbd; fas_g2.pbd; fmgances.pbd; future.pbd; gen_g1.pbd; gen_s1.pbd; inv_r5.pbd; inv_r5RADY.pbd; inv_r9.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; menus1.pbd; menus2.pbd; menus3.pbd; menus4.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; pur_r1.pbd; pur_t1.pbd; sal_r2.pbd; sal_t2.pbd; XXmenus3.pbd; XXmtinv.pbd |
| w_handle | Form |  | common.pbd; mtgen.pbd |
| w_header_detail | Transaction entry |  | acc_r2.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtgen.pbd; mtinv.pbd; XXmtacc.pbd |
| w_header_lines | Framework |  | acc_r2.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; fas_t1.pbd; fmgances.pbd; future.pbd; gen_s1.pbd; inv_r1.pbd; inv_s1.pbd; inv_s3.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; pay_r2.pbd; pay_r4.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pur_t1.pbd; sal_g1.pbd; sal_s2.pbd; sal_s3.pbd; sal_t1.pbd; sal_t2.pbd; XXmtacc.pbd; XXmtinv.pbd |
| w_header_lines_issue_transfere | Framework |  | inv_r9.pbd; inv_t4.pbd; inv_t4oooo.pbd; menus3.pbd; mtgen.pbd; mtinv.pbd; XXmenus3.pbd |
| w_header_lines_issue_transfere_arb | Framework | arabic | inv_t4.pbd; inv_t4oooo.pbd; mtgen.pbd; mtinv.pbd |
| w_lines_detail | Form |  | acc_r2.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtgen.pbd; XXmtacc.pbd |
| w_print_any | Print |  | acc_r1.pbd; acc_r2.pbd; acc_r3.pbd; acc_r4.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; gen_s1.pbd; inv_r1.pbd; inv_r10.pbd; inv_r1055.pbd; inv_r2.pbd; inv_r3.pbd; inv_r4.pbd; inv_r5.pbd; inv_r5RADY.pbd; inv_r6.pbd; inv_r7.pbd; inv_r8.pbd; inv_r9.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; mtinvc.pbd; pay_g1.pbd; pay_r1.pbd; pay_r2.pbd; pay_r3.pbd; pay_r4.pbd; pay_t1.pbd; pay_t4.pbd; pur_r1.pbd; pur_r2.pbd; pur_t1.pbd; sal_g1.pbd; sal_r1.pbd; sal_r2.pbd; sal_s2.pbd; sal_t1.pbd; sal_t2.pbd; XXmtacc.pbd; XXmtinv.pbd |

## Menus

- `m_browse` (libraries: acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; fmgances.pbd; future.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; XXmtacc.pbd; XXmtinv.pbd)
- `m_code` (libraries: acc_r1.pbd; acc_r2.pbd; acc_t4.pbd; fas_g1.pbd; fas_g2.pbd; fas_s1.pbd; fas_t1.pbd; inv_r1.pbd; inv_r2.pbd; inv_r6.pbd; inv_r8.pbd; inv_s1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t6.pbd; mtacc.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; mtpay.pbd; pay_r1.pbd; pay_r3.pbd; pay_r4.pbd; pay_s3.pbd; pay_t1.pbd; pay_t2.pbd; pay_t3.pbd; pay_t4.pbd; pur_s2.pbd; pur_t1.pbd; sal_r1.pbd; sal_s2.pbd; sal_s3.pbd; XXmtinv.pbd)
- `m_edit` (libraries: fas_s1.pbd; fmgances.pbd; future.pbd; inv_s1.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; menus1.pbd; menus2.pbd; menus3.pbd; menus4.pbd; mtacc 2.pbd; mtacc.pbd; mtgen.pbd; mtinv.pbd; sal_s1.pbd; XXmenus3.pbd)
- `m_input_code_no` (libraries: inv_t2.pbd; mtacc.pbd; mtgen.pbd; XXmtinv.pbd)
- `m_master_itm_code21` (libraries: mtgen.pbd)
- `m_mcv_frame` (libraries: acc_r2.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; fas_t1.pbd; fmgances.pbd; future.pbd; gen_s1.pbd; inv_r1.pbd; inv_s1.pbd; inv_s3.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; menus1.pbd; menus2.pbd; menus3.pbd; menus4.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; pay_r2.pbd; pay_r4.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pur_t1.pbd; sal_g1.pbd; sal_s2.pbd; sal_s3.pbd; sal_t1.pbd; sal_t2.pbd; XXmenus3.pbd; XXmtacc.pbd; XXmtinv.pbd)
- `m_mcv_warehouse_master_detail_arb (Arabic variant)` (libraries: future.pbd; inv_r9.pbd; inv_s1.pbd; inv_s2.pbd; inv_s3.pbd; inv_t1.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; menus3.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; XXmenus3.pbd; XXmtinv.pbd)
- `m_name_l2` (libraries: inv_r3.pbd; inv_r4.pbd; inv_r6.pbd; mtgen.pbd; pay_r3.pbd)
- `m_print` (libraries: fas_s1.pbd; fmgances.pbd; future.pbd; inv_r1.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; menus1.pbd; menus2.pbd; menus3.pbd; menus4.pbd; mtacc 2.pbd; mtacc.pbd; mtgen.pbd; mtinv.pbd; sal_s1.pbd; XXmenus3.pbd)
- `m_save` (libraries: fas_g3.pbd; fas_s1.pbd; fas_t1.pbd; fmgances.pbd; future.pbd; inv_r1.pbd; inv_s1.pbd; inv_s2.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t7.pbd; menus1.pbd; menus2.pbd; menus3.pbd; menus4.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtgen.pbd; mtinv.pbd; pur_s2.pbd; sal_s1.pbd; XXmenus3.pbd; XXmtinv.pbd)
- `m_store_company` (libraries: inv_r1055.pbd; inv_r6.pbd; inv_t58.pbd; inv_t6.pbd; mtgen.pbd; mtinv.pbd; sal_r2.pbd)
- `m_test_fmg_maintenance` (libraries: acc_r2.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; fas_t1.pbd; fmgances.pbd; future.pbd; gen_s1.pbd; inv_r1.pbd; inv_s1.pbd; inv_s3.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; pay_r2.pbd; pay_r4.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pur_t1.pbd; sal_g1.pbd; sal_s2.pbd; sal_s3.pbd; sal_t1.pbd; sal_t2.pbd; XXmtinv.pbd)

## SQL Literals (sample)

No SQL literals extracted.
## UI Text Candidates (sample)

- `c_avr_custom_price , itc_avr_other_price , itc_avr_general_price , itc_avr_cost , itc_avr_sales_price , arg_custom_flag , arg_other_flag , a`
- `can not be opened`
- `e item sales price`
- `ed to print the data`
- `Error retrieving the vendor code and name`
- `fere to the same store`
- `ore than available stock.`
- `trans_qty  *  unit_price`
- `With Item Code`

## Business Rule / Message Candidates (sample)

- `can not be opened`

---

Generated from D:\mam\builds\unified\mtgen.pbd using heuristic string extraction.
See D:\mam\migration\14-unified-build-specification.md for the merge method and scope register.
