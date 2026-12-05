# Module: acc_t1.pbd

**Source file:** D:\mam\builds\unified\acc_t1.pbd
**Source folder:** future Elshamy\future25
**Last write:** 2012-03-19
**Size:** 0.6 MB (634368 bytes)
**SHA-256 prefix:** 2a4ecc860510
**Copies across build folders:** 5 (variants: 1)

> **Heuristic extraction.** This document was generated from printable strings
> found inside the compiled `.pbd` library. Object names may come from DataWindow
> definitions, comments, or string literals - not only from proven object definitions.
> P-code bodies (script logic) are **not** decodable with the tools available here.
> Treat every name below as a **candidate**, not a proven definition.

## Objects

### Window (7)

- `w_anc_trans_gl` (occurrences: 4)
- `w_base_choice` (occurrences: 4)
- `w_gl_voucher_detail_distribute_arb` (occurrences: 3)
- `w_gl_voucher_detail_distribute_eng` (occurrences: 3)
- `w_header_lines` (occurrences: 14)
- `w_mlevels_help` (occurrences: 3)
- `w_print_any` (occurrences: 3)

### Menu (4)

- `m_browse` (occurrences: 1)
- `m_mcv_frame` (occurrences: 2)
- `m_mcv_general_ledger_master_detail_arb` (occurrences: 2)
- `m_test_fmg_maintenance` (occurrences: 1)

### DataWindow (29)

- `d_banks_list` (occurrences: 1)
- `d_cash_out_lines_master` (occurrences: 1)
- `d_cash_rec_lines_master` (occurrences: 1)
- `d_choice_comp_customer` (occurrences: 1)
- `d_choice_sales_man` (occurrences: 1)
- `d_choice_vendor_company` (occurrences: 1)
- `d_comp_chart_help` (occurrences: 1)
- `d_comp_chart_help_arb` (occurrences: 1)
- `d_comp_chart_help_eng` (occurrences: 1)
- `d_comp_cost_centers_select` (occurrences: 1)
- `d_currencies_list` (occurrences: 1)
- `d_doc_serial` (occurrences: 1)
- `d_document_header_help` (occurrences: 1)
- `d_document_header_help_arb` (occurrences: 1)
- `d_document_header_help_eng` (occurrences: 1)
- `d_issue_received_help_arb` (occurrences: 1)
- `d_issue_received_help_eng` (occurrences: 1)
- `d_ml_account_chart_tree` (occurrences: 1)
- `d_ml_chart_tree_par` (occurrences: 1)
- `d_ml_cost_centers` (occurrences: 1)
- `d_ml_cost_centers_par` (occurrences: 1)
- `d_paper_header_help` (occurrences: 1)
- `d_paper_help` (occurrences: 1)
- `d_paper_out_can_lines_master` (occurrences: 2)
- `d_paper_out_lines_master` (occurrences: 1)
- `d_paper_rec_can_lines_master` (occurrences: 2)
- `d_paper_rec_lines_master` (occurrences: 1)
- `d_serial` (occurrences: 1)
- `d_trans_acc_detail` (occurrences: 1)

### DataStore (18)

- `ds_acc_dist_cus_ven_card` (occurrences: 1)
- `ds_acc_trans_line_detail` (occurrences: 2)
- `ds_bank_account_transaction` (occurrences: 2)
- `ds_bank_detail_summary` (occurrences: 2)
- `ds_cash_lines` (occurrences: 2)
- `ds_close_year_detail` (occurrences: 1)
- `ds_companycostcenter` (occurrences: 2)
- `ds_cost_center_detail` (occurrences: 2)
- `ds_cost_center_summery` (occurrences: 2)
- `ds_distribute` (occurrences: 14)
- `ds_distribute_paper` (occurrences: 11)
- `ds_gl_distribution` (occurrences: 2)
- `ds_gl_distribution_eng` (occurrences: 1)
- `ds_gl_distribution_paper_arb` (occurrences: 2)
- `ds_gl_distribution_paper_eng` (occurrences: 1)
- `ds_jv_summery` (occurrences: 2)
- `ds_paper` (occurrences: 2)
- `ds_paper_lines` (occurrences: 1)

