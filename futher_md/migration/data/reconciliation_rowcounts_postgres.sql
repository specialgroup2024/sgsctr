-- Baseline row counts for reconciliation. Run on the PostgreSQL target after load.
-- Compare with reconciliation_rowcounts_sqlanywhere.sql (run on the source).
-- Expected: identical table_name and rows for every table.

SELECT table_name, rows FROM (
  SELECT 'account_autogenerator_case' AS table_name, count(*) AS rows FROM "account_autogenerator_case"
  UNION ALL
  SELECT 'account_chart_tree' AS table_name, count(*) AS rows FROM "account_chart_tree"
  UNION ALL
  SELECT 'alico' AS table_name, count(*) AS rows FROM "alico"
  UNION ALL
  SELECT 'allowan_deduc_group' AS table_name, count(*) AS rows FROM "allowan_deduc_group"
  UNION ALL
  SELECT 'allowan_deduction' AS table_name, count(*) AS rows FROM "allowan_deduction"
  UNION ALL
  SELECT 'allowances_accumulation_detail' AS table_name, count(*) AS rows FROM "allowances_accumulation_detail"
  UNION ALL
  SELECT 'allowances_accumulation_header' AS table_name, count(*) AS rows FROM "allowances_accumulation_header"
  UNION ALL
  SELECT 'alternate_item' AS table_name, count(*) AS rows FROM "alternate_item"
  UNION ALL
  SELECT 'apsent_dates' AS table_name, count(*) AS rows FROM "apsent_dates"
  UNION ALL
  SELECT 'attendance_sheet' AS table_name, count(*) AS rows FROM "attendance_sheet"
  UNION ALL
  SELECT 'b2b_settings' AS table_name, count(*) AS rows FROM "b2b_settings"
  UNION ALL
  SELECT 'bal_trace' AS table_name, count(*) AS rows FROM "bal_trace"
  UNION ALL
  SELECT 'balance_adjustment' AS table_name, count(*) AS rows FROM "balance_adjustment"
  UNION ALL
  SELECT 'balance_issue' AS table_name, count(*) AS rows FROM "balance_issue"
  UNION ALL
  SELECT 'balance_issue_rm' AS table_name, count(*) AS rows FROM "balance_issue_rm"
  UNION ALL
  SELECT 'balance_issue1' AS table_name, count(*) AS rows FROM "balance_issue1"
  UNION ALL
  SELECT 'balance_recieve' AS table_name, count(*) AS rows FROM "balance_recieve"
  UNION ALL
  SELECT 'balance_recieve1' AS table_name, count(*) AS rows FROM "balance_recieve1"
  UNION ALL
  SELECT 'balance_ret_issue' AS table_name, count(*) AS rows FROM "balance_ret_issue"
  UNION ALL
  SELECT 'balance_ret_issue1' AS table_name, count(*) AS rows FROM "balance_ret_issue1"
  UNION ALL
  SELECT 'balance_ret_rec' AS table_name, count(*) AS rows FROM "balance_ret_rec"
  UNION ALL
  SELECT 'balance_ret_rec1' AS table_name, count(*) AS rows FROM "balance_ret_rec1"
  UNION ALL
  SELECT 'balance_transf_in' AS table_name, count(*) AS rows FROM "balance_transf_in"
  UNION ALL
  SELECT 'balance_transf_out' AS table_name, count(*) AS rows FROM "balance_transf_out"
  UNION ALL
  SELECT 'bank_account_transaction' AS table_name, count(*) AS rows FROM "bank_account_transaction"
  UNION ALL
  SELECT 'bank_account_types' AS table_name, count(*) AS rows FROM "bank_account_types"
  UNION ALL
  SELECT 'banks' AS table_name, count(*) AS rows FROM "banks"
  UNION ALL
  SELECT 'benefit' AS table_name, count(*) AS rows FROM "benefit"
  UNION ALL
  SELECT 'branch_items' AS table_name, count(*) AS rows FROM "branch_items"
  UNION ALL
  SELECT 'branch_items_temp' AS table_name, count(*) AS rows FROM "branch_items_temp"
  UNION ALL
  SELECT 'branches' AS table_name, count(*) AS rows FROM "branches"
  UNION ALL
  SELECT 'cause' AS table_name, count(*) AS rows FROM "cause"
  UNION ALL
  SELECT 'characteristic_def' AS table_name, count(*) AS rows FROM "characteristic_def"
  UNION ALL
  SELECT 'characteristic_def_table' AS table_name, count(*) AS rows FROM "characteristic_def_table"
  UNION ALL
  SELECT 'characteristic_rep_form_h' AS table_name, count(*) AS rows FROM "characteristic_rep_form_h"
  UNION ALL
  SELECT 'characteristic_rep_form_i' AS table_name, count(*) AS rows FROM "characteristic_rep_form_i"
  UNION ALL
  SELECT 'chart_of_accounts' AS table_name, count(*) AS rows FROM "chart_of_accounts"
  UNION ALL
  SELECT 'chart_open_bal' AS table_name, count(*) AS rows FROM "chart_open_bal"
  UNION ALL
  SELECT 'choice_dwo' AS table_name, count(*) AS rows FROM "choice_dwo"
  UNION ALL
  SELECT 'choice_modified_columns' AS table_name, count(*) AS rows FROM "choice_modified_columns"
  UNION ALL
  SELECT 'choice_specs' AS table_name, count(*) AS rows FROM "choice_specs"
  UNION ALL
  SELECT 'choice_types' AS table_name, count(*) AS rows FROM "choice_types"
  UNION ALL
  SELECT 'claim_detail' AS table_name, count(*) AS rows FROM "claim_detail"
  UNION ALL
  SELECT 'claim_header' AS table_name, count(*) AS rows FROM "claim_header"
  UNION ALL
  SELECT 'claim_print_followup' AS table_name, count(*) AS rows FROM "claim_print_followup"
  UNION ALL
  SELECT 'class' AS table_name, count(*) AS rows FROM "class"
  UNION ALL
  SELECT 'column_dependencies' AS table_name, count(*) AS rows FROM "column_dependencies"
  UNION ALL
  SELECT 'com_job' AS table_name, count(*) AS rows FROM "com_job"
  UNION ALL
  SELECT 'com_medical_ins' AS table_name, count(*) AS rows FROM "com_medical_ins"
  UNION ALL
  SELECT 'comp_holiday_rule_detail' AS table_name, count(*) AS rows FROM "comp_holiday_rule_detail"
  UNION ALL
  SELECT 'comp_holiday_rule_master' AS table_name, count(*) AS rows FROM "comp_holiday_rule_master"
  UNION ALL
  SELECT 'company' AS table_name, count(*) AS rows FROM "company"
  UNION ALL
  SELECT 'company_account_chart_tree' AS table_name, count(*) AS rows FROM "company_account_chart_tree"
  UNION ALL
  SELECT 'company_bank_accounts' AS table_name, count(*) AS rows FROM "company_bank_accounts"
  UNION ALL
  SELECT 'company_chart_of_account' AS table_name, count(*) AS rows FROM "company_chart_of_account"
  UNION ALL
  SELECT 'company_cost_centers' AS table_name, count(*) AS rows FROM "company_cost_centers"
  UNION ALL
  SELECT 'company_cost_centers_org' AS table_name, count(*) AS rows FROM "company_cost_centers_org"
  UNION ALL
  SELECT 'company_modules' AS table_name, count(*) AS rows FROM "company_modules"
  UNION ALL
  SELECT 'company_nature' AS table_name, count(*) AS rows FROM "company_nature"
  UNION ALL
  SELECT 'company_salesman' AS table_name, count(*) AS rows FROM "company_salesman"
  UNION ALL
  SELECT 'company_serials' AS table_name, count(*) AS rows FROM "company_serials"
  UNION ALL
  SELECT 'company_stores' AS table_name, count(*) AS rows FROM "company_stores"
  UNION ALL
  SELECT 'company_stores_serials' AS table_name, count(*) AS rows FROM "company_stores_serials"
  UNION ALL
  SELECT 'company_trans_type3' AS table_name, count(*) AS rows FROM "company_trans_type3"
  UNION ALL
  SELECT 'company_type' AS table_name, count(*) AS rows FROM "company_type"
  UNION ALL
  SELECT 'company_vendors' AS table_name, count(*) AS rows FROM "company_vendors"
  UNION ALL
  SELECT 'contract_detail' AS table_name, count(*) AS rows FROM "contract_detail"
  UNION ALL
  SELECT 'contract_master' AS table_name, count(*) AS rows FROM "contract_master"
  UNION ALL
  SELECT 'cost_centers' AS table_name, count(*) AS rows FROM "cost_centers"
  UNION ALL
  SELECT 'country' AS table_name, count(*) AS rows FROM "country"
  UNION ALL
  SELECT 'credit_report' AS table_name, count(*) AS rows FROM "credit_report"
  UNION ALL
  SELECT 'cst_job_order_detail' AS table_name, count(*) AS rows FROM "cst_job_order_detail"
  UNION ALL
  SELECT 'cst_job_order_header' AS table_name, count(*) AS rows FROM "cst_job_order_header"
  UNION ALL
  SELECT 'cur_detail_table' AS table_name, count(*) AS rows FROM "cur_detail_table"
  UNION ALL
  SELECT 'cur_facility_group_discount' AS table_name, count(*) AS rows FROM "cur_facility_group_discount"
  UNION ALL
  SELECT 'cur_facility_item_discount' AS table_name, count(*) AS rows FROM "cur_facility_item_discount"
  UNION ALL
  SELECT 'cur_facility_table' AS table_name, count(*) AS rows FROM "cur_facility_table"
  UNION ALL
  SELECT 'currency' AS table_name, count(*) AS rows FROM "currency"
  UNION ALL
  SELECT 'currency_exchange' AS table_name, count(*) AS rows FROM "currency_exchange"
  UNION ALL
  SELECT 'current_settings' AS table_name, count(*) AS rows FROM "current_settings"
  UNION ALL
  SELECT 'cus_contract' AS table_name, count(*) AS rows FROM "cus_contract"
  UNION ALL
  SELECT 'cus_diseases' AS table_name, count(*) AS rows FROM "cus_diseases"
  UNION ALL
  SELECT 'customer' AS table_name, count(*) AS rows FROM "customer"
  UNION ALL
  SELECT 'customer_comapny' AS table_name, count(*) AS rows FROM "customer_comapny"
  UNION ALL
  SELECT 'customer_complain_inquire' AS table_name, count(*) AS rows FROM "customer_complain_inquire"
  UNION ALL
  SELECT 'customer_ext' AS table_name, count(*) AS rows FROM "customer_ext"
  UNION ALL
  SELECT 'customer_item_group_discount' AS table_name, count(*) AS rows FROM "customer_item_group_discount"
  UNION ALL
  SELECT 'customer_open_bal' AS table_name, count(*) AS rows FROM "customer_open_bal"
  UNION ALL
  SELECT 'datawindow_character' AS table_name, count(*) AS rows FROM "datawindow_character"
  UNION ALL
  SELECT 'demand_report_header' AS table_name, count(*) AS rows FROM "demand_report_header"
  UNION ALL
  SELECT 'demand_report_items' AS table_name, count(*) AS rows FROM "demand_report_items"
  UNION ALL
  SELECT 'demand_report_req' AS table_name, count(*) AS rows FROM "demand_report_req"
  UNION ALL
  SELECT 'demand_report_vendors' AS table_name, count(*) AS rows FROM "demand_report_vendors"
  UNION ALL
  SELECT 'diseases' AS table_name, count(*) AS rows FROM "diseases"
  UNION ALL
  SELECT 'drug_interaction_item' AS table_name, count(*) AS rows FROM "drug_interaction_item"
  UNION ALL
  SELECT 'dw_column_specs' AS table_name, count(*) AS rows FROM "dw_column_specs"
  UNION ALL
  SELECT 'dw_specs' AS table_name, count(*) AS rows FROM "dw_specs"
  UNION ALL
  SELECT 'education_sepc' AS table_name, count(*) AS rows FROM "education_sepc"
  UNION ALL
  SELECT 'emp_all_ded' AS table_name, count(*) AS rows FROM "emp_all_ded"
  UNION ALL
  SELECT 'emp_all_ded_edit_value' AS table_name, count(*) AS rows FROM "emp_all_ded_edit_value"
  UNION ALL
  SELECT 'emp_banks' AS table_name, count(*) AS rows FROM "emp_banks"
  UNION ALL
  SELECT 'emp_benefits' AS table_name, count(*) AS rows FROM "emp_benefits"
  UNION ALL
  SELECT 'emp_holiday_balance' AS table_name, count(*) AS rows FROM "emp_holiday_balance"
  UNION ALL
  SELECT 'emp_holiday_ob' AS table_name, count(*) AS rows FROM "emp_holiday_ob"
  UNION ALL
  SELECT 'emp_medical_ins' AS table_name, count(*) AS rows FROM "emp_medical_ins"
  UNION ALL
  SELECT 'emp_temp_table2' AS table_name, count(*) AS rows FROM "emp_temp_table2"
  UNION ALL
  SELECT 'emp_working_calender' AS table_name, count(*) AS rows FROM "emp_working_calender"
  UNION ALL
  SELECT 'employee' AS table_name, count(*) AS rows FROM "employee"
  UNION ALL
  SELECT 'equation_in_parameters' AS table_name, count(*) AS rows FROM "equation_in_parameters"
  UNION ALL
  SELECT 'equation_setup' AS table_name, count(*) AS rows FROM "equation_setup"
  UNION ALL
  SELECT 'equation_setup_journal' AS table_name, count(*) AS rows FROM "equation_setup_journal"
  UNION ALL
  SELECT 'fa_asset_card' AS table_name, count(*) AS rows FROM "fa_asset_card"
  UNION ALL
  SELECT 'fa_asset_class' AS table_name, count(*) AS rows FROM "fa_asset_class"
  UNION ALL
  SELECT 'fa_asset_serials' AS table_name, count(*) AS rows FROM "fa_asset_serials"
  UNION ALL
  SELECT 'fa_asset_setup' AS table_name, count(*) AS rows FROM "fa_asset_setup"
  UNION ALL
  SELECT 'fa_asset_trans_detail' AS table_name, count(*) AS rows FROM "fa_asset_trans_detail"
  UNION ALL
  SELECT 'fa_asset_trans_header' AS table_name, count(*) AS rows FROM "fa_asset_trans_header"
  UNION ALL
  SELECT 'fa_dep_journal_voucher_detail' AS table_name, count(*) AS rows FROM "fa_dep_journal_voucher_detail"
  UNION ALL
  SELECT 'fiat_table' AS table_name, count(*) AS rows FROM "fiat_table"
  UNION ALL
  SELECT 'financial_claim_setup' AS table_name, count(*) AS rows FROM "financial_claim_setup"
  UNION ALL
  SELECT 'foad' AS table_name, count(*) AS rows FROM "foad"
  UNION ALL
  SELECT 'food' AS table_name, count(*) AS rows FROM "food"
  UNION ALL
  SELECT 'food_drug_interaction' AS table_name, count(*) AS rows FROM "food_drug_interaction"
  UNION ALL
  SELECT 'future_menus' AS table_name, count(*) AS rows FROM "future_menus"
  UNION ALL
  SELECT 'general_rule' AS table_name, count(*) AS rows FROM "general_rule"
  UNION ALL
  SELECT 'gifts_and_bonus' AS table_name, count(*) AS rows FROM "gifts_and_bonus"
  UNION ALL
  SELECT 'gl_balance_sheet_calc' AS table_name, count(*) AS rows FROM "gl_balance_sheet_calc"
  UNION ALL
  SELECT 'gl_balance_sheet_setup' AS table_name, count(*) AS rows FROM "gl_balance_sheet_setup"
  UNION ALL
  SELECT 'gl_balance_sheet_setup_detail' AS table_name, count(*) AS rows FROM "gl_balance_sheet_setup_detail"
  UNION ALL
  SELECT 'gl_bank_detail_summary' AS table_name, count(*) AS rows FROM "gl_bank_detail_summary"
  UNION ALL
  SELECT 'gl_budget' AS table_name, count(*) AS rows FROM "gl_budget"
  UNION ALL
  SELECT 'gl_cost_center_detail' AS table_name, count(*) AS rows FROM "gl_cost_center_detail"
  UNION ALL
  SELECT 'gl_cost_center_summery' AS table_name, count(*) AS rows FROM "gl_cost_center_summery"
  UNION ALL
  SELECT 'gl_integeration_accounts' AS table_name, count(*) AS rows FROM "gl_integeration_accounts"
  UNION ALL
  SELECT 'gl_journal_voucher_detail' AS table_name, count(*) AS rows FROM "gl_journal_voucher_detail"
  UNION ALL
  SELECT 'gl_journal_voucher_header' AS table_name, count(*) AS rows FROM "gl_journal_voucher_header"
  UNION ALL
  SELECT 'gl_jv_summery' AS table_name, count(*) AS rows FROM "gl_jv_summery"
  UNION ALL
  SELECT 'gl_label' AS table_name, count(*) AS rows FROM "gl_label"
  UNION ALL
  SELECT 'gl_notes_modifications' AS table_name, count(*) AS rows FROM "gl_notes_modifications"
  UNION ALL
  SELECT 'gl_papaer' AS table_name, count(*) AS rows FROM "gl_papaer"
  UNION ALL
  SELECT 'gl_paper_collection_detail' AS table_name, count(*) AS rows FROM "gl_paper_collection_detail"
  UNION ALL
  SELECT 'gl_paper_collection_header' AS table_name, count(*) AS rows FROM "gl_paper_collection_header"
  UNION ALL
  SELECT 'gl_period' AS table_name, count(*) AS rows FROM "gl_period"
  UNION ALL
  SELECT 'gl_voucher_detail_dist' AS table_name, count(*) AS rows FROM "gl_voucher_detail_dist"
  UNION ALL
  SELECT 'group_customer_price' AS table_name, count(*) AS rows FROM "group_customer_price"
  UNION ALL
  SELECT 'hire_type' AS table_name, count(*) AS rows FROM "hire_type"
  UNION ALL
  SELECT 'holiday' AS table_name, count(*) AS rows FROM "holiday"
  UNION ALL
  SELECT 'industry' AS table_name, count(*) AS rows FROM "industry"
  UNION ALL
  SELECT 'ins_off_table' AS table_name, count(*) AS rows FROM "ins_off_table"
  UNION ALL
  SELECT 'insurance_tax' AS table_name, count(*) AS rows FROM "insurance_tax"
  UNION ALL
  SELECT 'ip_settings' AS table_name, count(*) AS rows FROM "ip_settings"
  UNION ALL
  SELECT 'isc_exp_from_transaction' AS table_name, count(*) AS rows FROM "isc_exp_from_transaction"
  UNION ALL
  SELECT 'isc_from_transaction' AS table_name, count(*) AS rows FROM "isc_from_transaction"
  UNION ALL
  SELECT 'iss_header_print_followup' AS table_name, count(*) AS rows FROM "iss_header_print_followup"
  UNION ALL
  SELECT 'issue_trans_header' AS table_name, count(*) AS rows FROM "issue_trans_header"
  UNION ALL
  SELECT 'issue_trans_header_ext' AS table_name, count(*) AS rows FROM "issue_trans_header_ext"
  UNION ALL
  SELECT 'issue_trans_items_ext' AS table_name, count(*) AS rows FROM "issue_trans_items_ext"
  UNION ALL
  SELECT 'issue_transaction_items' AS table_name, count(*) AS rows FROM "issue_transaction_items"
  UNION ALL
  SELECT 'issue_types' AS table_name, count(*) AS rows FROM "issue_types"
  UNION ALL
  SELECT 'item_bouns_detail' AS table_name, count(*) AS rows FROM "item_bouns_detail"
  UNION ALL
  SELECT 'item_bouns_header' AS table_name, count(*) AS rows FROM "item_bouns_header"
  UNION ALL
  SELECT 'item_category' AS table_name, count(*) AS rows FROM "item_category"
  UNION ALL
  SELECT 'item_chek_qty' AS table_name, count(*) AS rows FROM "item_chek_qty"
  UNION ALL
  SELECT 'item_color' AS table_name, count(*) AS rows FROM "item_color"
  UNION ALL
  SELECT 'item_company' AS table_name, count(*) AS rows FROM "item_company"
  UNION ALL
  SELECT 'item_company_customer_price' AS table_name, count(*) AS rows FROM "item_company_customer_price"
  UNION ALL
  SELECT 'item_company_price' AS table_name, count(*) AS rows FROM "item_company_price"
  UNION ALL
  SELECT 'item_company_store_price' AS table_name, count(*) AS rows FROM "item_company_store_price"
  UNION ALL
  SELECT 'item_company_vendor' AS table_name, count(*) AS rows FROM "item_company_vendor"
  UNION ALL
  SELECT 'item_company_vendor_1' AS table_name, count(*) AS rows FROM "item_company_vendor_1"
  UNION ALL
  SELECT 'item_company_vendor_price' AS table_name, count(*) AS rows FROM "item_company_vendor_price"
  UNION ALL
  SELECT 'item_cus_issue_hist' AS table_name, count(*) AS rows FROM "item_cus_issue_hist"
  UNION ALL
  SELECT 'item_customer' AS table_name, count(*) AS rows FROM "item_customer"
  UNION ALL
  SELECT 'item_errors_from_issue_and_ratr' AS table_name, count(*) AS rows FROM "item_errors_from_issue_and_ratr"
  UNION ALL
  SELECT 'item_exp_errors_from_issue_and_ratr' AS table_name, count(*) AS rows FROM "item_exp_errors_from_issue_and_ratr"
  UNION ALL
  SELECT 'item_gender' AS table_name, count(*) AS rows FROM "item_gender"
  UNION ALL
  SELECT 'item_groups' AS table_name, count(*) AS rows FROM "item_groups"
  UNION ALL
  SELECT 'item_lacks' AS table_name, count(*) AS rows FROM "item_lacks"
  UNION ALL
  SELECT 'item_lacks_local' AS table_name, count(*) AS rows FROM "item_lacks_local"
  UNION ALL
  SELECT 'item_master' AS table_name, count(*) AS rows FROM "item_master"
  UNION ALL
  SELECT 'item_matched' AS table_name, count(*) AS rows FROM "item_matched"
  UNION ALL
  SELECT 'item_model' AS table_name, count(*) AS rows FROM "item_model"
  UNION ALL
  SELECT 'item_nature' AS table_name, count(*) AS rows FROM "item_nature"
  UNION ALL
  SELECT 'item_new' AS table_name, count(*) AS rows FROM "item_new"
  UNION ALL
  SELECT 'item_purchase_hist' AS table_name, count(*) AS rows FROM "item_purchase_hist"
  UNION ALL
  SELECT 'item_rfq' AS table_name, count(*) AS rows FROM "item_rfq"
  UNION ALL
  SELECT 'item_season' AS table_name, count(*) AS rows FROM "item_season"
  UNION ALL
  SELECT 'item_size' AS table_name, count(*) AS rows FROM "item_size"
  UNION ALL
  SELECT 'item_store_comp_ven_followup' AS table_name, count(*) AS rows FROM "item_store_comp_ven_followup"
  UNION ALL
  SELECT 'item_store_company' AS table_name, count(*) AS rows FROM "item_store_company"
  UNION ALL
  SELECT 'item_store_company_expiry' AS table_name, count(*) AS rows FROM "item_store_company_expiry"
  UNION ALL
  SELECT 'item_store_open_bal' AS table_name, count(*) AS rows FROM "item_store_open_bal"
  UNION ALL
  SELECT 'item_store_open_bal_detail' AS table_name, count(*) AS rows FROM "item_store_open_bal_detail"
  UNION ALL
  SELECT 'item_type' AS table_name, count(*) AS rows FROM "item_type"
  UNION ALL
  SELECT 'item_unit' AS table_name, count(*) AS rows FROM "item_unit"
  UNION ALL
  SELECT 'item_units_conversion' AS table_name, count(*) AS rows FROM "item_units_conversion"
  UNION ALL
  SELECT 'item_vendor_dowload' AS table_name, count(*) AS rows FROM "item_vendor_dowload"
  UNION ALL
  SELECT 'item_vendor_dowload_temp' AS table_name, count(*) AS rows FROM "item_vendor_dowload_temp"
  UNION ALL
  SELECT 'job_title' AS table_name, count(*) AS rows FROM "job_title"
  UNION ALL
  SELECT 'language' AS table_name, count(*) AS rows FROM "language"
  UNION ALL
  SELECT 'last_shift' AS table_name, count(*) AS rows FROM "last_shift"
  UNION ALL
  SELECT 'licenses_modules' AS table_name, count(*) AS rows FROM "licenses_modules"
  UNION ALL
  SELECT 'livels_codes' AS table_name, count(*) AS rows FROM "livels_codes"
  UNION ALL
  SELECT 'lupdate' AS table_name, count(*) AS rows FROM "lupdate"
  UNION ALL
  SELECT 'manual_in_out' AS table_name, count(*) AS rows FROM "manual_in_out"
  UNION ALL
  SELECT 'manufactures' AS table_name, count(*) AS rows FROM "manufactures"
  UNION ALL
  SELECT 'matrix_setup' AS table_name, count(*) AS rows FROM "matrix_setup"
  UNION ALL
  SELECT 'medical_ins_tree' AS table_name, count(*) AS rows FROM "medical_ins_tree"
  UNION ALL
  SELECT 'menus_tabes' AS table_name, count(*) AS rows FROM "menus_tabes"
  UNION ALL
  SELECT 'module_lang_tran_type_1' AS table_name, count(*) AS rows FROM "module_lang_tran_type_1"
  UNION ALL
  SELECT 'module_lang_tran_type_2' AS table_name, count(*) AS rows FROM "module_lang_tran_type_2"
  UNION ALL
  SELECT 'module_language' AS table_name, count(*) AS rows FROM "module_language"
  UNION ALL
  SELECT 'module_transactions' AS table_name, count(*) AS rows FROM "module_transactions"
  UNION ALL
  SELECT 'module_transactions_gl_account' AS table_name, count(*) AS rows FROM "module_transactions_gl_account"
  UNION ALL
  SELECT 'modules' AS table_name, count(*) AS rows FROM "modules"
  UNION ALL
  SELECT 'nationality' AS table_name, count(*) AS rows FROM "nationality"
  UNION ALL
  SELECT 'newcodes' AS table_name, count(*) AS rows FROM "newcodes"
  UNION ALL
  SELECT 'open_bal_item_company' AS table_name, count(*) AS rows FROM "open_bal_item_company"
  UNION ALL
  SELECT 'order_lines_table' AS table_name, count(*) AS rows FROM "order_lines_table"
  UNION ALL
  SELECT 'orders_header_tabel' AS table_name, count(*) AS rows FROM "orders_header_tabel"
  UNION ALL
  SELECT 'orders_quantity_table' AS table_name, count(*) AS rows FROM "orders_quantity_table"
  UNION ALL
  SELECT 'organization_chart' AS table_name, count(*) AS rows FROM "organization_chart"
  UNION ALL
  SELECT 'organize_follow_up_transfers' AS table_name, count(*) AS rows FROM "organize_follow_up_transfers"
  UNION ALL
  SELECT 'organize_prepare_claim' AS table_name, count(*) AS rows FROM "organize_prepare_claim"
  UNION ALL
  SELECT 'pay_slip_calc' AS table_name, count(*) AS rows FROM "pay_slip_calc"
  UNION ALL
  SELECT 'pay_slip_setup' AS table_name, count(*) AS rows FROM "pay_slip_setup"
  UNION ALL
  SELECT 'payroll_jv_acc_header_setup' AS table_name, count(*) AS rows FROM "payroll_jv_acc_header_setup"
  UNION ALL
  SELECT 'payroll_jv_acc_lines_setup' AS table_name, count(*) AS rows FROM "payroll_jv_acc_lines_setup"
  UNION ALL
  SELECT 'payslip_calc_month' AS table_name, count(*) AS rows FROM "payslip_calc_month"
  UNION ALL
  SELECT 'payslip_monthly' AS table_name, count(*) AS rows FROM "payslip_monthly"
  UNION ALL
  SELECT 'payslip_monthly_copy' AS table_name, count(*) AS rows FROM "payslip_monthly_copy"
  UNION ALL
  SELECT 'payslip_report_temp_table' AS table_name, count(*) AS rows FROM "payslip_report_temp_table"
  UNION ALL
  SELECT 'payslip_sheet_setup' AS table_name, count(*) AS rows FROM "payslip_sheet_setup"
  UNION ALL
  SELECT 'pbcatcol' AS table_name, count(*) AS rows FROM "pbcatcol"
  UNION ALL
  SELECT 'pbcatedt' AS table_name, count(*) AS rows FROM "pbcatedt"
  UNION ALL
  SELECT 'pbcatfmt' AS table_name, count(*) AS rows FROM "pbcatfmt"
  UNION ALL
  SELECT 'pbcatvld' AS table_name, count(*) AS rows FROM "pbcatvld"
  UNION ALL
  SELECT 'prepare_claim' AS table_name, count(*) AS rows FROM "prepare_claim"
  UNION ALL
  SELECT 'price_type' AS table_name, count(*) AS rows FROM "price_type"
  UNION ALL
  SELECT 'print_foter_txt' AS table_name, count(*) AS rows FROM "print_foter_txt"
  UNION ALL
  SELECT 'promotion' AS table_name, count(*) AS rows FROM "promotion"
  UNION ALL
  SELECT 'promotion_groub_detail' AS table_name, count(*) AS rows FROM "promotion_groub_detail"
  UNION ALL
  SELECT 'promotion_header' AS table_name, count(*) AS rows FROM "promotion_header"
  UNION ALL
  SELECT 'promotion_items_detail' AS table_name, count(*) AS rows FROM "promotion_items_detail"
  UNION ALL
  SELECT 'promotion_temp' AS table_name, count(*) AS rows FROM "promotion_temp"
  UNION ALL
  SELECT 'purchase_order_header' AS table_name, count(*) AS rows FROM "purchase_order_header"
  UNION ALL
  SELECT 'purchase_order_items' AS table_name, count(*) AS rows FROM "purchase_order_items"
  UNION ALL
  SELECT 'purchase_order_send' AS table_name, count(*) AS rows FROM "purchase_order_send"
  UNION ALL
  SELECT 'purchase_order_store_items' AS table_name, count(*) AS rows FROM "purchase_order_store_items"
  UNION ALL
  SELECT 'quta' AS table_name, count(*) AS rows FROM "quta"
  UNION ALL
  SELECT 'ratr_transaction_header' AS table_name, count(*) AS rows FROM "ratr_transaction_header"
  UNION ALL
  SELECT 'ratr_transaction_header_cost' AS table_name, count(*) AS rows FROM "ratr_transaction_header_cost"
  UNION ALL
  SELECT 'ratr_transaction_header_po' AS table_name, count(*) AS rows FROM "ratr_transaction_header_po"
  UNION ALL
  SELECT 'ratr_transaction_header_temp' AS table_name, count(*) AS rows FROM "ratr_transaction_header_temp"
  UNION ALL
  SELECT 'ratr_transaction_items' AS table_name, count(*) AS rows FROM "ratr_transaction_items"
  UNION ALL
  SELECT 'ratr_transaction_items_temp' AS table_name, count(*) AS rows FROM "ratr_transaction_items_temp"
  UNION ALL
  SELECT 'reference_for_transfer_between_branches' AS table_name, count(*) AS rows FROM "reference_for_transfer_between_branches"
  UNION ALL
  SELECT 'repeated_transaction' AS table_name, count(*) AS rows FROM "repeated_transaction"
  UNION ALL
  SELECT 'replacement_item' AS table_name, count(*) AS rows FROM "replacement_item"
  UNION ALL
  SELECT 'request_for_quotation' AS table_name, count(*) AS rows FROM "request_for_quotation"
  UNION ALL
  SELECT 'requisition_header' AS table_name, count(*) AS rows FROM "requisition_header"
  UNION ALL
  SELECT 'requisition_items' AS table_name, count(*) AS rows FROM "requisition_items"
  UNION ALL
  SELECT 'salary_time_effect' AS table_name, count(*) AS rows FROM "salary_time_effect"
  UNION ALL
  SELECT 'salary_transaction_detail' AS table_name, count(*) AS rows FROM "salary_transaction_detail"
  UNION ALL
  SELECT 'salary_transaction_header' AS table_name, count(*) AS rows FROM "salary_transaction_header"
  UNION ALL
  SELECT 'sales_order_followup' AS table_name, count(*) AS rows FROM "sales_order_followup"
  UNION ALL
  SELECT 'sales_order_header' AS table_name, count(*) AS rows FROM "sales_order_header"
  UNION ALL
  SELECT 'sales_order_items' AS table_name, count(*) AS rows FROM "sales_order_items"
  UNION ALL
  SELECT 'sales_tax_transaction' AS table_name, count(*) AS rows FROM "sales_tax_transaction"
  UNION ALL
  SELECT 'salesman' AS table_name, count(*) AS rows FROM "salesman"
  UNION ALL
  SELECT 'script_status' AS table_name, count(*) AS rows FROM "script_status"
  UNION ALL
  SELECT 'sectors' AS table_name, count(*) AS rows FROM "sectors"
  UNION ALL
  SELECT 'security_groupings' AS table_name, count(*) AS rows FROM "security_groupings"
  UNION ALL
  SELECT 'security_info' AS table_name, count(*) AS rows FROM "security_info"
  UNION ALL
  SELECT 'security_template' AS table_name, count(*) AS rows FROM "security_template"
  UNION ALL
  SELECT 'security_users' AS table_name, count(*) AS rows FROM "security_users"
  UNION ALL
  SELECT 'serials' AS table_name, count(*) AS rows FROM "serials"
  UNION ALL
  SELECT 'shift_report' AS table_name, count(*) AS rows FROM "shift_report"
  UNION ALL
  SELECT 'shifts' AS table_name, count(*) AS rows FROM "shifts"
  UNION ALL
  SELECT 'shifts_money' AS table_name, count(*) AS rows FROM "shifts_money"
  UNION ALL
  SELECT 'shortcut_setup' AS table_name, count(*) AS rows FROM "shortcut_setup"
  UNION ALL
  SELECT 'social_status' AS table_name, count(*) AS rows FROM "social_status"
  UNION ALL
  SELECT 'store_date_serial' AS table_name, count(*) AS rows FROM "store_date_serial"
  UNION ALL
  SELECT 'store_date_serial_ext' AS table_name, count(*) AS rows FROM "store_date_serial_ext"
  UNION ALL
  SELECT 'store_types' AS table_name, count(*) AS rows FROM "store_types"
  UNION ALL
  SELECT 'stores' AS table_name, count(*) AS rows FROM "stores"
  UNION ALL
  SELECT 'system_balance' AS table_name, count(*) AS rows FROM "system_balance"
  UNION ALL
  SELECT 'system_messages' AS table_name, count(*) AS rows FROM "system_messages"
  UNION ALL
  SELECT 'system_parameter' AS table_name, count(*) AS rows FROM "system_parameter"
  UNION ALL
  SELECT 'sysuserperm' AS table_name, count(*) AS rows FROM "sysuserperm"
  UNION ALL
  SELECT 't_db' AS table_name, count(*) AS rows FROM "t_db"
  UNION ALL
  SELECT 'table_columns_specs' AS table_name, count(*) AS rows FROM "table_columns_specs"
  UNION ALL
  SELECT 'table_specs' AS table_name, count(*) AS rows FROM "table_specs"
  UNION ALL
  SELECT 'time_designator_daily' AS table_name, count(*) AS rows FROM "time_designator_daily"
  UNION ALL
  SELECT 'time_sheet_transaction' AS table_name, count(*) AS rows FROM "time_sheet_transaction"
  UNION ALL
  SELECT 'trans_details' AS table_name, count(*) AS rows FROM "trans_details"
  UNION ALL
  SELECT 'trans_items' AS table_name, count(*) AS rows FROM "trans_items"
  UNION ALL
  SELECT 'unique_columns' AS table_name, count(*) AS rows FROM "unique_columns"
  UNION ALL
  SELECT 'update_item_balance' AS table_name, count(*) AS rows FROM "update_item_balance"
  UNION ALL
  SELECT 'updated_items' AS table_name, count(*) AS rows FROM "updated_items"
  UNION ALL
  SELECT 'user_company' AS table_name, count(*) AS rows FROM "user_company"
  UNION ALL
  SELECT 'user_company_store' AS table_name, count(*) AS rows FROM "user_company_store"
  UNION ALL
  SELECT 'vendor' AS table_name, count(*) AS rows FROM "vendor"
  UNION ALL
  SELECT 'vendor_b2b' AS table_name, count(*) AS rows FROM "vendor_b2b"
  UNION ALL
  SELECT 'vendor_open_bal' AS table_name, count(*) AS rows FROM "vendor_open_bal"
  UNION ALL
  SELECT 'vendor_quotation' AS table_name, count(*) AS rows FROM "vendor_quotation"
  UNION ALL
  SELECT 'vendor_quotation_items' AS table_name, count(*) AS rows FROM "vendor_quotation_items"
  UNION ALL
  SELECT 'work_station' AS table_name, count(*) AS rows FROM "work_station"
  UNION ALL
  SELECT 'work_station_company' AS table_name, count(*) AS rows FROM "work_station_company"
  UNION ALL
  SELECT 'working_calender' AS table_name, count(*) AS rows FROM "working_calender"
  UNION ALL
  SELECT 'year_company_vendor' AS table_name, count(*) AS rows FROM "year_company_vendor"
  UNION ALL
  SELECT 'year_customer_company' AS table_name, count(*) AS rows FROM "year_customer_company"
  UNION ALL
  SELECT 'year_item_store_company' AS table_name, count(*) AS rows FROM "year_item_store_company"
  UNION ALL
  SELECT 'yearly_increase_detail' AS table_name, count(*) AS rows FROM "yearly_increase_detail"
  UNION ALL
  SELECT 'yearly_increase_header' AS table_name, count(*) AS rows FROM "yearly_increase_header"
) t ORDER BY table_name;
