# Module: inv_g1.pbd

**Source file:** D:\mam\builds\unified\inv_g1.pbd
**Source folder:** future_25
**Last write:** 2018-08-18
**Size:** 0.63 MB (660480 bytes)
**SHA-256 prefix:** f925cb276690
**Copies across build folders:** 5 (variants: 2)

> **Heuristic extraction.** This document was generated from printable strings
> found inside the compiled `.pbd` library. Object names may come from DataWindow
> definitions, comments, or string literals - not only from proven object definitions.
> P-code bodies (script logic) are **not** decodable with the tools available here.
> Treat every name below as a **candidate**, not a proven definition.

## Objects

### Window (1)

- `w_choice_it_un_convr` (occurrences: 4)

### Menu (2)

- `m_expiry_date_flag` (occurrences: 1)
- `m_master` (occurrences: 3)

### DataWindow (41)

- `d_choice_adding_transfere_arb` (occurrences: 1)
- `d_choice_adding_transfere_eng` (occurrences: 1)
- `d_choice_company_other_store_arb` (occurrences: 1)
- `d_choice_company_other_store_eng` (occurrences: 1)
- `d_choice_company_ret_store_arb` (occurrences: 1)
- `d_choice_company_ret_store_eng` (occurrences: 1)
- `d_choice_company_store_arb` (occurrences: 1)
- `d_choice_company_store_eng` (occurrences: 1)
- `d_choice_company_store_transfere_arb` (occurrences: 1)
- `d_choice_company_store_transfere_eng` (occurrences: 1)
- `d_choice_expenses_arb` (occurrences: 1)
- `d_choice_issue_trans_arb` (occurrences: 1)
- `d_choice_issue_trans_eng` (occurrences: 1)
- `d_choice_item_company_store_arb` (occurrences: 3)
- `d_choice_item_company_store_arb_row` (occurrences: 2)
- `d_choice_item_company_store_eng` (occurrences: 1)
- `d_choice_item_company_store_ven_arb` (occurrences: 1)
- `d_choice_item_company_store_ven_eng` (occurrences: 1)
- `d_choice_item_company_store1_arb` (occurrences: 1)
- `d_choice_item_company_store1_eng` (occurrences: 1)
- `d_choice_item_company_store2_arb` (occurrences: 1)
- `d_choice_item_company_store2_eng` (occurrences: 1)
- `d_choice_item_company_store3_arb` (occurrences: 1)
- `d_choice_item_company_store3_eng` (occurrences: 1)
- `d_choice_item_company_store3_ven_arb` (occurrences: 1)
- `d_choice_item_company_store3_ven_eng` (occurrences: 1)
- `d_choice_item_company2_arb` (occurrences: 1)
- `d_choice_receive_trans_arb` (occurrences: 1)
- `d_choice_receive_trans_eng` (occurrences: 1)
- `d_choice_sales_man_arb` (occurrences: 1)
- `d_choice_sales_man_eng` (occurrences: 1)
- `d_issue_print_items_bouns_arb` (occurrences: 1)
- `d_item_units_list` (occurrences: 2)
- `d_ml_item_groub` (occurrences: 1)
- `d_ml_item_groub_par` (occurrences: 1)
- `d_ml_item_group_par` (occurrences: 1)
- `d_multicode_item_arb` (occurrences: 1)
- `d_multicode_item_eng` (occurrences: 1)
- `d_st_receive_detail_items_op_arb` (occurrences: 1)
- `d_stores_choice` (occurrences: 1)
- `d_stores_choice_t` (occurrences: 1)

### DataStore (7)

- `ds_comp_item_vendors` (occurrences: 1)
- `ds_company_customer` (occurrences: 3)
- `ds_company_vendor` (occurrences: 3)
- `ds_item_company` (occurrences: 3)
- `ds_item_company_group` (occurrences: 3)
- `ds_item_store_comp` (occurrences: 5)
- `ds_item_store_comp_exp` (occurrences: 4)

### UserObject (2)

- `uo_any_array` (occurrences: 2)
- `uo_anything` (occurrences: 3)

### NVO (8)

- `n_appmanager` (occurrences: 4)
- `n_ds` (occurrences: 25)
- `n_header` (occurrences: 1)
- `n_inventorymanager` (occurrences: 4)
- `n_inventorymanagerxx` (occurrences: 4)
- `n_items` (occurrences: 2)
- `n_number` (occurrences: 1)
- `n_trans` (occurrences: 25)