### UserObject (6)

- `uo_any_array` (occurrences: 2)
- `uo_anything` (occurrences: 2)
- `uo_dw_header_detail` (occurrences: 2)
- `uo_dw_header_master` (occurrences: 2)
- `uo_dw_lines_detail` (occurrences: 2)
- `uo_dw_lines_master` (occurrences: 2)

### NVO (7)

- `n_accautomaticgenerator` (occurrences: 3)
- `n_appmanager` (occurrences: 2)
- `n_ds` (occurrences: 10)
- `n_inventorymanager` (occurrences: 3)
- `n_security` (occurrences: 2)
- `n_total_line_value` (occurrences: 1)
- `n_trans` (occurrences: 4)

## User Events

- `ue_choice` (occurrences: 3)
- `ue_delete` (occurrences: 2)
- `ue_delete_line` (occurrences: 2)
- `ue_feedbacks` (occurrences: 2)
- `ue_new` (occurrences: 2)
- `ue_new_line` (occurrences: 2)
- `ue_preitemchanged` (occurrences: 3)
- `ue_preopen` (occurrences: 2)
- `ue_preprint` (occurrences: 2)
- `ue_presave` (occurrences: 2)
- `ue_print` (occurrences: 2)
- `ue_refresh_header_detail` (occurrences: 2)
- `ue_refresh_lines_master` (occurrences: 2)
- `ue_retrieve` (occurrences: 2)
- `ue_serialize` (occurrences: 2)
- `ue_validate` (occurrences: 2)

## Screens (Windows)

| Window | Type | Flags | Libraries |
|---|---|---|---|
| w_anc_trans_gl | Transaction entry |  | acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; XXmtacc.pbd |
| w_base_choice | Selection dialog |  | acc_r1.pbd; acc_r2.pbd; acc_r3.pbd; acc_s1.pbd; acc_s2.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; common.pbd; fas_r1.pbd; fas_s1.pbd; fas_t1.pbd; fmgances.pbd; gen_s1.pbd; inv_r1.pbd; inv_r10.pbd; inv_r1055.pbd; inv_r11.pbd; inv_r2.pbd; inv_r3.pbd; inv_r4.pbd; inv_r5.pbd; inv_r5RADY.pbd; inv_r6.pbd; inv_r7.pbd; inv_r8.pbd; inv_r9.pbd; inv_s1.pbd; inv_s2.pbd; inv_s3.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; mtinvc.pbd; mtpay.pbd; pay_g1.pbd; pay_r2.pbd; pay_r3.pbd; pay_r4.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pay_t4.pbd; pur_r1.pbd; pur_r2.pbd; pur_s1.pbd; pur_s2.pbd; pur_t1.pbd; sal_g1.pbd; sal_r1.pbd; sal_r2.pbd; sal_s1.pbd; sal_s2.pbd; sal_s3.pbd; sal_t1.pbd; sal_t2.pbd; XXmtinv.pbd |
| w_gl_voucher_detail_distribute_arb | Form | arabic | acc_t1.pbd; acc_t4.pbd |
| w_gl_voucher_detail_distribute_eng | Form | english | acc_t1.pbd; acc_t4.pbd |
| w_header_lines | Framework |  | acc_r2.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; fas_t1.pbd; fmgances.pbd; future.pbd; gen_s1.pbd; inv_r1.pbd; inv_s1.pbd; inv_s3.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; pay_r2.pbd; pay_r4.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pur_t1.pbd; sal_g1.pbd; sal_s2.pbd; sal_s3.pbd; sal_t1.pbd; sal_t2.pbd; XXmtacc.pbd; XXmtinv.pbd |
| w_mlevels_help | Form |  | acc_r1.pbd; acc_r2.pbd; acc_r3.pbd; acc_s1.pbd; acc_s2.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; fas_r1.pbd; fas_s1.pbd; fas_t1.pbd; fmgances.pbd; inv_s1.pbd; inv_s3.pbd; inv_t1.pbd; inv_t3.pbd; inv_t5.pbd; mtacc.pbd; mtinvb.pbd; pay_s1.pbd; pay_t1.pbd; pur_s1.pbd; sal_s2.pbd; sal_s3.pbd; XXmtinv.pbd |
| w_print_any | Print |  | acc_r1.pbd; acc_r2.pbd; acc_r3.pbd; acc_r4.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; gen_s1.pbd; inv_r1.pbd; inv_r10.pbd; inv_r1055.pbd; inv_r2.pbd; inv_r3.pbd; inv_r4.pbd; inv_r5.pbd; inv_r5RADY.pbd; inv_r6.pbd; inv_r7.pbd; inv_r8.pbd; inv_r9.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; mtinvc.pbd; pay_g1.pbd; pay_r1.pbd; pay_r2.pbd; pay_r3.pbd; pay_r4.pbd; pay_t1.pbd; pay_t4.pbd; pur_r1.pbd; pur_r2.pbd; pur_t1.pbd; sal_g1.pbd; sal_r1.pbd; sal_r2.pbd; sal_s2.pbd; sal_t1.pbd; sal_t2.pbd; XXmtacc.pbd; XXmtinv.pbd |

