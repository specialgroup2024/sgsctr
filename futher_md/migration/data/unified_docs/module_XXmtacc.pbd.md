# Module: XXmtacc.pbd

**Source file:** D:\mam\builds\unified\XXmtacc.pbd
**Source folder:** future Elshamy\future25
**Last write:** 2012-12-06
**Size:** 0.29 MB (306688 bytes)
**SHA-256 prefix:** de101e0aba1e
**Copies across build folders:** 5 (variants: 1)

> **Heuristic extraction.** This document was generated from printable strings
> found inside the compiled `.pbd` library. Object names may come from DataWindow
> definitions, comments, or string literals - not only from proven object definitions.
> P-code bodies (script logic) are **not** decodable with the tools available here.
> Treat every name below as a **candidate**, not a proven definition.

## Objects

### Window (9)

- `w_anc_trans_gl` (occurrences: 32)
- `w_header_detail` (occurrences: 1)
- `w_header_lines` (occurrences: 4)
- `w_header_lines_cash_out_light_arb` (occurrences: 4)
- `w_header_lines_cash_rec_arb` (occurrences: 19)
- `w_header_lines_cash_rec_light_arb` (occurrences: 3)
- `w_lines_detail` (occurrences: 1)
- `w_na` (occurrences: 1)
- `w_print_any` (occurrences: 4)

### Menu (17)

- `m_browse` (occurrences: 2)
- `m_choice` (occurrences: 1)
- `m_clearquery` (occurrences: 1)
- `m_deleteline` (occurrences: 1)
- `m_insertline` (occurrences: 1)
- `m_inv` (occurrences: 1)
- `m_maintenance` (occurrences: 1)
- `m_mcv_frame` (occurrences: 6)
- `m_mcv_general_ledger_master_detail_arb` (occurrences: 3)
- `m_mdelete` (occurrences: 1)
- `m_medit` (occurrences: 1)
- `m_msave` (occurrences: 1)
- `m_new` (occurrences: 1)
- `m_newline` (occurrences: 1)
- `m_query` (occurrences: 1)
- `m_retrieve` (occurrences: 1)
- `m_undo` (occurrences: 1)

### DataWindow (31)

- `d_acc_sheets_calc_arb` (occurrences: 3)
- `d_acc_trans_sum_external_arb` (occurrences: 3)
- `d_cash_out_lines_master_arb` (occurrences: 1)
- `d_cash_out_lines_master_light` (occurrences: 1)
- `d_cash_out_lines_master_light_arb` (occurrences: 1)
- `d_cash_rec_header_detail` (occurrences: 1)
- `d_cash_rec_header_detail_arb` (occurrences: 4)
- `d_cash_rec_header_detail_light` (occurrences: 2)
- `d_cash_rec_header_detail_light_arb` (occurrences: 2)
- `d_cash_rec_lines_master` (occurrences: 1)
- `d_cash_rec_lines_master_arb` (occurrences: 1)
- `d_cash_rec_lines_master_light` (occurrences: 1)
- `d_cash_rec_lines_master_light_arb` (occurrences: 2)
- `d_get_print_col` (occurrences: 1)
- `d_paper_rec_header_master` (occurrences: 3)
- `d_paper_rec_header_master_arb` (occurrences: 2)
- `d_paper_rec_lines_detail` (occurrences: 3)
- `d_print_any_form_rep4_arb` (occurrences: 1)
- `d_print_any_form_rep5_arb` (occurrences: 1)
- `d_print_any_form_rep6_arb` (occurrences: 1)
- `d_print_any_form_rep6_eng` (occurrences: 1)
- `d_print_any_rep2_4txt_foter_arb` (occurrences: 1)
- `d_print_any_rep2_4txt_foter_logo_arb` (occurrences: 2)
- `d_print_any_rep2_foter_arb` (occurrences: 1)
- `d_print_any_text12_rep1_arb` (occurrences: 2)
- `d_print_any_text12_rep1_eng` (occurrences: 1)
- `d_print_any_text12_rep3_arb` (occurrences: 1)
- `d_print_any_text12_rep3_eng` (occurrences: 1)
- `d_print_any_text12_rep4_eng` (occurrences: 1)
- `d_print_any_text12_rep5_eng` (occurrences: 1)
- `d_trans_type1` (occurrences: 1)

