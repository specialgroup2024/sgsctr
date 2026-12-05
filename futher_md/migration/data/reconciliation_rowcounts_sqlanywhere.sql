-- Baseline row counts for reconciliation. Run on the SQL Anywhere 9 source.
-- Unquoted upper-case identifiers match the default SQL Anywhere name case.
-- Compare with reconciliation_rowcounts_postgres.sql (run on the target).

SELECT table_name, rows FROM (
  SELECT 'account_autogenerator_case' AS table_name, count(*) AS rows FROM ACCOUNT_AUTOGENERATOR_CASE
  UNION ALL
  SELECT 'account_chart_tree' AS table_name, count(*) AS rows FROM ACCOUNT_CHART_TREE
  UNION ALL
  SELECT 'alico' AS table_name, count(*) AS rows FROM ALICO
  UNION ALL
  SELECT 'allowan_deduc_group' AS table_name, count(*) AS rows FROM ALLOWAN_DEDUC_GROUP
  UNION ALL
  SELECT 'allowan_deduction' AS table_name, count(*) AS rows FROM ALLOWAN_DEDUCTION
  UNION ALL
  SELECT 'allowances_accumulation_detail' AS table_name, count(*) AS rows FROM ALLOWANCES_ACCUMULATION_DETAIL
  UNION ALL
  SELECT 'allowances_accumulation_header' AS table_name, count(*) AS rows FROM ALLOWANCES_ACCUMULATION_HEADER
  UNION ALL
  SELECT 'alternate_item' AS table_name, count(*) AS rows FROM ALTERNATE_ITEM
  UNION ALL
  SELECT 'apsent_dates' AS table_name, count(*) AS rows FROM APSENT_DATES
  UNION ALL
  SELECT 'attendance_sheet' AS table_name, count(*) AS rows FROM ATTENDANCE_SHEET
  UNION ALL
  SELECT 'b2b_settings' AS table_name, count(*) AS rows FROM B2B_SETTINGS
  UNION ALL
  SELECT 'bal_trace' AS table_name, count(*) AS rows FROM BAL_TRACE
  UNION ALL
  SELECT 'balance_adjustment' AS table_name, count(*) AS rows FROM BALANCE_ADJUSTMENT
  UNION ALL
  SELECT 'balance_issue' AS table_name, count(*) AS rows FROM BALANCE_ISSUE
  UNION ALL
  SELECT 'balance_issue_rm' AS table_name, count(*) AS rows FROM BALANCE_ISSUE_RM
  UNION ALL
  SELECT 'balance_issue1' AS table_name, count(*) AS rows FROM BALANCE_ISSUE1
  UNION ALL
  SELECT 'balance_recieve' AS table_name, count(*) AS rows FROM BALANCE_RECIEVE
  UNION ALL
  SELECT 'balance_recieve1' AS table_name, count(*) AS rows FROM BALANCE_RECIEVE1
  UNION ALL
  SELECT 'balance_ret_issue' AS table_name, count(*) AS rows FROM BALANCE_RET_ISSUE
  UNION ALL
  SELECT 'balance_ret_issue1' AS table_name, count(*) AS rows FROM BALANCE_RET_ISSUE1
  UNION ALL
  SELECT 'balance_ret_rec' AS table_name, count(*) AS rows FROM BALANCE_RET_REC
  UNION ALL
  SELECT 'balance_ret_rec1' AS table_name, count(*) AS rows FROM BALANCE_RET_REC1
  UNION ALL
  SELECT 'balance_transf_in' AS table_name, count(*) AS rows FROM BALANCE_TRANSF_IN
  UNION ALL
  SELECT 'balance_transf_out' AS table_name, count(*) AS rows FROM BALANCE_TRANSF_OUT
  UNION ALL
  SELECT 'bank_account_transaction' AS table_name, count(*) AS rows FROM BANK_ACCOUNT_TRANSACTION
  UNION ALL
  SELECT 'bank_account_types' AS table_name, count(*) AS rows FROM BANK_ACCOUNT_TYPES
  UNION ALL
  SELECT 'banks' AS table_name, count(*) AS rows FROM BANKS
  UNION ALL
  SELECT 'benefit' AS table_name, count(*) AS rows FROM BENEFIT
  UNION ALL
  SELECT 'branch_items' AS table_name, count(*) AS rows FROM BRANCH_ITEMS
  UNION ALL
  SELECT 'branch_items_temp' AS table_name, count(*) AS rows FROM BRANCH_ITEMS_TEMP
  UNION ALL
  SELECT 'branches' AS table_name, count(*) AS rows FROM BRANCHES
  UNION ALL
  SELECT 'cause' AS table_name, count(*) AS rows FROM CAUSE
  UNION ALL
  SELECT 'characteristic_def' AS table_name, count(*) AS rows FROM CHARACTERISTIC_DEF
  UNION ALL
  SELECT 'characteristic_def_table' AS table_name, count(*) AS rows FROM CHARACTERISTIC_DEF_TABLE
  UNION ALL
  SELECT 'characteristic_rep_form_h' AS table_name, count(*) AS rows FROM CHARACTERISTIC_REP_FORM_H
  UNION ALL
  SELECT 'characteristic_rep_form_i' AS table_name, count(*) AS rows FROM CHARACTERISTIC_REP_FORM_I
  UNION ALL
  SELECT 'chart_of_accounts' AS table_name, count(*) AS rows FROM CHART_OF_ACCOUNTS
  UNION ALL
  SELECT 'chart_open_bal' AS table_name, count(*) AS rows FROM CHART_OPEN_BAL
  UNION ALL
  SELECT 'choice_dwo' AS table_name, count(*) AS rows FROM CHOICE_DWO
  UNION ALL
  SELECT 'choice_modified_columns' AS table_name, count(*) AS rows FROM CHOICE_MODIFIED_COLUMNS
  UNION ALL
  SELECT 'choice_specs' AS table_name, count(*) AS rows FROM CHOICE_SPECS
  UNION ALL
  SELECT 'choice_types' AS table_name, count(*) AS rows FROM CHOICE_TYPES
  UNION ALL
  SELECT 'claim_detail' AS table_name, count(*) AS rows FROM CLAIM_DETAIL
  UNION ALL
  SELECT 'claim_header' AS table_name, count(*) AS rows FROM CLAIM_HEADER
  UNION ALL
  SELECT 'claim_print_followup' AS table_name, count(*) AS rows FROM CLAIM_PRINT_FOLLOWUP
  UNION ALL
  SELECT 'class' AS table_name, count(*) AS rows FROM CLASS
  UNION ALL
  SELECT 'column_dependencies' AS table_name, count(*) AS rows FROM COLUMN_DEPENDENCIES
  UNION ALL
  SELECT 'com_job' AS table_name, count(*) AS rows FROM COM_JOB
  UNION ALL
  SELECT 'com_medical_ins' AS table_name, count(*) AS rows FROM COM_MEDICAL_INS
  UNION ALL
  SELECT 'comp_holiday_rule_detail' AS table_name, count(*) AS rows FROM COMP_HOLIDAY_RULE_DETAIL
  UNION ALL
  SELECT 'comp_holiday_rule_master' AS table_name, count(*) AS rows FROM COMP_HOLIDAY_RULE_MASTER
  UNION ALL
  SELECT 'company' AS table_name, count(*) AS rows FROM COMPANY
  UNION ALL
  SELECT 'company_account_chart_tree' AS table_name, count(*) AS rows FROM COMPANY_ACCOUNT_CHART_TREE
  UNION ALL
  SELECT 'company_bank_accounts' AS table_name, count(*) AS rows FROM COMPANY_BANK_ACCOUNTS
  UNION ALL
  SELECT 'company_chart_of_account' AS table_name, count(*) AS rows FROM COMPANY_CHART_OF_ACCOUNT
  UNION ALL
  SELECT 'company_cost_centers' AS table_name, count(*) AS rows FROM COMPANY_COST_CENTERS
  UNION ALL
  SELECT 'company_cost_centers_org' AS table_name, count(*) AS rows FROM COMPANY_COST_CENTERS_ORG
  UNION ALL
  SELECT 'company_modules' AS table_name, count(*) AS rows FROM COMPANY_MODULES
  UNION ALL
  SELECT 'company_nature' AS table_name, count(*) AS rows FROM COMPANY_NATURE
  UNION ALL
  SELECT 'company_salesman' AS table_name, count(*) AS rows FROM COMPANY_SALESMAN
  UNION ALL
  SELECT 'company_serials' AS table_name, count(*) AS rows FROM COMPANY_SERIALS
  UNION ALL
  SELECT 'company_stores' AS table_name, count(*) AS rows FROM COMPANY_STORES
  UNION ALL
  SELECT 'company_stores_serials' AS table_name, count(*) AS rows FROM COMPANY_STORES_SERIALS
  UNION ALL
  SELECT 'company_trans_type3' AS table_name, count(*) AS rows FROM COMPANY_TRANS_TYPE3
  UNION ALL
  SELECT 'company_type' AS table_name, count(*) AS rows FROM COMPANY_TYPE
  UNION ALL
  SELECT 'company_vendors' AS table_name, count(*) AS rows FROM COMPANY_VENDORS
  UNION ALL
  SELECT 'contract_detail' AS table_name, count(*) AS rows FROM CONTRACT_DETAIL
  UNION ALL
  SELECT 'contract_master' AS table_name, count(*) AS rows FROM CONTRACT_MASTER
  UNION ALL
  SELECT 'cost_centers' AS table_name, count(*) AS rows FROM COST_CENTERS
  UNION ALL
  SELECT 'country' AS table_name, count(*) AS rows FROM COUNTRY
  UNION ALL
  SELECT 'credit_report' AS table_name, count(*) AS rows FROM CREDIT_REPORT
  UNION ALL
  SELECT 'cst_job_order_detail' AS table_name, count(*) AS rows FROM CST_JOB_ORDER_DETAIL
  UNION ALL
  SELECT 'cst_job_order_header' AS table_name, count(*) AS rows FROM CST_JOB_ORDER_HEADER
  UNION ALL
  SELECT 'cur_detail_table' AS table_name, count(*) AS rows FROM CUR_DETAIL_TABLE
  UNION ALL
  SELECT 'cur_facility_group_discount' AS table_name, count(*) AS rows FROM CUR_FACILITY_GROUP_DISCOUNT
  UNION ALL
  SELECT 'cur_facility_item_discount' AS table_name, count(*) AS rows FROM CUR_FACILITY_ITEM_DISCOUNT
  UNION ALL
  SELECT 'cur_facility_table' AS table_name, count(*) AS rows FROM CUR_FACILITY_TABLE
  UNION ALL
  SELECT 'currency' AS table_name, count(*) AS rows FROM CURRENCY
  UNION ALL
  SELECT 'currency_exchange' AS table_name, count(*) AS rows FROM CURRENCY_EXCHANGE
  UNION ALL
  SELECT 'current_settings' AS table_name, count(*) AS rows FROM CURRENT_SETTINGS
  UNION ALL
  SELECT 'cus_contract' AS table_name, count(*) AS rows FROM CUS_CONTRACT
  UNION ALL
  SELECT 'cus_diseases' AS table_name, count(*) AS rows FROM CUS_DISEASES
  UNION ALL
  SELECT 'customer' AS table_name, count(*) AS rows FROM CUSTOMER
  UNION ALL
  SELECT 'customer_comapny' AS table_name, count(*) AS rows FROM CUSTOMER_COMAPNY
  UNION ALL
  SELECT 'customer_complain_inquire' AS table_name, count(*) AS rows FROM CUSTOMER_COMPLAIN_INQUIRE
  UNION ALL
  SELECT 'customer_ext' AS table_name, count(*) AS rows FROM CUSTOMER_EXT
  UNION ALL
  SELECT 'customer_item_group_discount' AS table_name, count(*) AS rows FROM CUSTOMER_ITEM_GROUP_DISCOUNT
  UNION ALL
  SELECT 'customer_open_bal' AS table_name, count(*) AS rows FROM CUSTOMER_OPEN_BAL
  UNION ALL
  SELECT 'datawindow_character' AS table_name, count(*) AS rows FROM DATAWINDOW_CHARACTER
  UNION ALL
  SELECT 'demand_report_header' AS table_name, count(*) AS rows FROM DEMAND_REPORT_HEADER
  UNION ALL
  SELECT 'demand_report_items' AS table_name, count(*) AS rows FROM DEMAND_REPORT_ITEMS
  UNION ALL
  SELECT 'demand_report_req' AS table_name, count(*) AS rows FROM DEMAND_REPORT_REQ
  UNION ALL
  SELECT 'demand_report_vendors' AS table_name, count(*) AS rows FROM DEMAND_REPORT_VENDORS
  UNION ALL
  SELECT 'diseases' AS table_name, count(*) AS rows FROM DISEASES
  UNION ALL
  SELECT 'drug_interaction_item' AS table_name, count(*) AS rows FROM DRUG_INTERACTION_ITEM
  UNION ALL
  SELECT 'dw_column_specs' AS table_name, count(*) AS rows FROM DW_COLUMN_SPECS
  UNION ALL
  SELECT 'dw_specs' AS table_name, count(*) AS rows FROM DW_SPECS
  UNION ALL
  SELECT 'education_sepc' AS table_name, count(*) AS rows FROM EDUCATION_SEPC
  UNION ALL
  SELECT 'emp_all_ded' AS table_name, count(*) AS rows FROM EMP_ALL_DED
  UNION ALL
  SELECT 'emp_all_ded_edit_value' AS table_name, count(*) AS rows FROM EMP_ALL_DED_EDIT_VALUE
  UNION ALL
  SELECT 'emp_banks' AS table_name, count(*) AS rows FROM EMP_BANKS
  UNION ALL
  SELECT 'emp_benefits' AS table_name, count(*) AS rows FROM EMP_BENEFITS
  UNION ALL
  SELECT 'emp_holiday_balance' AS table_name, count(*) AS rows FROM EMP_HOLIDAY_BALANCE
  UNION ALL
  SELECT 'emp_holiday_ob' AS table_name, count(*) AS rows FROM EMP_HOLIDAY_OB
  UNION ALL
  SELECT 'emp_medical_ins' AS table_name, count(*) AS rows FROM EMP_MEDICAL_INS
  UNION ALL
  SELECT 'emp_temp_table2' AS table_name, count(*) AS rows FROM EMP_TEMP_TABLE2
  UNION ALL
  SELECT 'emp_working_calender' AS table_name, count(*) AS rows FROM EMP_WORKING_CALENDER
  UNION ALL
  SELECT 'employee' AS table_name, count(*) AS rows FROM EMPLOYEE
  UNION ALL
  SELECT 'equation_in_parameters' AS table_name, count(*) AS rows FROM EQUATION_IN_PARAMETERS
  UNION ALL
  SELECT 'equation_setup' AS table_name, count(*) AS rows FROM EQUATION_SETUP
  UNION ALL
  SELECT 'equation_setup_journal' AS table_name, count(*) AS rows FROM EQUATION_SETUP_JOURNAL
  UNION ALL
  SELECT 'fa_asset_card' AS table_name, count(*) AS rows FROM FA_ASSET_CARD
  UNION ALL
  SELECT 'fa_asset_class' AS table_name, count(*) AS rows FROM FA_ASSET_CLASS
  UNION ALL
  SELECT 'fa_asset_serials' AS table_name, count(*) AS rows FROM FA_ASSET_SERIALS
  UNION ALL
  SELECT 'fa_asset_setup' AS table_name, count(*) AS rows FROM FA_ASSET_SETUP
  UNION ALL
  SELECT 'fa_asset_trans_detail' AS table_name, count(*) AS rows FROM FA_ASSET_TRANS_DETAIL
  UNION ALL
  SELECT 'fa_asset_trans_header' AS table_name, count(*) AS rows FROM FA_ASSET_TRANS_HEADER
  UNION ALL
  SELECT 'fa_dep_journal_voucher_detail' AS table_name, count(*) AS rows FROM FA_DEP_JOURNAL_VOUCHER_DETAIL
  UNION ALL
  SELECT 'fiat_table' AS table_name, count(*) AS rows FROM FIAT_TABLE
  UNION ALL
  SELECT 'financial_claim_setup' AS table_name, count(*) AS rows FROM FINANCIAL_CLAIM_SETUP
  UNION ALL
  SELECT 'foad' AS table_name, count(*) AS rows FROM FOAD
  UNION ALL
  SELECT 'food' AS table_name, count(*) AS rows FROM FOOD
  UNION ALL
  SELECT 'food_drug_interaction' AS table_name, count(*) AS rows FROM FOOD_DRUG_INTERACTION
  UNION ALL
  SELECT 'future_menus' AS table_name, count(*) AS rows FROM FUTURE_MENUS
  UNION ALL
  SELECT 'general_rule' AS table_name, count(*) AS rows FROM GENERAL_RULE
  UNION ALL
  SELECT 'gifts_and_bonus' AS table_name, count(*) AS rows FROM GIFTS_AND_BONUS
  UNION ALL
  SELECT 'gl_balance_sheet_calc' AS table_name, count(*) AS rows FROM GL_BALANCE_SHEET_CALC
  UNION ALL
  SELECT 'gl_balance_sheet_setup' AS table_name, count(*) AS rows FROM GL_BALANCE_SHEET_SETUP
  UNION ALL
  SELECT 'gl_balance_sheet_setup_detail' AS table_name, count(*) AS rows FROM GL_BALANCE_SHEET_SETUP_DETAIL
  UNION ALL
  SELECT 'gl_bank_detail_summary' AS table_name, count(*) AS rows FROM GL_BANK_DETAIL_SUMMARY
  UNION ALL
  SELECT 'gl_budget' AS table_name, count(*) AS rows FROM GL_BUDGET
  UNION ALL
  SELECT 'gl_cost_center_detail' AS table_name, count(*) AS rows FROM GL_COST_CENTER_DETAIL
  UNION ALL
  SELECT 'gl_cost_center_summery' AS table_name, count(*) AS rows FROM GL_COST_CENTER_SUMMERY
  UNION ALL
  SELECT 'gl_integeration_accounts' AS table_name, count(*) AS rows FROM GL_INTEGERATION_ACCOUNTS
  UNION ALL
  SELECT 'gl_journal_voucher_detail' AS table_name, count(*) AS rows FROM GL_JOURNAL_VOUCHER_DETAIL
  UNION ALL
  SELECT 'gl_journal_voucher_header' AS table_name, count(*) AS rows FROM GL_JOURNAL_VOUCHER_HEADER
  UNION ALL
  SELECT 'gl_jv_summery' AS table_name, count(*) AS rows FROM GL_JV_SUMMERY
  UNION ALL
  SELECT 'gl_label' AS table_name, count(*) AS rows FROM GL_LABEL
  UNION ALL
  SELECT 'gl_notes_modifications' AS table_name, count(*) AS rows FROM GL_NOTES_MODIFICATIONS
  UNION ALL
  SELECT 'gl_papaer' AS table_name, count(*) AS rows FROM GL_PAPAER
  UNION ALL
  SELECT 'gl_paper_collection_detail' AS table_name, count(*) AS rows FROM GL_PAPER_COLLECTION_DETAIL
  UNION ALL
  SELECT 'gl_paper_collection_header' AS table_name, count(*) AS rows FROM GL_PAPER_COLLECTION_HEADER
  UNION ALL
  SELECT 'gl_period' AS table_name, count(*) AS rows FROM GL_PERIOD
  UNION ALL
  SELECT 'gl_voucher_detail_dist' AS table_name, count(*) AS rows FROM GL_VOUCHER_DETAIL_DIST
  UNION ALL
  SELECT 'group_customer_price' AS table_name, count(*) AS rows FROM GROUP_CUSTOMER_PRICE
  UNION ALL
  SELECT 'hire_type' AS table_name, count(*) AS rows FROM HIRE_TYPE
  UNION ALL
  SELECT 'holiday' AS table_name, count(*) AS rows FROM HOLIDAY
  UNION ALL
  SELECT 'industry' AS table_name, count(*) AS rows FROM INDUSTRY
  UNION ALL
  SELECT 'ins_off_table' AS table_name, count(*) AS rows FROM INS_OFF_TABLE
  UNION ALL
  SELECT 'insurance_tax' AS table_name, count(*) AS rows FROM INSURANCE_TAX
  UNION ALL
  SELECT 'ip_settings' AS table_name, count(*) AS rows FROM IP_SETTINGS
  UNION ALL
  SELECT 'isc_exp_from_transaction' AS table_name, count(*) AS rows FROM ISC_EXP_FROM_TRANSACTION
  UNION ALL
  SELECT 'isc_from_transaction' AS table_name, count(*) AS rows FROM ISC_FROM_TRANSACTION
  UNION ALL
  SELECT 'iss_header_print_followup' AS table_name, count(*) AS rows FROM ISS_HEADER_PRINT_FOLLOWUP
  UNION ALL
  SELECT 'issue_trans_header' AS table_name, count(*) AS rows FROM ISSUE_TRANS_HEADER
  UNION ALL
  SELECT 'issue_trans_header_ext' AS table_name, count(*) AS rows FROM ISSUE_TRANS_HEADER_EXT
  UNION ALL
  SELECT 'issue_trans_items_ext' AS table_name, count(*) AS rows FROM ISSUE_TRANS_ITEMS_EXT
  UNION ALL
  SELECT 'issue_transaction_items' AS table_name, count(*) AS rows FROM ISSUE_TRANSACTION_ITEMS
  UNION ALL
  SELECT 'issue_types' AS table_name, count(*) AS rows FROM ISSUE_TYPES
  UNION ALL
  SELECT 'item_bouns_detail' AS table_name, count(*) AS rows FROM ITEM_BOUNS_DETAIL
  UNION ALL
  SELECT 'item_bouns_header' AS table_name, count(*) AS rows FROM ITEM_BOUNS_HEADER
  UNION ALL
  SELECT 'item_category' AS table_name, count(*) AS rows FROM ITEM_CATEGORY
  UNION ALL
  SELECT 'item_chek_qty' AS table_name, count(*) AS rows FROM ITEM_CHEK_QTY
  UNION ALL
  SELECT 'item_color' AS table_name, count(*) AS rows FROM ITEM_COLOR
  UNION ALL
  SELECT 'item_company' AS table_name, count(*) AS rows FROM ITEM_COMPANY
  UNION ALL
  SELECT 'item_company_customer_price' AS table_name, count(*) AS rows FROM ITEM_COMPANY_CUSTOMER_PRICE
  UNION ALL
  SELECT 'item_company_price' AS table_name, count(*) AS rows FROM ITEM_COMPANY_PRICE
  UNION ALL
  SELECT 'item_company_store_price' AS table_name, count(*) AS rows FROM ITEM_COMPANY_STORE_PRICE
  UNION ALL
  SELECT 'item_company_vendor' AS table_name, count(*) AS rows FROM ITEM_COMPANY_VENDOR
  UNION ALL
  SELECT 'item_company_vendor_1' AS table_name, count(*) AS rows FROM ITEM_COMPANY_VENDOR_1
  UNION ALL
  SELECT 'item_company_vendor_price' AS table_name, count(*) AS rows FROM ITEM_COMPANY_VENDOR_PRICE
  UNION ALL
  SELECT 'item_cus_issue_hist' AS table_name, count(*) AS rows FROM ITEM_CUS_ISSUE_HIST
  UNION ALL
  SELECT 'item_customer' AS table_name, count(*) AS rows FROM ITEM_CUSTOMER
  UNION ALL
  SELECT 'item_errors_from_issue_and_ratr' AS table_name, count(*) AS rows FROM ITEM_ERRORS_FROM_ISSUE_AND_RATR
  UNION ALL
  SELECT 'item_exp_errors_from_issue_and_ratr' AS table_name, count(*) AS rows FROM ITEM_EXP_ERRORS_FROM_ISSUE_AND_RATR
  UNION ALL
  SELECT 'item_gender' AS table_name, count(*) AS rows FROM ITEM_GENDER
  UNION ALL
  SELECT 'item_groups' AS table_name, count(*) AS rows FROM ITEM_GROUPS
  UNION ALL
  SELECT 'item_lacks' AS table_name, count(*) AS rows FROM ITEM_LACKS
  UNION ALL
  SELECT 'item_lacks_local' AS table_name, count(*) AS rows FROM ITEM_LACKS_LOCAL
  UNION ALL
  SELECT 'item_master' AS table_name, count(*) AS rows FROM ITEM_MASTER
  UNION ALL
  SELECT 'item_matched' AS table_name, count(*) AS rows FROM ITEM_MATCHED
  UNION ALL
  SELECT 'item_model' AS table_name, count(*) AS rows FROM ITEM_MODEL
  UNION ALL
  SELECT 'item_nature' AS table_name, count(*) AS rows FROM ITEM_NATURE
  UNION ALL
  SELECT 'item_new' AS table_name, count(*) AS rows FROM ITEM_NEW
  UNION ALL
  SELECT 'item_purchase_hist' AS table_name, count(*) AS rows FROM ITEM_PURCHASE_HIST
  UNION ALL
  SELECT 'item_rfq' AS table_name, count(*) AS rows FROM ITEM_RFQ
  UNION ALL
  SELECT 'item_season' AS table_name, count(*) AS rows FROM ITEM_SEASON
  UNION ALL
  SELECT 'item_size' AS table_name, count(*) AS rows FROM ITEM_SIZE
  UNION ALL
  SELECT 'item_store_comp_ven_followup' AS table_name, count(*) AS rows FROM ITEM_STORE_COMP_VEN_FOLLOWUP
  UNION ALL
  SELECT 'item_store_company' AS table_name, count(*) AS rows FROM ITEM_STORE_COMPANY
  UNION ALL
  SELECT 'item_store_company_expiry' AS table_name, count(*) AS rows FROM ITEM_STORE_COMPANY_EXPIRY
  UNION ALL
  SELECT 'item_store_open_bal' AS table_name, count(*) AS rows FROM ITEM_STORE_OPEN_BAL
  UNION ALL
  SELECT 'item_store_open_bal_detail' AS table_name, count(*) AS rows FROM ITEM_STORE_OPEN_BAL_DETAIL
  UNION ALL
  SELECT 'item_type' AS table_name, count(*) AS rows FROM ITEM_TYPE
  UNION ALL
  SELECT 'item_unit' AS table_name, count(*) AS rows FROM ITEM_UNIT
  UNION ALL
  SELECT 'item_units_conversion' AS table_name, count(*) AS rows FROM ITEM_UNITS_CONVERSION
  UNION ALL
  SELECT 'item_vendor_dowload' AS table_name, count(*) AS rows FROM ITEM_VENDOR_DOWLOAD
  UNION ALL
  SELECT 'item_vendor_dowload_temp' AS table_name, count(*) AS rows FROM ITEM_VENDOR_DOWLOAD_TEMP
  UNION ALL
  SELECT 'job_title' AS table_name, count(*) AS rows FROM JOB_TITLE
  UNION ALL
  SELECT 'language' AS table_name, count(*) AS rows FROM LANGUAGE
  UNION ALL
  SELECT 'last_shift' AS table_name, count(*) AS rows FROM LAST_SHIFT
  UNION ALL
  SELECT 'licenses_modules' AS table_name, count(*) AS rows FROM LICENSES_MODULES
  UNION ALL
  SELECT 'livels_codes' AS table_name, count(*) AS rows FROM LIVELS_CODES
  UNION ALL
  SELECT 'lupdate' AS table_name, count(*) AS rows FROM LUPDATE
  UNION ALL
  SELECT 'manual_in_out' AS table_name, count(*) AS rows FROM MANUAL_IN_OUT
  UNION ALL
  SELECT 'manufactures' AS table_name, count(*) AS rows FROM MANUFACTURES
  UNION ALL
  SELECT 'matrix_setup' AS table_name, count(*) AS rows FROM MATRIX_SETUP
  UNION ALL
  SELECT 'medical_ins_tree' AS table_name, count(*) AS rows FROM MEDICAL_INS_TREE
  UNION ALL
  SELECT 'menus_tabes' AS table_name, count(*) AS rows FROM MENUS_TABES
  UNION ALL
  SELECT 'module_lang_tran_type_1' AS table_name, count(*) AS rows FROM MODULE_LANG_TRAN_TYPE_1
  UNION ALL
  SELECT 'module_lang_tran_type_2' AS table_name, count(*) AS rows FROM MODULE_LANG_TRAN_TYPE_2
  UNION ALL
  SELECT 'module_language' AS table_name, count(*) AS rows FROM MODULE_LANGUAGE
  UNION ALL
  SELECT 'module_transactions' AS table_name, count(*) AS rows FROM MODULE_TRANSACTIONS
  UNION ALL
  SELECT 'module_transactions_gl_account' AS table_name, count(*) AS rows FROM MODULE_TRANSACTIONS_GL_ACCOUNT
  UNION ALL
  SELECT 'modules' AS table_name, count(*) AS rows FROM MODULES
  UNION ALL
  SELECT 'nationality' AS table_name, count(*) AS rows FROM NATIONALITY
  UNION ALL
  SELECT 'newcodes' AS table_name, count(*) AS rows FROM NEWCODES
  UNION ALL
  SELECT 'open_bal_item_company' AS table_name, count(*) AS rows FROM OPEN_BAL_ITEM_COMPANY
  UNION ALL
  SELECT 'order_lines_table' AS table_name, count(*) AS rows FROM ORDER_LINES_TABLE
  UNION ALL
  SELECT 'orders_header_tabel' AS table_name, count(*) AS rows FROM ORDERS_HEADER_TABEL
  UNION ALL
  SELECT 'orders_quantity_table' AS table_name, count(*) AS rows FROM ORDERS_QUANTITY_TABLE
  UNION ALL
  SELECT 'organization_chart' AS table_name, count(*) AS rows FROM ORGANIZATION_CHART
  UNION ALL
  SELECT 'organize_follow_up_transfers' AS table_name, count(*) AS rows FROM ORGANIZE_FOLLOW_UP_TRANSFERS
  UNION ALL
  SELECT 'organize_prepare_claim' AS table_name, count(*) AS rows FROM ORGANIZE_PREPARE_CLAIM
  UNION ALL
  SELECT 'pay_slip_calc' AS table_name, count(*) AS rows FROM PAY_SLIP_CALC
  UNION ALL
  SELECT 'pay_slip_setup' AS table_name, count(*) AS rows FROM PAY_SLIP_SETUP
  UNION ALL
  SELECT 'payroll_jv_acc_header_setup' AS table_name, count(*) AS rows FROM PAYROLL_JV_ACC_HEADER_SETUP
  UNION ALL
  SELECT 'payroll_jv_acc_lines_setup' AS table_name, count(*) AS rows FROM PAYROLL_JV_ACC_LINES_SETUP
  UNION ALL
  SELECT 'payslip_calc_month' AS table_name, count(*) AS rows FROM PAYSLIP_CALC_MONTH
  UNION ALL
  SELECT 'payslip_monthly' AS table_name, count(*) AS rows FROM PAYSLIP_MONTHLY
  UNION ALL
  SELECT 'payslip_monthly_copy' AS table_name, count(*) AS rows FROM PAYSLIP_MONTHLY_COPY
  UNION ALL
  SELECT 'payslip_report_temp_table' AS table_name, count(*) AS rows FROM PAYSLIP_REPORT_TEMP_TABLE
  UNION ALL
  SELECT 'payslip_sheet_setup' AS table_name, count(*) AS rows FROM PAYSLIP_SHEET_SETUP
  UNION ALL
  SELECT 'pbcatcol' AS table_name, count(*) AS rows FROM PBCATCOL
  UNION ALL
  SELECT 'pbcatedt' AS table_name, count(*) AS rows FROM PBCATEDT
  UNION ALL
  SELECT 'pbcatfmt' AS table_name, count(*) AS rows FROM PBCATFMT
  UNION ALL
  SELECT 'pbcatvld' AS table_name, count(*) AS rows FROM PBCATVLD
  UNION ALL
  SELECT 'prepare_claim' AS table_name, count(*) AS rows FROM PREPARE_CLAIM
  UNION ALL
  SELECT 'price_type' AS table_name, count(*) AS rows FROM PRICE_TYPE
  UNION ALL
  SELECT 'print_foter_txt' AS table_name, count(*) AS rows FROM PRINT_FOTER_TXT
  UNION ALL
  SELECT 'promotion' AS table_name, count(*) AS rows FROM PROMOTION
  UNION ALL
  SELECT 'promotion_groub_detail' AS table_name, count(*) AS rows FROM PROMOTION_GROUB_DETAIL
  UNION ALL
  SELECT 'promotion_header' AS table_name, count(*) AS rows FROM PROMOTION_HEADER
  UNION ALL
  SELECT 'promotion_items_detail' AS table_name, count(*) AS rows FROM PROMOTION_ITEMS_DETAIL
  UNION ALL
  SELECT 'promotion_temp' AS table_name, count(*) AS rows FROM PROMOTION_TEMP
  UNION ALL
  SELECT 'purchase_order_header' AS table_name, count(*) AS rows FROM PURCHASE_ORDER_HEADER
  UNION ALL
  SELECT 'purchase_order_items' AS table_name, count(*) AS rows FROM PURCHASE_ORDER_ITEMS
  UNION ALL
  SELECT 'purchase_order_send' AS table_name, count(*) AS rows FROM PURCHASE_ORDER_SEND
  UNION ALL
  SELECT 'purchase_order_store_items' AS table_name, count(*) AS rows FROM PURCHASE_ORDER_STORE_ITEMS
  UNION ALL
  SELECT 'quta' AS table_name, count(*) AS rows FROM QUTA
  UNION ALL
  SELECT 'ratr_transaction_header' AS table_name, count(*) AS rows FROM RATR_TRANSACTION_HEADER
  UNION ALL
  SELECT 'ratr_transaction_header_cost' AS table_name, count(*) AS rows FROM RATR_TRANSACTION_HEADER_COST
  UNION ALL
  SELECT 'ratr_transaction_header_po' AS table_name, count(*) AS rows FROM RATR_TRANSACTION_HEADER_PO
  UNION ALL
  SELECT 'ratr_transaction_header_temp' AS table_name, count(*) AS rows FROM RATR_TRANSACTION_HEADER_TEMP
  UNION ALL
  SELECT 'ratr_transaction_items' AS table_name, count(*) AS rows FROM RATR_TRANSACTION_ITEMS
  UNION ALL
  SELECT 'ratr_transaction_items_temp' AS table_name, count(*) AS rows FROM RATR_TRANSACTION_ITEMS_TEMP
  UNION ALL
  SELECT 'reference_for_transfer_between_branches' AS table_name, count(*) AS rows FROM REFERENCE_FOR_TRANSFER_BETWEEN_BRANCHES
  UNION ALL
  SELECT 'repeated_transaction' AS table_name, count(*) AS rows FROM REPEATED_TRANSACTION
  UNION ALL
  SELECT 'replacement_item' AS table_name, count(*) AS rows FROM REPLACEMENT_ITEM
  UNION ALL
  SELECT 'request_for_quotation' AS table_name, count(*) AS rows FROM REQUEST_FOR_QUOTATION
  UNION ALL
  SELECT 'requisition_header' AS table_name, count(*) AS rows FROM REQUISITION_HEADER
  UNION ALL
  SELECT 'requisition_items' AS table_name, count(*) AS rows FROM REQUISITION_ITEMS
  UNION ALL
  SELECT 'salary_time_effect' AS table_name, count(*) AS rows FROM SALARY_TIME_EFFECT
  UNION ALL
  SELECT 'salary_transaction_detail' AS table_name, count(*) AS rows FROM SALARY_TRANSACTION_DETAIL
  UNION ALL
  SELECT 'salary_transaction_header' AS table_name, count(*) AS rows FROM SALARY_TRANSACTION_HEADER
  UNION ALL
  SELECT 'sales_order_followup' AS table_name, count(*) AS rows FROM SALES_ORDER_FOLLOWUP
  UNION ALL
  SELECT 'sales_order_header' AS table_name, count(*) AS rows FROM SALES_ORDER_HEADER
  UNION ALL
  SELECT 'sales_order_items' AS table_name, count(*) AS rows FROM SALES_ORDER_ITEMS
  UNION ALL
  SELECT 'sales_tax_transaction' AS table_name, count(*) AS rows FROM SALES_TAX_TRANSACTION
  UNION ALL
  SELECT 'salesman' AS table_name, count(*) AS rows FROM SALESMAN
  UNION ALL
  SELECT 'script_status' AS table_name, count(*) AS rows FROM SCRIPT_STATUS
  UNION ALL
  SELECT 'sectors' AS table_name, count(*) AS rows FROM SECTORS
  UNION ALL
  SELECT 'security_groupings' AS table_name, count(*) AS rows FROM SECURITY_GROUPINGS
  UNION ALL
  SELECT 'security_info' AS table_name, count(*) AS rows FROM SECURITY_INFO
  UNION ALL
  SELECT 'security_template' AS table_name, count(*) AS rows FROM SECURITY_TEMPLATE
  UNION ALL
  SELECT 'security_users' AS table_name, count(*) AS rows FROM SECURITY_USERS
  UNION ALL
  SELECT 'serials' AS table_name, count(*) AS rows FROM SERIALS
  UNION ALL
  SELECT 'shift_report' AS table_name, count(*) AS rows FROM SHIFT_REPORT
  UNION ALL
  SELECT 'shifts' AS table_name, count(*) AS rows FROM SHIFTS
  UNION ALL
  SELECT 'shifts_money' AS table_name, count(*) AS rows FROM SHIFTS_MONEY
  UNION ALL
  SELECT 'shortcut_setup' AS table_name, count(*) AS rows FROM SHORTCUT_SETUP
  UNION ALL
  SELECT 'social_status' AS table_name, count(*) AS rows FROM SOCIAL_STATUS
  UNION ALL
  SELECT 'store_date_serial' AS table_name, count(*) AS rows FROM STORE_DATE_SERIAL
  UNION ALL
  SELECT 'store_date_serial_ext' AS table_name, count(*) AS rows FROM STORE_DATE_SERIAL_EXT
  UNION ALL
  SELECT 'store_types' AS table_name, count(*) AS rows FROM STORE_TYPES
  UNION ALL
  SELECT 'stores' AS table_name, count(*) AS rows FROM STORES
  UNION ALL
  SELECT 'system_balance' AS table_name, count(*) AS rows FROM SYSTEM_BALANCE
  UNION ALL
  SELECT 'system_messages' AS table_name, count(*) AS rows FROM SYSTEM_MESSAGES
  UNION ALL
  SELECT 'system_parameter' AS table_name, count(*) AS rows FROM SYSTEM_PARAMETER
  UNION ALL
  SELECT 'sysuserperm' AS table_name, count(*) AS rows FROM SYSUSERPERM
  UNION ALL
  SELECT 't_db' AS table_name, count(*) AS rows FROM T_DB
  UNION ALL
  SELECT 'table_columns_specs' AS table_name, count(*) AS rows FROM TABLE_COLUMNS_SPECS
  UNION ALL
  SELECT 'table_specs' AS table_name, count(*) AS rows FROM TABLE_SPECS
  UNION ALL
  SELECT 'time_designator_daily' AS table_name, count(*) AS rows FROM TIME_DESIGNATOR_DAILY
  UNION ALL
  SELECT 'time_sheet_transaction' AS table_name, count(*) AS rows FROM TIME_SHEET_TRANSACTION
  UNION ALL
  SELECT 'trans_details' AS table_name, count(*) AS rows FROM TRANS_DETAILS
  UNION ALL
  SELECT 'trans_items' AS table_name, count(*) AS rows FROM TRANS_ITEMS
  UNION ALL
  SELECT 'unique_columns' AS table_name, count(*) AS rows FROM UNIQUE_COLUMNS
  UNION ALL
  SELECT 'update_item_balance' AS table_name, count(*) AS rows FROM UPDATE_ITEM_BALANCE
  UNION ALL
  SELECT 'updated_items' AS table_name, count(*) AS rows FROM UPDATED_ITEMS
  UNION ALL
  SELECT 'user_company' AS table_name, count(*) AS rows FROM USER_COMPANY
  UNION ALL
  SELECT 'user_company_store' AS table_name, count(*) AS rows FROM USER_COMPANY_STORE
  UNION ALL
  SELECT 'vendor' AS table_name, count(*) AS rows FROM VENDOR
  UNION ALL
  SELECT 'vendor_b2b' AS table_name, count(*) AS rows FROM VENDOR_B2B
  UNION ALL
  SELECT 'vendor_open_bal' AS table_name, count(*) AS rows FROM VENDOR_OPEN_BAL
  UNION ALL
  SELECT 'vendor_quotation' AS table_name, count(*) AS rows FROM VENDOR_QUOTATION
  UNION ALL
  SELECT 'vendor_quotation_items' AS table_name, count(*) AS rows FROM VENDOR_QUOTATION_ITEMS
  UNION ALL
  SELECT 'work_station' AS table_name, count(*) AS rows FROM WORK_STATION
  UNION ALL
  SELECT 'work_station_company' AS table_name, count(*) AS rows FROM WORK_STATION_COMPANY
  UNION ALL
  SELECT 'working_calender' AS table_name, count(*) AS rows FROM WORKING_CALENDER
  UNION ALL
  SELECT 'year_company_vendor' AS table_name, count(*) AS rows FROM YEAR_COMPANY_VENDOR
  UNION ALL
  SELECT 'year_customer_company' AS table_name, count(*) AS rows FROM YEAR_CUSTOMER_COMPANY
  UNION ALL
  SELECT 'year_item_store_company' AS table_name, count(*) AS rows FROM YEAR_ITEM_STORE_COMPANY
  UNION ALL
  SELECT 'yearly_increase_detail' AS table_name, count(*) AS rows FROM YEARLY_INCREASE_DETAIL
  UNION ALL
  SELECT 'yearly_increase_header' AS table_name, count(*) AS rows FROM YEARLY_INCREASE_HEADER
) t ORDER BY table_name;