## Menus

- `m_browse` (libraries: acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; fmgances.pbd; future.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; XXmtacc.pbd; XXmtinv.pbd)
- `m_mcv_frame` (libraries: acc_r2.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; fas_t1.pbd; fmgances.pbd; future.pbd; gen_s1.pbd; inv_r1.pbd; inv_s1.pbd; inv_s3.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; menus1.pbd; menus2.pbd; menus3.pbd; menus4.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; pay_r2.pbd; pay_r4.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pur_t1.pbd; sal_g1.pbd; sal_s2.pbd; sal_s3.pbd; sal_t1.pbd; sal_t2.pbd; XXmenus3.pbd; XXmtacc.pbd; XXmtinv.pbd)
- `m_mcv_general_ledger_master_detail_arb (Arabic variant)` (libraries: acc_r2.pbd; acc_s1.pbd; acc_s2.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; future.pbd; menus1.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; pay_r4.pbd; XXmtacc.pbd)
- `m_test_fmg_maintenance` (libraries: acc_r2.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; fas_t1.pbd; fmgances.pbd; future.pbd; gen_s1.pbd; inv_r1.pbd; inv_s1.pbd; inv_s3.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; pay_r2.pbd; pay_r4.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pur_t1.pbd; sal_g1.pbd; sal_s2.pbd; sal_s3.pbd; sal_t1.pbd; sal_t2.pbd; XXmtinv.pbd)

## SQL Literals (sample)