### UserObject (5)

- `uo_any_array` (occurrences: 6)
- `uo_dw_header_detail` (occurrences: 6)
- `uo_dw_header_master` (occurrences: 5)
- `uo_dw_lines_detail` (occurrences: 4)
- `uo_dw_lines_master` (occurrences: 6)

### NVO (4)

- `n_appmanager` (occurrences: 6)
- `n_ds` (occurrences: 6)
- `n_security` (occurrences: 4)
- `n_trans` (occurrences: 5)

## User Events

- `ue_choice` (occurrences: 4)
- `ue_mode` (occurrences: 2)
- `ue_new` (occurrences: 4)
- `ue_new_line` (occurrences: 4)
- `ue_postsave` (occurrences: 2)
- `ue_preopen` (occurrences: 6)
- `ue_presave` (occurrences: 4)
- `ue_retrieve` (occurrences: 4)
- `ue_validate` (occurrences: 2)

## Screens (Windows)

| Window | Type | Flags | Libraries |
|---|---|---|---|
| w_anc_trans_gl | Transaction entry |  | acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; XXmtacc.pbd |
| w_header_detail | Transaction entry |  | acc_r2.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtgen.pbd; mtinv.pbd; XXmtacc.pbd |
| w_header_lines | Framework |  | acc_r2.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; fas_t1.pbd; fmgances.pbd; future.pbd; gen_s1.pbd; inv_r1.pbd; inv_s1.pbd; inv_s3.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; pay_r2.pbd; pay_r4.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pur_t1.pbd; sal_g1.pbd; sal_s2.pbd; sal_s3.pbd; sal_t1.pbd; sal_t2.pbd; XXmtacc.pbd; XXmtinv.pbd |
| w_header_lines_cash_out_light_arb | Framework | arabic | mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; XXmtacc.pbd |
| w_header_lines_cash_rec_arb | Framework | arabic | acc_t2.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; XXmtacc.pbd |
| w_header_lines_cash_rec_light_arb | Framework | arabic | mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; XXmtacc.pbd |
| w_lines_detail | Form |  | acc_r2.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtgen.pbd; XXmtacc.pbd |
| w_print_any | Print |  | acc_r1.pbd; acc_r2.pbd; acc_r3.pbd; acc_r4.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; gen_s1.pbd; inv_r1.pbd; inv_r10.pbd; inv_r1055.pbd; inv_r2.pbd; inv_r3.pbd; inv_r4.pbd; inv_r5.pbd; inv_r5RADY.pbd; inv_r6.pbd; inv_r7.pbd; inv_r8.pbd; inv_r9.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; mtinvc.pbd; pay_g1.pbd; pay_r1.pbd; pay_r2.pbd; pay_r3.pbd; pay_r4.pbd; pay_t1.pbd; pay_t4.pbd; pur_r1.pbd; pur_r2.pbd; pur_t1.pbd; sal_g1.pbd; sal_r1.pbd; sal_r2.pbd; sal_s2.pbd; sal_t1.pbd; sal_t2.pbd; XXmtacc.pbd; XXmtinv.pbd |

## Menus