## User Events

No user events extracted.
## Screens (Windows)

| Window | Type | Flags | Libraries |
|---|---|---|---|
| w_choice_it_un_convr | Form |  | inv_g1.pbd |

## Menus

- `m_expiry_date_flag` (libraries: inv_g1.pbd)
- `m_master` (libraries: acc_r5.pbd; fas_g2.pbd; inv_g1.pbd; inv_r1.pbd; inv_r10.pbd; inv_r1055.pbd; inv_r3.pbd; inv_r4.pbd; inv_r5.pbd; inv_r5RADY.pbd; inv_r6.pbd; inv_r7.pbd; inv_r9.pbd; inv_s1.pbd; inv_s2.pbd; inv_s3.pbd; inv_t6.pbd; mtinv.pbd; pay_s1.pbd; pur_r2.pbd; sal_r2.pbd; sal_s3.pbd; tr_data.pbd)

## SQL Literals (sample)

- Kind: `update` | Offset: `526989` | `update the item company store balance dd/mm/yyyy 01/01/1900 exp_date of_updateitemexpiry $ P | 8 X ` h x B D M ` , 8 0 8â€¦`
- Kind: `update` | Offset: `531005` | `update the expiry date 0 D t 4 < P X l t ( 0 8 @ H P X ``
- Kind: `update` | Offset: `533069` | `update the company vendor $ P d | % j $ 8 , 0 , ) P 8 6 ) d 8 1 1 } 8`
- Kind: `update` | Offset: `534878` | `update the company Customer $ P d ! j $ 8 , 0 , ) P 8 , DAT* , 8 X 0 ) | 8 6 6 )`
- Kind: `update` | Offset: `536820` | `update the item company store balance $ P | P X h j $ 8 , 0 , ) T 8 6 ) h 8 1`
- Kind: `update` | Offset: `632647` | `update the item company store balance dd/mm/yyyy 01/01/1900 of_updateitemexpiry 0 D p P p x DAT* % j $ 8 , 0`
- Kind: `update` | Offset: `634545` | `update the company vendor $ P d | ' j $ 8 , 0 , ) P 8 6 ) d 8 1 1 } 8`
- Kind: `update` | Offset: `636479` | `update the company Customer $ P d ! j $ 8 , 0 , ) P 8 , 8 X 0 ) | 8 6 6 ) 8`
- Kind: `update` | Offset: `638411` | `update the item company store balance $ DAT* P | P X h j $ 8 , 0 , ) T 8 6 ) h 8`
- Kind: `update` | Offset: `647496` | `update the Item company of_getuserid Error 6 E @ e E @ e e itc_avr_custom_price E @ e DAT* itc_avr_sales_price E @ e`
- Kind: `update` | Offset: `652086` | `update the expiry date $ T 4 < P X l t | DAT* $ , 4`
- Kind: `update` | Offset: `656224` | `update the expiry date 0 D t 4 < P X l t DAT* ( 0 8 @ H P`

## UI Text Candidates (sample)

- `** item_company balance after transaction`
- `able in item store company stock`
- `an error in itme`
- `arent Code L2`
- `ate the Item company`
- `Can not retrieve the company store item`
- `From Disc Range`
- `GROUP BY balance_issue.com_code`
- `GROUP BY balance_issue.com_code ,`
- `GROUP BY balance_ret_issue.com_code`
- `GROUP BY balance_ret_issue.com_code ,`
- `Ibh Bouns Code`
- `Itc Avr Cost`
- `Item Bouns Detail`
- `Item Bouns Header`
- `Item Company Itm Serial`
- `Item Name 2`
- `Item Unit Conversion`
- `item_value + sales_tax + tax_value + other_value + items_expense_dis - discount_on_item`
- `Itg Code L1`
- _â€¦and 34 more_

## Business Rule / Message Candidates (sample)

- `Can not retrieve the company store item`
- `The System can not retrieve the company customer record`
- `The System can not retrieve the company vendor record`
- `The System can not retrieve the item company record`
- `The system can not retrieve the item expiry date`
- `ystem can not retrieve the company customer record`

---

Generated from D:\mam\builds\unified\inv_g1.pbd using heuristic string extraction.
See D:\mam\migration\14-unified-build-specification.md for the merge method and scope register.