- Kind: `update` | Offset: `101779` | `Update Uid Sec Update Uid ` R @ J K M DAT* O sec_update_date_t $ L 1491 $ N \ 6`
- Kind: `update` | Offset: `101798` | `Update Uid ` R @ J K M DAT* O sec_update_date_t $ L 1491 $ N \ 604 % P`
- Kind: `update` | Offset: `102058` | `Update Date Sec Update Date ` Y I S T D V sec_insert_uid_t $ U 3 2099 % W X Sec Insert Uid`
- Kind: `update` | Offset: `102078` | `Update Date ` Y I S T D V sec_insert_uid_t $ U 3 2099 % W X Sec Insert Uid Sec Insert Uid`
- Kind: `update` | Offset: `123284` | `Update Uid Sec Update Uid ` B 0 : ; = DAT* ? sec_update_date_t $ < 3 819 $ > \ 60`
- Kind: `update` | Offset: `123303` | `Update Uid ` B 0 : ; = DAT* ? sec_update_date_t $ < 3 819 $ > \ 604 % @`
- Kind: `update` | Offset: `123562` | `Update Date Sec Update Date ` I 9 C D 4 F sec_insert_uid_t $ E 1431 % G H Sec Insert Uid`
- Kind: `update` | Offset: `123582` | `Update Date ` I 9 C D 4 F sec_insert_uid_t $ E 1431 % G H Sec Insert Uid Sec Insert Uid`
- Kind: `update` | Offset: `260841` | `update the paper data $ 4 ` h p x 0 8 P l | R 8 @ 9`
- Kind: `update` | Offset: `266716` | `update the paper status DAT* 4 4 4 of_updatebanktransaction @ H \ l L T`
- Kind: `update` | Offset: `322799` | `update the journal voucher table gljv_debit_amount gljv_base_debit_amount gljv_credit_amount gljv_base_credit_amount getâ€¦`
- Kind: `update` | Offset: `329948` | `update the Cost Center Summery record glcc_debit_amount glcc_debit_base_amount glcc_credit_amount glcc_credit_base_amounâ€¦`
- Kind: `update` | Offset: `330772` | `update the Cost Center Detail record ccd_debit_amount ccd_debit_base_amount ccd_credit_amount ccd_credit_base_amount G `â€¦`
- Kind: `update` | Offset: `331212` | `update the Cost Center record DAT* 4 T t , 4 < D p`
- Kind: `update` | Offset: `335762` | `update the paper data is_paper_adjust_type onm } is_currentcompany 4 sqlnrows ng DAT* " @ H ` h $`
- Kind: `update` | Offset: `38961` | `Update Uid Sec Update Uid ` W E O P R T sec_update_date_t $ Q j 1386 $ S \ 604 %`
- Kind: `update` | Offset: `38980` | `Update Uid ` W E O P R T sec_update_date_t $ Q j 1386 $ S \ 604 % U V`
- Kind: `update` | Offset: `39230` | `Update Date Sec Update Date ` ^ N X Y I [ sec_insert_uid_t $ Z 1994 DAT* % \ ] Sec`
- Kind: `update` | Offset: `39250` | `Update Date ` ^ N X Y I [ sec_insert_uid_t $ Z 1994 DAT* % \ ] Sec Insert Uid Sec I`
- Kind: `update` | Offset: `525013` | `update the paper data d return_value l chrt_serial You must Enter the acc of the intrst from the integerated acc. id_papâ€¦`
- _â€¦and 12 more_

## UI Text Candidates (sample)

- `and can not be used in the transactions`
- `Bnktrn Cash In`
- `Bnktrn Cash Out`
- `Bnktrn Paper In`
- `Bnktrn Paper Out`
- `Bnktrn Transaction Date`
- `can not get the case name in item changed`
- `Can't choose the bank`
- `can't get the bank account data for account serial:`
- `Ccc Cash In`
- `Ccc Cash Out`
- `Ccd Credit Amount`
- `Ccd Debit Amount`
- `Cost center type is not defined for this account, Please define it using the 'Company Chart of Account Maint.' Program`
- `Document total Value`
- `Enter one point of sal in one documint line no.`
- `Enter the cost center of line`
- `Enter The Value Pleas ...`
- `Erro  saving dw`
- `Error In Distribution Line No.`
- _â€¦and 133 more_

## Business Rule / Message Candidates (sample)

- `and can not be used in the transactions`
- `can not get the case name in item changed`
- `ration accounts required for validation`
- `The account must be the same account was used for the recording the paper`
- `The currency of the account must be the currency of the document`
- `The debit and credit accounts can not be the same`
- `The debit and credit amounts must be the same in the same line`
- `the document amount must be entered`
- `The document amount must equal to the total lines amount`
- `The Intrst Of the paper withdrow not found`
- `The Posting date must be less than today's date`
- `The Posting date must be used is :`
- `The posting date must be within an opend fisical year`
- `The request date must be greater than issue date`
- `The required document had at least one adjustment and the system will get the last document`
- `The Side type must be entered`
- `The system can not check the document number`
- `The system can not retrieve the document data`
- `The system can not retrieve the document header`
- `The system can not retrieve the journal voucher summary record`
- _â€¦and 15 more_

---

Generated from D:\mam\builds\unified\acc_t1.pbd using heuristic string extraction.
See D:\mam\migration\14-unified-build-specification.md for the merge method and scope register.