- `m_browse` (libraries: acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; fmgances.pbd; future.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; XXmtacc.pbd; XXmtinv.pbd)
- `m_choice` (libraries: acc_t2.pbd; acc_t3.pbd; fmgances.pbd; menus1.pbd; menus2.pbd; menus3.pbd; menus4.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; XXmenus3.pbd; XXmtacc.pbd)
- `m_clearquery` (libraries: acc_t2.pbd; acc_t3.pbd; menus1.pbd; menus2.pbd; menus3.pbd; menus4.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; XXmenus3.pbd; XXmtacc.pbd)
- `m_deleteline` (libraries: acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; fmgances.pbd; inv_t2.pbd; inv_t3.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; menus1.pbd; menus2.pbd; menus3.pbd; menus4.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtinv.pbd; mtinvb.pbd; XXmenus3.pbd; XXmtacc.pbd; XXmtinv.pbd)
- `m_insertline` (libraries: acc_t2.pbd; acc_t3.pbd; fmgances.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; menus1.pbd; menus2.pbd; menus3.pbd; menus4.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; XXmenus3.pbd; XXmtacc.pbd)
- `m_inv` (libraries: mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; XXmtacc.pbd)
- `m_maintenance` (libraries: acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; fmgances.pbd; inv_t1.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; menus1.pbd; menus2.pbd; menus3.pbd; menus4.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtinv.pbd; mtinvb.pbd; XXmenus3.pbd; XXmtacc.pbd; XXmtinv.pbd)
- `m_mcv_frame` (libraries: acc_r2.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; fas_t1.pbd; fmgances.pbd; future.pbd; gen_s1.pbd; inv_r1.pbd; inv_s1.pbd; inv_s3.pbd; inv_t1.pbd; inv_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; inv_t7.pbd; menus1.pbd; menus2.pbd; menus3.pbd; menus4.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtgen.pbd; mtinv.pbd; mtinvb.pbd; pay_r2.pbd; pay_r4.pbd; pay_s1.pbd; pay_t1.pbd; pay_t2.pbd; pur_t1.pbd; sal_g1.pbd; sal_s2.pbd; sal_s3.pbd; sal_t1.pbd; sal_t2.pbd; XXmenus3.pbd; XXmtacc.pbd; XXmtinv.pbd)
- `m_mcv_general_ledger_master_detail_arb (Arabic variant)` (libraries: acc_r2.pbd; acc_s1.pbd; acc_s2.pbd; acc_t1.pbd; acc_t2.pbd; acc_t3.pbd; acc_t4.pbd; future.pbd; menus1.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; pay_r4.pbd; XXmtacc.pbd)
- `m_mdelete` (libraries: acc_t2.pbd; acc_t3.pbd; inv_t1.pbd; inv_t3.pbd; inv_t5.pbd; inv_t58.pbd; menus1.pbd; menus2.pbd; menus3.pbd; menus4.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtinvb.pbd; XXmenus3.pbd; XXmtacc.pbd; XXmtinv.pbd)
- `m_medit` (libraries: acc_t2.pbd; acc_t3.pbd; inv_t1.pbd; inv_t3.pbd; inv_t5.pbd; inv_t58.pbd; menus1.pbd; menus2.pbd; menus3.pbd; menus4.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtinvb.pbd; XXmenus3.pbd; XXmtacc.pbd; XXmtinv.pbd)
- `m_msave` (libraries: acc_t2.pbd; acc_t3.pbd; menus1.pbd; menus2.pbd; menus3.pbd; menus4.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; XXmenus3.pbd; XXmtacc.pbd)
- `m_new` (libraries: acc_t2.pbd; acc_t3.pbd; fas_s1.pbd; fmgances.pbd; future.pbd; inv_r1.pbd; inv_t2.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t7.pbd; menus1.pbd; menus2.pbd; menus3.pbd; menus4.pbd; MMmtinv.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; mtinv.pbd; sal_s1.pbd; XXmenus3.pbd; XXmtacc.pbd; XXmtinv.pbd)
- `m_newline` (libraries: acc_t2.pbd; inv_t3.pbd; inv_t4.pbd; inv_t4oooo.pbd; inv_t5.pbd; inv_t58.pbd; menus1.pbd; menus2.pbd; menus3.pbd; menus4.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; XXmenus3.pbd; XXmtacc.pbd)
- `m_query` (libraries: acc_t2.pbd; acc_t3.pbd; fmgances.pbd; menus1.pbd; menus2.pbd; menus3.pbd; menus4.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; XXmenus3.pbd; XXmtacc.pbd)
- `m_retrieve` (libraries: acc_t2.pbd; acc_t3.pbd; fmgances.pbd; menus1.pbd; menus2.pbd; menus3.pbd; menus4.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; XXmenus3.pbd; XXmtacc.pbd)
- `m_undo` (libraries: acc_t2.pbd; acc_t3.pbd; fmgances.pbd; menus1.pbd; menus2.pbd; menus3.pbd; menus4.pbd; mtacc 2.pbd; mtacc.pbd; mtaccold.pbd; XXmenus3.pbd; XXmtacc.pbd)

## SQL Literals (sample)

No SQL literals extracted.
## UI Text Candidates (sample)

No UI text candidates extracted.
## Business Rule / Message Candidates (sample)

No rule/message candidates extracted.
---

Generated from D:\mam\builds\unified\XXmtacc.pbd using heuristic string extraction.
See D:\mam\migration\14-unified-build-specification.md for the merge method and scope register.
