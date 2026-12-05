# Module: pur_s2.pbd

**Source file:** D:\mam\builds\unified\pur_s2.pbd
**Source folder:** future Elshamy\future25
**Last write:** 2012-03-19
**Size:** 0.49 MB (516608 bytes)
**SHA-256 prefix:** 7d7eac5c151f
**Copies across build folders:** 5 (variants: 1)

> **Heuristic extraction.** This document was generated from printable strings
> found inside the compiled `.pbd` library. Object names may come from DataWindow
> definitions, comments, or string literals - not only from proven object definitions.
> P-code bodies (script logic) are **not** decodable with the tools available here.
> Treat every name below as a **candidate**, not a proven definition.

## Objects

### Window (16)

- `w_b2bprint` (occurrences: 3)
- `w_base_choice` (occurrences: 5)
- `w_mlevels_select` (occurrences: 3)
- `w_select_company_vendors_arb` (occurrences: 21)
- `w_select_company_vendors_eng` (occurrences: 4)
- `w_select_dw` (occurrences: 35)
- `w_select_items_company_vendors_arb` (occurrences: 54)
- `w_select_items_company_vendors_eng` (occurrences: 4)
- `w_ta` (occurrences: 1)
- `w_update_item_sales_price_arb` (occurrences: 43)
- `w_update_item_sales_price_eng` (occurrences: 3)
- `w_ven_help_arb` (occurrences: 4)
- `w_ven_nature_help_arb` (occurrences: 4)
- `w_ven_nature_help_eng` (occurrences: 4)
- `w_vendor_without_gl_arb` (occurrences: 10)
- `w_vendor_without_gl_eng` (occurrences: 4)

### Menu (3)

- `m_code` (occurrences: 1)
- `m_sales_price_arb` (occurrences: 1)
- `m_save` (occurrences: 1)

### DataWindow (32)

- `d_company_vendor_items_arb` (occurrences: 3)
- `d_company_vendor_items_eng` (occurrences: 2)
- `d_company_vendors` (occurrences: 1)
- `d_company_vendors_arb` (occurrences: 5)
- `d_company_vendors_eng` (occurrences: 3)
- `d_company_vendors_open_bal` (occurrences: 1)
- `d_composit_r1_text7` (occurrences: 2)
- `d_da` (occurrences: 1)
- `d_item_store_company_groub1` (occurrences: 1)
- `d_item_units_list` (occurrences: 1)
- `d_item_units_select_arb` (occurrences: 5)
- `d_items_company_not_in_vendor_arb` (occurrences: 3)
- `d_items_company_not_in_vendor_eng` (occurrences: 2)
- `d_list_vendor` (occurrences: 1)
- `d_list_vendor_arb` (occurrences: 1)
- `d_list_vendor_eng` (occurrences: 1)
- `d_ml_item_groub_par` (occurrences: 1)
- `d_ml_item_group` (occurrences: 1)
- `d_odd_b2b_itc_items_arb` (occurrences: 2)
- `d_odd_b2b_itc_items_eng` (occurrences: 2)
- `d_odd_updated_b2b_items_arb` (occurrences: 2)
- `d_odd_updated_b2b_items_eng` (occurrences: 2)
- `d_update_item_sales_price` (occurrences: 3)
- `d_update_item_sales_price_arb` (occurrences: 1)
- `d_update_item_sales_price_eng` (occurrences: 2)
- `d_ven_nature_help_arb` (occurrences: 2)
- `d_ven_open_bal_arb` (occurrences: 1)
- `d_ven_open_bal_eng` (occurrences: 1)
- `d_vendor_without_gl_arb` (occurrences: 3)
- `d_vendor_without_gl_eng` (occurrences: 2)
- `d_vendors_not_in_company_arb` (occurrences: 2)
- `d_vendors_not_in_company_eng` (occurrences: 1)

### DataStore (2)

- `ds_company_vendors` (occurrences: 1)
- `ds_updated_b2b_items` (occurrences: 1)

### UserObject (12)

- `uo_any_array` (occurrences: 2)
- `uo_anything` (occurrences: 2)
- `uo_dw_finder` (occurrences: 20)
- `uo_dw_sorter` (occurrences: 10)
- `uo_finder` (occurrences: 8)
- `uo_finder_1` (occurrences: 8)
- `uo_finder2` (occurrences: 8)
- `uo_finder2_1` (occurrences: 8)
- `uo_sorter` (occurrences: 8)
- `uo_sorter_1` (occurrences: 8)
- `uo_sorter2` (occurrences: 8)
- `uo_sorter2_1` (occurrences: 8)

### NVO (6)

- `n_appmanager` (occurrences: 4)
- `n_ds` (occurrences: 6)
- `n_nature_help_eng` (occurrences: 1)
- `n_security` (occurrences: 4)
- `n_select` (occurrences: 1)
- `n_trans` (occurrences: 14)

## User Events

- `ue_pre_save` (occurrences: 2)
- `ue_refresh` (occurrences: 2)
- `ue_retrieve_source` (occurrences: 4)
- `ue_retrieve_target` (occurrences: 4)

## Screens (Windows)

| Window | Type | Flags | Libraries |
|---|---|---|---|
| w_b2bprint | Form |  | pur_s2.pbd; pur_t1.pbd |
| w_base_choice | Selection dialog |  | acc_r1.pbd; acc_r2.pbd; acc_r3.pbd; acc_s1.pbd; acc_s2.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; common.pbd; fas_r1.pbd; fas_s1.pbd; fas_t1.pbd; fmgances.pbd; gen_s1.pbd; inv_r1.pbd; inv_r10.pbd; inv_r1055.pbd; inv_r11.pbd; inv_r2.pbd; inv_r3.pbd; inv_r4.pbd; inv_r5.pbd; inv_r5RADY.pbd; inv_r6.pbd; inv_r7.pbd; inv_r8.pbd; inv_r9.pbd; inv_s1.pbd; inv_s2.pbd; inv_s3.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; mtinvc.pbd; mtpay.pbd; pay_g1.pbd; pay_r2.pbd; pay_r3.pbd; pay_r4.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pay_t4.pbd; pur_r1.pbd; pur_r2.pbd; pur_s1.pbd; pur_s2.pbd; pur_t1.pbd; sal_g1.pbd; sal_r1.pbd; sal_r2.pbd; sal_s1.pbd; sal_s2.pbd; sal_s3.pbd; sal_t1.pbd; sal_t2.pbd; XXmtinv.pbd |
| w_mlevels_select | Form |  | acc_r2.pbd; acc_r3.pbd; acc_s1.pbd; acc_s2.pbd; fmgances.pbd; gen_s1.pbd; inv_r1.pbd; inv_r10.pbd; inv_r1055.pbd; inv_r2.pbd; inv_r3.pbd; inv_r5.pbd; inv_r5RADY.pbd; inv_r7.pbd; inv_r8.pbd; inv_r9.pbd; inv_s1.pbd; inv_s2.pbd; inv_s3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtinv.pbd; mtinvb.pbd; mtinvc.pbd; mtpay.pbd; pay_g1.pbd; pay_r1.pbd; pay_r2.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pay_t4.pbd; pur_r1.pbd; pur_r2.pbd; pur_s1.pbd; pur_s2.pbd; sal_g1.pbd; sal_r1.pbd; sal_r2.pbd; sal_s1.pbd; sal_s2.pbd; sal_s3.pbd; XXmtinv.pbd |
| w_select_company_vendors_arb | Selection dialog | arabic | pur_s2.pbd |
| w_select_company_vendors_eng | Selection dialog | english | pur_s2.pbd |
| w_select_dw | Selection dialog |  | acc_s2.pbd; fmgances.pbd; gen_s1.pbd; inv_s2.pbd; inv_s3.pbd; pur_s2.pbd; sal_s2.pbd; sal_s3.pbd |
| w_select_items_company_vendors_arb | Selection dialog | arabic | pur_s2.pbd |
| w_select_items_company_vendors_eng | Selection dialog | english | pur_s2.pbd |
| w_update_item_sales_price_arb | Form | arabic | pur_s2.pbd |
| w_update_item_sales_price_eng | Form | english | pur_s2.pbd |
| w_ven_help_arb | Form | arabic | pur_s2.pbd |
| w_ven_nature_help_arb | Form | arabic | pur_s1.pbd; pur_s2.pbd |
| w_ven_nature_help_eng | Form | english | pur_s1.pbd; pur_s2.pbd |
| w_vendor_without_gl_arb | Form | arabic | pur_s1.pbd; pur_s2.pbd |
| w_vendor_without_gl_eng | Form | english | pur_s1.pbd; pur_s2.pbd |

## Menus

- `m_code` (libraries: acc_r1.pbd; acc_r2.pbd; acc_t4.pbd; fas_g1.pbd; fas_g2.pbd; fas_s1.pbd; fas_t1.pbd; inv_r1.pbd; inv_r2.pbd; inv_r6.pbd; inv_r8.pbd; inv_s1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t6.pbd; mtacc.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; mtpay.pbd; pay_r1.pbd; pay_r3.pbd; pay_r4.pbd; pay_s3.pbd; pay_t1.pbd; pay_t2.pbd; pay_t3.pbd; pay_t4.pbd; pur_s2.pbd; pur_t1.pbd; sal_r1.pbd; sal_s2.pbd; sal_s3.pbd; XXmtinv.pbd)
- `m_sales_price_arb (Arabic variant)` (libraries: pur_s2.pbd)
- `m_save` (libraries: fas_g3.pbd; fas_s1.pbd; fas_t1.pbd; fmgances.pbd; future.pbd; inv_r1.pbd; inv_s1.pbd; inv_s2.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t7.pbd; menus1.pbd; menus2.pbd; menus3.pbd; menus4.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtgen.pbd; mtinv.pbd; pur_s2.pbd; sal_s1.pbd; XXmenus3.pbd; XXmtinv.pbd)

## SQL Literals (sample)

- Kind: `update` | Offset: `390936` | `Update Items Vendor Price < ) x y h h h h h h B2B Prices Cancel Dis. Data Accepted B2B Prices but will CANCEL Item Compaâ€¦`
- Kind: `update` | Offset: `43644` | `Update Uid Sec Update Uid ` z h r s u w sec_update_date_t $ t E 17678 $ v a 609 %`
- Kind: `update` | Offset: `43663` | `Update Uid ` z h r s u w sec_update_date_t $ t E 17678 $ v a 609 % x y`
- Kind: `update` | Offset: `43914` | `Update Date Sec Update Date ` q { | ~ DAT* sec_insert_uid_t $ } sG 18291 $ w`
- Kind: `update` | Offset: `43934` | `Update Date ` q { | ~ DAT* sec_insert_uid_t $ } sG 18291 $ w 375 %`
- Kind: `update` | Offset: `61313` | `Update Flag Update Flag " 0 ` DAT* small_unit_t $ K 5024 $`
- Kind: `update` | Offset: `61329` | `Update Flag " 0 ` DAT* small_unit_t $ K 5024 $ S {`
- Kind: `update` | Offset: `74891` | `Update Flag Update Flag ` small_unit_t $ d 5138 $ S { 379 %`
- Kind: `update` | Offset: `74907` | `Update Flag ` small_unit_t $ d 5138 $ S { 379 %`
- Kind: `update` | Offset: `86804` | `Update Flag Update Flag " 9 0 ` N / ; < A C E G I L code_t < = ? DAT*`
- Kind: `update` | Offset: `86820` | `Update Flag " 9 0 ` N / ; < A C E G I L code_t < = ? DAT* V $ >`

## UI Text Candidates (sample)

- `B2B Purchase Unit Not Defined`
- `Cancel Dis. Data`
- `Company / vendors`
- `Company / Vendors / Items`
- `item_master_itm_code A,item_master_itm_name_l1 A`
- `item_master_itm_name_l1 A,item_master_itm_code A`
- `Items Vendor Price Adjustment`
- `keep your files in`
- `New B2B prices`
- `Not Accepted B2B prices`
- `purchasing tax can't be changing for unpriced items`
- `Sales Tax 2 %`
- `Sales Tax2 %`
- `Some B2B prices are not accepted`
- `Some B2B prices will cancel prices discount on company level`
- `There is no new B2B prices for this vendor`
- `There Is No Transfer Factor To The Small Unit...`
- `unable to print to file`
- `Ven Bank Account`
- `Ven Dealing Type`
- _â€¦and 7 more_

## Business Rule / Message Candidates (sample)

- `You must choose a vendor first`

---

Generated from D:\mam\builds\unified\pur_s2.pbd using heuristic string extraction.
See D:\mam\migration\14-unified-build-specification.md for the merge method and scope register.
