-- PostgreSQL draft DDL generated from recovered SQL Anywhere schema
-- Source : D:\mam\export\schema.csv (4,997 columns), schema_foreign_keys.csv (473 FKs)
-- Status : DRAFT. Review defaults, nullability and key generation before production use.
-- Notes  : defaults are emitted only when they are plain literals; other defaults were dropped.
--          CHAR(n) is kept for padding-compatible behaviour; review after app testing.

BEGIN;

-- account_autogenerator_case (8 columns)
CREATE TABLE account_autogenerator_case (
    com_code char(3) NOT NULL,
    mod_module_id char(10) NOT NULL,
    mtt_trans_type_1 char(2) NOT NULL,
    mtt_trans_type_2 char(2) NOT NULL,
    gia_serial integer NOT NULL,
    case_name varchar(30) NOT NULL,
    case_multirow char(1),
    case_chrtserial_start_from_mtgl char(1),
    CONSTRAINT pk_account_autogenerator_case PRIMARY KEY (com_code, mod_module_id, mtt_trans_type_1, mtt_trans_type_2, gia_serial)
);

-- account_chart_tree (22 columns)
CREATE TABLE account_chart_tree (
    tree_code_l1 char(3) NOT NULL,
    tree_code_l2 char(3) NOT NULL,
    tree_code_l3 char(3) NOT NULL,
    tree_code_l4 char(3) NOT NULL,
    tree_code_l5 char(3) NOT NULL,
    tree_code_l6 char(3) NOT NULL,
    parent_tree_code_l1 char(3),
    parent_tree_code_l2 char(3),
    parent_tree_code_l3 char(3),
    parent_tree_code_l4 char(3),
    parent_tree_code_l5 char(3),
    parent_tree_code_l6 char(3),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    mlv_name_l1 varchar(60) NOT NULL,
    mlv_name_l2 varchar(60),
    mlv_children double precision NOT NULL,
    mlv_user_code char(20),
    mlv_remarks varchar(100),
    used_flag char(1),
    CONSTRAINT pk_account_chart_tree PRIMARY KEY (tree_code_l1, tree_code_l2, tree_code_l3, tree_code_l4, tree_code_l5, tree_code_l6)
);

-- alico (7 columns)
CREATE TABLE alico (
    sto_code char(3),
    cus_serial double precision,
    car_number varchar(20),
    trans_date date,
    trans_no double precision,
    fisical_year char(11),
    iss_phone char(15)
);

-- allowan_deduc_group (7 columns)
CREATE TABLE allowan_deduc_group (
    adg_code char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    adg_name_l1 varchar(60) NOT NULL,
    adg_name_l2 varchar(60),
    CONSTRAINT pk_allowan_deduc_group PRIMARY KEY (adg_code)
);

-- allowan_deduction (21 columns)
CREATE TABLE allowan_deduction (
    com_code char(3) NOT NULL,
    adg_code char(3) NOT NULL,
    ad_code char(3) NOT NULL,
    chrt_serial double precision,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    ad_name_l1 varchar(60) NOT NULL,
    ad_name_l2 varchar(60),
    ad_treatment_type char(1),
    ad_year_exempt_limit numeric(15,5),
    ad_account_code varchar(30),
    ad_payslip_flag char(1),
    ad_allown_involve char(1),
    ad_sikness_involve char(1),
    ad_absence_involve char(1),
    ad_penality_involve char(1),
    ad_overtime_involve char(1),
    ad_taxable char(1),
    ad_sign numeric(2) DEFAULT 0.0,
    CONSTRAINT pk_allowan_deduction PRIMARY KEY (com_code, adg_code, ad_code)
);

-- allowances_accumulation_detail (9 columns)
CREATE TABLE allowances_accumulation_detail (
    com_code char(3) NOT NULL,
    adg_code char(3) NOT NULL,
    ad_code char(3) NOT NULL,
    aah_serial double precision NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    aad_max_value numeric(8,2),
    CONSTRAINT pk_allowances_accumulation_detail PRIMARY KEY (com_code, adg_code, ad_code, aah_serial)
);

-- allowances_accumulation_header (14 columns)
CREATE TABLE allowances_accumulation_header (
    aah_serial double precision NOT NULL,
    aah_date timestamp NOT NULL,
    org_code_l1 char(3),
    org_code_l2 char(3),
    org_code_l3 char(3),
    org_code_l4 char(3),
    org_code_l5 char(3),
    org_code_l6 char(3),
    com_code char(3),
    em_code char(6),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_allowances_accumulation_header PRIMARY KEY (aah_serial)
);

-- alternate_item (8 columns)
CREATE TABLE alternate_item (
    itm_base_serial double precision NOT NULL,
    itm_alternate_serial double precision NOT NULL,
    iti_remarks varchar(100),
    ali_reverse_flag char(1) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_alternate_item PRIMARY KEY (itm_base_serial, itm_alternate_serial)
);

-- apsent_dates (3 columns)
CREATE TABLE apsent_dates (
    com_code char(3) NOT NULL,
    emp_code char(6) NOT NULL,
    apsent_date date NOT NULL,
    CONSTRAINT pk_apsent_dates PRIMARY KEY (com_code, emp_code, apsent_date)
);

-- attendance_sheet (19 columns)
CREATE TABLE attendance_sheet (
    com_code char(3) NOT NULL,
    em_code char(6) NOT NULL,
    c_code char(3),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    as_time_in_out timestamp NOT NULL,
    as_in_out_flag char(1),
    as_confirm_flag char(1),
    as_add_flag char(1),
    as_day_type char(1),
    as_alter_day timestamp,
    as_over_time char(1),
    as_start_time time,
    as_end_time time,
    as_notes varchar(100),
    as_in_margen decimal(5,3),
    as_out_margen decimal(5,3),
    CONSTRAINT pk_attendance_sheet PRIMARY KEY (com_code, em_code, as_time_in_out)
);

-- b2b_settings (2 columns)
CREATE TABLE b2b_settings (
    id double precision NOT NULL,
    branch varchar(255) NOT NULL,
    CONSTRAINT pk_b2b_settings PRIMARY KEY (id)
);

-- bal_trace (12 columns)
CREATE TABLE bal_trace (
    com_code char(3),
    sto_code char(3),
    itm_serial double precision,
    exp_date date,
    expiry_date_flag char(1),
    itt_code char(3),
    table_name varchar(30),
    old_balance numeric(15,5),
    new_balance numeric(15,5),
    sec_update_uid varchar(10),
    sec_update_date timestamp,
    event char(1)
);

-- balance_adjustment (18 columns)
CREATE TABLE balance_adjustment (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    ba_fiscal_year char(11) NOT NULL,
    ba_month smallint NOT NULL,
    ba_module_id char(10) NOT NULL,
    ba_trans_type2 char(2) NOT NULL,
    st_counter integer,
    st_qty numeric(20,5),
    st_sales_value numeric(20,5),
    st_cost_value numeric(20,5),
    st_open_balance numeric(20,5),
    calendar_year numeric(4),
    calendar_month numeric(2),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_balance_adjustment PRIMARY KEY (com_code, sto_code, itm_serial, ba_fiscal_year, ba_month, ba_module_id, ba_trans_type2)
);

-- balance_issue (18 columns)
CREATE TABLE balance_issue (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    bi_fiscal_year char(11) NOT NULL,
    bi_month smallint NOT NULL,
    bi_module_id char(10) NOT NULL,
    bi_trans_type2 char(2) NOT NULL,
    st_counter integer,
    st_qty numeric(20,5),
    st_sales_value numeric(20,5),
    st_cost_value numeric(20,5),
    st_open_balance numeric(20,5),
    calendar_year numeric(4),
    calendar_month numeric(2),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_balance_issue PRIMARY KEY (com_code, sto_code, itm_serial, bi_fiscal_year, bi_month, bi_module_id, bi_trans_type2)
);

-- balance_issue_rm (18 columns)
CREATE TABLE balance_issue_rm (
    com_code char(3) NOT NULL,
    brm_fiscal_year char(11) NOT NULL,
    brm_module_id char(10) NOT NULL,
    brm_trans_type2 char(2) NOT NULL,
    sto_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    brm_month smallint NOT NULL,
    st_counter integer,
    st_qty numeric(20,5),
    st_sales_value numeric(20,5),
    st_cost_value numeric(20,5),
    st_open_balance numeric(20,5),
    calendar_year numeric(4),
    calendar_month numeric(2),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_balance_issue_rm PRIMARY KEY (com_code, brm_fiscal_year, brm_module_id, brm_trans_type2, sto_code, itm_serial, brm_month)
);

-- balance_issue1 (21 columns)
CREATE TABLE balance_issue1 (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    bi_fiscal_year char(11) NOT NULL,
    bi_month smallint NOT NULL,
    bi_module_id char(10) NOT NULL,
    bi_trans_type2 char(2) NOT NULL,
    calendar_year numeric(4),
    calendar_month numeric(2),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    st_sales_tax numeric(15,5),
    st_tax_value numeric(15,5),
    st_extra_tax1 numeric(15,5),
    st_extra_tax2 numeric(15,5),
    st_disc_on_item numeric(15,5),
    st_disc_on_doc numeric(15,5),
    st_extra_disc1 numeric(15,5),
    st_extra_disc2 numeric(15,5),
    CONSTRAINT pk_balance_issue1 PRIMARY KEY (com_code, sto_code, itm_serial, bi_fiscal_year, bi_month, bi_module_id, bi_trans_type2)
);

-- balance_recieve (18 columns)
CREATE TABLE balance_recieve (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    br_fiscal_year char(11) NOT NULL,
    br_month smallint NOT NULL,
    br_module_id char(10) NOT NULL,
    br_trans_type2 char(2) NOT NULL,
    st_counter integer,
    st_qty numeric(20,5),
    st_sales_value numeric(20,5),
    st_cost_value numeric(20,5),
    st_open_balance numeric(20,5),
    calendar_year numeric(4),
    calendar_month numeric(2),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_balance_recieve PRIMARY KEY (com_code, sto_code, itm_serial, br_fiscal_year, br_month, br_module_id, br_trans_type2)
);

-- balance_recieve1 (21 columns)
CREATE TABLE balance_recieve1 (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    br_fiscal_year char(11) NOT NULL,
    br_month smallint NOT NULL,
    br_module_id char(10) NOT NULL,
    br_trans_type2 char(2) NOT NULL,
    calendar_year numeric(4),
    calendar_month numeric(2),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    st_sales_tax numeric(15,5),
    st_tax_value numeric(15,5),
    st_extra_tax1 numeric(15,5),
    st_extra_tax2 numeric(15,5),
    st_disc_on_item numeric(15,5),
    st_disc_on_doc numeric(15,5),
    st_extra_disc1 numeric(15,5),
    st_extra_disc2 numeric(15,5),
    CONSTRAINT pk_balance_recieve1 PRIMARY KEY (com_code, sto_code, itm_serial, br_fiscal_year, br_month, br_module_id, br_trans_type2)
);

-- balance_ret_issue (18 columns)
CREATE TABLE balance_ret_issue (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    bri_fiscal_year char(11) NOT NULL,
    bri_month smallint NOT NULL,
    bri_module_id char(10) NOT NULL,
    bri_trans_type2 char(2) NOT NULL,
    st_counter integer,
    st_qty numeric(20,5),
    st_sales_value numeric(20,5),
    st_cost_value numeric(20,5),
    st_open_balance numeric(20,5),
    calendar_year numeric(4),
    calendar_month numeric(2),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_balance_ret_issue PRIMARY KEY (com_code, sto_code, itm_serial, bri_fiscal_year, bri_month, bri_module_id, bri_trans_type2)
);

-- balance_ret_issue1 (21 columns)
CREATE TABLE balance_ret_issue1 (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    bri_fiscal_year char(11) NOT NULL,
    bri_month smallint NOT NULL,
    bri_module_id char(10) NOT NULL,
    bri_trans_type2 char(2) NOT NULL,
    calendar_year numeric(4),
    calendar_month numeric(2),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    st_sales_tax numeric(15,5),
    st_tax_value numeric(15,5),
    st_extra_tax1 numeric(15,5),
    st_extra_tax2 numeric(15,5),
    st_disc_on_item numeric(15,5),
    st_disc_on_doc numeric(15,5),
    st_extra_disc1 numeric(15,5),
    st_extra_disc2 numeric(15,5),
    CONSTRAINT pk_balance_ret_issue1 PRIMARY KEY (com_code, sto_code, itm_serial, bri_fiscal_year, bri_month, bri_module_id, bri_trans_type2)
);

-- balance_ret_rec (18 columns)
CREATE TABLE balance_ret_rec (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    brr_fiscal_year char(11) NOT NULL,
    brr_month smallint NOT NULL,
    brr_module_id char(10) NOT NULL,
    brr_trans_type2 char(2) NOT NULL,
    st_counter integer,
    st_qty numeric(20,5),
    st_sales_value numeric(20,5),
    st_cost_value numeric(20,5),
    st_open_balance numeric(20,5),
    calendar_year numeric(4),
    calendar_month numeric(2),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_balance_ret_rec PRIMARY KEY (com_code, sto_code, itm_serial, brr_fiscal_year, brr_month, brr_module_id, brr_trans_type2)
);

-- balance_ret_rec1 (21 columns)
CREATE TABLE balance_ret_rec1 (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    brr_fiscal_year char(11) NOT NULL,
    brr_month smallint NOT NULL,
    brr_module_id char(10) NOT NULL,
    brr_trans_type2 char(2) NOT NULL,
    calendar_year numeric(4),
    calendar_month numeric(2),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    st_sales_tax numeric(15,5),
    st_tax_value numeric(15,5),
    st_extra_tax1 numeric(15,5),
    st_extra_tax2 numeric(15,5),
    st_disc_on_item numeric(15,5),
    st_disc_on_doc numeric(15,5),
    st_extra_disc1 numeric(15,5),
    st_extra_disc2 numeric(15,5),
    CONSTRAINT pk_balance_ret_rec1 PRIMARY KEY (com_code, sto_code, itm_serial, brr_fiscal_year, brr_month, brr_module_id, brr_trans_type2)
);

-- balance_transf_in (18 columns)
CREATE TABLE balance_transf_in (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    bti_fiscal_year char(11) NOT NULL,
    bti_month smallint NOT NULL,
    bti_module_id char(10) NOT NULL,
    bti_trans_type2 char(2) NOT NULL,
    st_counter integer,
    st_qty numeric(20,5),
    st_sales_value numeric(20,5),
    st_cost_value numeric(20,5),
    st_open_balance numeric(20,5),
    calendar_year numeric(4),
    calendar_month numeric(2),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_balance_transf_in PRIMARY KEY (com_code, sto_code, itm_serial, bti_fiscal_year, bti_month, bti_module_id, bti_trans_type2)
);

-- balance_transf_out (18 columns)
CREATE TABLE balance_transf_out (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    bto_fiscal_year char(11) NOT NULL,
    bto_month smallint NOT NULL,
    bto_module_id char(10) NOT NULL,
    bto_trans_type2 char(2) NOT NULL,
    st_counter integer,
    st_qty numeric(20,5),
    st_sales_value numeric(20,5),
    st_cost_value numeric(20,5),
    st_open_balance numeric(20,5),
    calendar_year numeric(4),
    calendar_month numeric(2),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_balance_transf_out PRIMARY KEY (com_code, sto_code, itm_serial, bto_fiscal_year, bto_month, bto_module_id, bto_trans_type2)
);

-- bank_account_transaction (16 columns)
CREATE TABLE bank_account_transaction (
    com_code char(3) NOT NULL,
    bat_code char(3) NOT NULL,
    bnk_code char(3) NOT NULL,
    cur_code char(3) NOT NULL,
    chb_bank_account_number varchar(30) NOT NULL,
    bnktrn_transaction_date timestamp NOT NULL,
    bnktrn_cash_in numeric(15,5),
    bnktrn_cash_out numeric(15,5),
    bnktrn_paper_in numeric(15,5),
    bnktrn_paper_out numeric(15,5),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    calendar_year numeric(4),
    calendar_month numeric(2),
    CONSTRAINT pk_bank_account_transaction PRIMARY KEY (com_code, bat_code, bnk_code, cur_code, chb_bank_account_number, bnktrn_transaction_date)
);

-- bank_account_types (8 columns)
CREATE TABLE bank_account_types (
    bat_code char(3) NOT NULL,
    bat_name_l1 varchar(60) NOT NULL,
    bat_name_l2 varchar(60),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    bat_flag char(1),
    CONSTRAINT pk_bank_account_types PRIMARY KEY (bat_code)
);

-- banks (8 columns)
CREATE TABLE banks (
    bnk_code char(3) NOT NULL,
    bnk_name_l1 varchar(60) NOT NULL,
    bnk_name_l2 varchar(60),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    bnk_flag char(1),
    CONSTRAINT pk_banks PRIMARY KEY (bnk_code)
);

-- benefit (7 columns)
CREATE TABLE benefit (
    b_code char(3) NOT NULL,
    b_name_l1 varchar(60) NOT NULL,
    b_name_l2 varchar(60),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_benefit PRIMARY KEY (b_code)
);

-- branch_items (7 columns)
CREATE TABLE branch_items (
    id double precision NOT NULL,
    ucp_code varchar(10) NOT NULL,
    itm_unit integer NOT NULL,
    ven_serial double precision NOT NULL,
    sto_code char(3) NOT NULL,
    sec_insert_uid varchar(60) NOT NULL,
    sec_insert_date timestamp NOT NULL /* default dropped: current timestamp */
);

-- branch_items_temp (5 columns)
CREATE TABLE branch_items_temp (
    id double precision NOT NULL,
    ucp_code varchar(10) NOT NULL,
    ven_serial double precision NOT NULL,
    sec_insert_uid varchar(60) NOT NULL,
    sec_insert_date timestamp NOT NULL /* default dropped: current timestamp */
);

-- branches (5 columns)
CREATE TABLE branches (
    br_serial double precision NOT NULL,
    branch_id char(3) NOT NULL,
    br_name_l1 varchar(60),
    br_name_l2 varchar(60),
    br_address varchar(100),
    CONSTRAINT pk_branches PRIMARY KEY (br_serial)
);

-- cause (8 columns)
CREATE TABLE cause (
    c_code char(3) NOT NULL,
    c_name_l1 varchar(60) NOT NULL,
    c_name_l2 varchar(60),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    "type" char(1),
    CONSTRAINT pk_cause PRIMARY KEY (c_code)
);

-- characteristic_def (11 columns)
CREATE TABLE characteristic_def (
    chr_serial double precision NOT NULL,
    chr_name1 char(40) NOT NULL,
    chr_name2 char(40),
    chr_name3 char(40),
    chr_name4 char(40),
    chr_name5 char(40),
    chr_name6 char(40),
    chr_name7 char(40),
    chr_name8 char(40),
    chr_name9 char(40),
    chr_name10 char(40),
    CONSTRAINT pk_characteristic_def PRIMARY KEY (chr_serial)
);

-- characteristic_def_table (4 columns)
CREATE TABLE characteristic_def_table (
    com_code char(3) NOT NULL,
    lng_id char(3) NOT NULL,
    cdt_serial double precision NOT NULL,
    cdt_name varchar(60) NOT NULL,
    CONSTRAINT pk_characteristic_def_table PRIMARY KEY (com_code, lng_id, cdt_serial)
);

-- characteristic_rep_form_h (11 columns)
CREATE TABLE characteristic_rep_form_h (
    com_code char(3) NOT NULL,
    form_number integer NOT NULL,
    form_col1 double precision,
    form_col2 double precision,
    form_row1 double precision,
    form_remark varchar(100),
    sec_insert_uid varchar(8),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    update_flag char(1) NOT NULL,
    sec_insert_date timestamp,
    CONSTRAINT pk_characteristic_rep_form_h PRIMARY KEY (com_code, form_number)
);

-- characteristic_rep_form_i (9 columns)
CREATE TABLE characteristic_rep_form_i (
    itm_serial double precision NOT NULL,
    form_number integer NOT NULL,
    com_code char(3) NOT NULL,
    form_col1_data_l1 varchar(60),
    form_col1_data_l2 varchar(60),
    form_col2_data_l1 varchar(60),
    form_col2_data_l2 varchar(60),
    form_row1_data_l1 varchar(60),
    form_row1_data_l2 varchar(60),
    CONSTRAINT pk_characteristic_rep_form_i PRIMARY KEY (itm_serial, form_number, com_code)
);

-- chart_of_accounts (24 columns)
CREATE TABLE chart_of_accounts (
    chrt_serial double precision NOT NULL,
    chrt_account_code char(30) NOT NULL,
    chrt_account_name_1 varchar(60),
    chrt_account_name_2 varchar(60),
    chrt_account_type char(1),
    chrt_account_nature char(1),
    chrt_cash_account char(1),
    chrt_account_in_statment_1 numeric(1),
    chrt_account_in_statment_2 numeric(1),
    chrt_bank_account char(1),
    chrt_over_draft_account char(1),
    chrt_account_in_trail_bal numeric(3),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    tree_code_l1 char(3) NOT NULL,
    tree_code_l2 char(3) NOT NULL,
    tree_code_l3 char(3) NOT NULL,
    tree_code_l4 char(3) NOT NULL,
    tree_code_l5 char(3) NOT NULL,
    tree_code_l6 char(3) NOT NULL,
    used_flag char(1),
    cur_code char(3) NOT NULL,
    CONSTRAINT pk_chart_of_accounts PRIMARY KEY (chrt_serial)
);

-- chart_open_bal (9 columns)
CREATE TABLE chart_open_bal (
    chrt_serial double precision NOT NULL,
    com_code char(3) NOT NULL,
    chob_date timestamp NOT NULL,
    cob_debit_amount numeric(15,5),
    cob_credit_amount numeric(15,5),
    cob_base_debit_amount numeric(15,5),
    cob_base_credit_amount numeric(15,5),
    cob_posted_flag char(1),
    cob_update_flag char(1),
    CONSTRAINT pk_chart_open_bal PRIMARY KEY (chrt_serial, com_code)
);

-- choice_dwo (3 columns)
CREATE TABLE choice_dwo (
    ds_dwo_name varchar(60) NOT NULL,
    chs_choice_code varchar(30) NOT NULL,
    cdw_dwo_name varchar(60) NOT NULL,
    CONSTRAINT pk_choice_dwo PRIMARY KEY (ds_dwo_name, chs_choice_code, cdw_dwo_name)
);

-- choice_modified_columns (7 columns)
CREATE TABLE choice_modified_columns (
    cmc_column_name varchar(60) NOT NULL,
    ds_dwo_name varchar(60),
    chs_choice_code varchar(30),
    cho_ds_dwo_name varchar(60),
    cho_chs_choice_code varchar(30),
    cdw_dwo_name varchar(60),
    cmc_choice_column_name varchar(60),
    CONSTRAINT pk_choice_modified_columns PRIMARY KEY (cmc_column_name)
);

-- choice_specs (4 columns)
CREATE TABLE choice_specs (
    ds_dwo_name varchar(60) NOT NULL,
    chs_choice_code varchar(30) NOT NULL,
    cht_type_name varchar(60) NOT NULL,
    chs_choice_window varchar(60),
    CONSTRAINT pk_choice_specs PRIMARY KEY (ds_dwo_name, chs_choice_code)
);

-- choice_types (2 columns)
CREATE TABLE choice_types (
    cht_type_name varchar(60) NOT NULL,
    cht_type_description varchar(100),
    CONSTRAINT pk_choice_types PRIMARY KEY (cht_type_name)
);

-- claim_detail (18 columns)
CREATE TABLE claim_detail (
    com_code char(3) NOT NULL,
    ch_year numeric(4) NOT NULL,
    ch_serial double precision NOT NULL,
    sto_code char(3) NOT NULL,
    trans_type_code_level1 char(2) NOT NULL,
    trans_type_code_level2 char(2) NOT NULL,
    trans_no double precision NOT NULL,
    fiscal_year char(11) NOT NULL,
    cd_trans_date timestamp NOT NULL,
    cd_no_of_items integer NOT NULL,
    cd_return_trans_no double precision,
    cd_return_fiscal_year char(11),
    cd_net_amount numeric(15,5) NOT NULL,
    "cd_total amount paid" numeric(15,5),
    sec_insert_uid varchar(8) NOT NULL,
    sec_insert_date timestamp NOT NULL,
    sec_update_uid varchar(8) NOT NULL,
    sec_update_date timestamp NOT NULL,
    CONSTRAINT pk_claim_detail PRIMARY KEY (com_code, ch_year, ch_serial, sto_code, trans_type_code_level1, trans_type_code_level2, trans_no, fiscal_year)
);

-- claim_header (16 columns)
CREATE TABLE claim_header (
    com_code char(3) NOT NULL,
    ch_year numeric(4) NOT NULL,
    ch_serial double precision NOT NULL,
    ch_month numeric(2) NOT NULL,
    cus_serial double precision NOT NULL,
    fcs_serial double precision NOT NULL,
    ch_no_of_invoices integer NOT NULL,
    ch_no_of_returns integer,
    ch_total_amount numeric(15,5) NOT NULL,
    ch_total_amount_paid numeric(15,5),
    ch_total_returns numeric(15,5),
    ch_method_percent decimal(6,2),
    sec_insert_uid varchar(8) NOT NULL,
    sec_insert_date timestamp NOT NULL,
    sec_update_uid varchar(8) NOT NULL,
    sec_update_date timestamp NOT NULL,
    CONSTRAINT pk_claim_header PRIMARY KEY (com_code, ch_year, ch_serial)
);

-- claim_print_followup (5 columns)
CREATE TABLE claim_print_followup (
    com_code char(3) NOT NULL,
    ch_year numeric(4) NOT NULL,
    ch_serial double precision NOT NULL,
    sec_insert_uid varchar(8) NOT NULL,
    sec_insert_date timestamp NOT NULL,
    CONSTRAINT pk_claim_print_followup PRIMARY KEY (com_code, ch_year, ch_serial, sec_insert_date)
);

-- class (1 columns)
CREATE TABLE class (
    class char(2) NOT NULL,
    CONSTRAINT pk_class PRIMARY KEY (class)
);

-- column_dependencies (4 columns)
CREATE TABLE column_dependencies (
    dw__ds_dwo_name varchar(60) NOT NULL,
    dw__dcs_column_name char(60) NOT NULL,
    ds_dwo_name varchar(60) NOT NULL,
    dcs_column_name char(60) NOT NULL,
    CONSTRAINT pk_column_dependencies PRIMARY KEY (dw__ds_dwo_name, dw__dcs_column_name, ds_dwo_name, dcs_column_name)
);

-- com_job (15 columns)
CREATE TABLE com_job (
    com_code char(3) NOT NULL,
    job_serial double precision NOT NULL,
    job_no char(10) NOT NULL,
    job_fiscal_year char(11) NOT NULL,
    job_disc varchar(100),
    cus_serial double precision NOT NULL,
    ven_serial double precision NOT NULL,
    job_date date NOT NULL,
    job_sal_tax numeric(6,2) NOT NULL,
    pr_validity_date date NOT NULL,
    delivery_time varchar(100),
    delivery_place varchar(100),
    terms_of_pay varchar(100),
    manufacturer varchar(100),
    country_of_origin varchar(100),
    CONSTRAINT pk_com_job PRIMARY KEY (com_code, job_serial, job_fiscal_year)
);

-- com_medical_ins (20 columns)
CREATE TABLE com_medical_ins (
    com_code char(3) NOT NULL,
    cmi_serial double precision NOT NULL,
    mi_code_l1 char(3) NOT NULL,
    mi_code_l2 char(3) NOT NULL,
    mi_code_l3 char(3) NOT NULL,
    mi_code_l4 char(3) NOT NULL,
    mi_code_l5 char(3) NOT NULL,
    mi_code_l6 char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    cmi_code char(10),
    cmi_name1 varchar(60) NOT NULL,
    cmi_name2 varchar(60),
    cmi_remarks varchar(100),
    cmi_used_flag char(1),
    cmi_date timestamp,
    cmi_max_amount numeric(15,5),
    cmi_premin numeric(15,5),
    CONSTRAINT pk_com_medical_ins PRIMARY KEY (com_code, cmi_serial)
);

-- comp_holiday_rule_detail (10 columns)
CREATE TABLE comp_holiday_rule_detail (
    com_code char(3) NOT NULL,
    chrm_code char(3) NOT NULL,
    chrd_year_no integer NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    chrd_yearly numeric(5,2),
    chrd_total numeric(5,2),
    chrd_yearly_exp numeric(5,2),
    CONSTRAINT pk_comp_holiday_rule_detail PRIMARY KEY (com_code, chrm_code, chrd_year_no)
);

-- comp_holiday_rule_master (8 columns)
CREATE TABLE comp_holiday_rule_master (
    com_code char(3) NOT NULL,
    chrm_code char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    chrm_name_l1 varchar(60),
    chrm_name_l2 varchar(60),
    CONSTRAINT pk_comp_holiday_rule_master PRIMARY KEY (com_code, chrm_code)
);

-- company (66 columns)
CREATE TABLE company (
    com_code char(3) NOT NULL,
    cna_code char(3) NOT NULL,
    cty_code char(3) NOT NULL,
    com_holding_code char(3),
    cur_code char(3) NOT NULL,
    com_name_l1 varchar(60) NOT NULL,
    com_name_l2 varchar(60),
    com_trade_name_l1 varchar(60),
    com_trade_name_l2 varchar(60),
    com_chairman varchar(60),
    com_address varchar(100),
    com_telephone_1 varchar(15),
    com_telephone_2 varchar(15),
    com_fax_1 varchar(15),
    com_fax_2 varchar(15),
    com_postal_number varchar(15),
    com_telex varchar(15),
    com_creation_date timestamp NOT NULL,
    com_fiscal_year_start char(4) NOT NULL,
    com_allowance_period numeric(2) NOT NULL,
    com_fiscal_start_1 timestamp NOT NULL,
    com_fiscal_start_2 timestamp NOT NULL,
    com_fiscal_start_3 timestamp NOT NULL,
    com_fiscal_start_4 timestamp NOT NULL,
    com_fiscal_start_5 timestamp NOT NULL,
    com_fiscal_start_6 timestamp NOT NULL,
    com_fiscal_start_7 timestamp NOT NULL,
    com_fiscal_start_8 timestamp NOT NULL,
    com_fiscal_start_9 timestamp NOT NULL,
    com_fiscal_start_10 timestamp NOT NULL,
    com_fiscal_start_11 timestamp NOT NULL,
    com_fiscal_start_12 timestamp NOT NULL,
    com_fiscal_end_1 timestamp NOT NULL,
    com_fiscal_end_2 timestamp NOT NULL,
    com_fiscal_end_3 timestamp NOT NULL,
    com_fiscal_end_4 timestamp NOT NULL,
    com_fiscal_end_5 timestamp NOT NULL,
    com_fiscal_end_6 timestamp NOT NULL,
    com_fiscal_end_7 timestamp NOT NULL,
    com_fiscal_end_8 timestamp NOT NULL,
    com_fiscal_end_9 timestamp NOT NULL,
    com_fiscal_end_10 timestamp NOT NULL,
    com_fiscal_end_11 timestamp NOT NULL,
    com_fiscal_end_12 timestamp NOT NULL,
    com_fiscal_start_c_1 char(4),
    com_fiscal_start_c_2 char(4),
    com_fiscal_start_c_3 char(4),
    com_fiscal_start_c_4 char(4),
    com_fiscal_start_c_5 char(4),
    com_fiscal_start_c_6 char(4),
    com_fiscal_start_c_7 char(4),
    com_fiscal_start_c_8 char(4),
    com_fiscal_start_c_9 char(4),
    com_fiscal_start_c_10 char(4),
    com_fiscal_start_c_11 char(4),
    com_fiscal_start_c_12 char(4),
    current_fiscal_year char(11),
    current_month smallint,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    holding char(1),
    com_address2 varchar(100),
    last_closed_year char(11),
    matrix char(1),
    CONSTRAINT pk_company PRIMARY KEY (com_code)
);

-- company_account_chart_tree (12 columns)
CREATE TABLE company_account_chart_tree (
    com_code char(3) NOT NULL,
    tree_code_l1 char(3) NOT NULL,
    tree_code_l2 char(3) NOT NULL,
    tree_code_l3 char(3) NOT NULL,
    tree_code_l4 char(3) NOT NULL,
    tree_code_l5 char(3) NOT NULL,
    tree_code_l6 char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    used_flag char(1),
    CONSTRAINT pk_company_account_chart_tree PRIMARY KEY (com_code, tree_code_l1, tree_code_l2, tree_code_l3, tree_code_l4, tree_code_l5, tree_code_l6)
);

-- company_bank_accounts (10 columns)
CREATE TABLE company_bank_accounts (
    com_code char(3) NOT NULL,
    bat_code char(3) NOT NULL,
    bnk_code char(3) NOT NULL,
    cur_code char(3) NOT NULL,
    chrt_serial double precision,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    chb_bank_account_number varchar(30) NOT NULL,
    CONSTRAINT pk_company_bank_accounts PRIMARY KEY (com_code, bat_code, bnk_code, cur_code, chb_bank_account_number)
);

-- company_chart_of_account (33 columns)
CREATE TABLE company_chart_of_account (
    com_code char(3) NOT NULL,
    chrt_serial double precision NOT NULL,
    cmpchrt_account_code char(30) NOT NULL,
    cmpchrt_account_type char(1) NOT NULL,
    cmpchrt_account_nature char(1) NOT NULL,
    cmpchrt_cash_account char(1),
    cmpchrt_account_in_statment_1 numeric(1),
    cmpchrt_account_in_statment_2 numeric(1),
    cmpchrt_bank_account char(1),
    cmpchrt_over_draft_account char(1),
    cmpchrt_account_in_trail_bal numeric(3),
    tree_code_l1 char(3) NOT NULL,
    tree_code_l2 char(3) NOT NULL,
    tree_code_l3 char(3) NOT NULL,
    tree_code_l4 char(3) NOT NULL,
    tree_code_l5 char(3) NOT NULL,
    tree_code_l6 char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    used_flag char(1),
    ccc_cost_serial double precision,
    cost_code_l1 char(3),
    cost_code_l2 char(3),
    cost_code_l3 char(3),
    cost_code_l4 char(3),
    cost_code_l5 char(3),
    cost_code_l6 char(3),
    cmpchrt_main_sub_cost char(1),
    cur_code char(3) NOT NULL,
    cash_serial integer,
    cmpchrt_show char(1),
    CONSTRAINT pk_company_chart_of_account PRIMARY KEY (com_code, chrt_serial)
);

-- company_cost_centers (19 columns)
CREATE TABLE company_cost_centers (
    com_code char(3) NOT NULL,
    ccc_cost_serial double precision NOT NULL,
    ccc_cost_code char(30) NOT NULL,
    ccc_name1 varchar(60),
    ccc_name2 varchar(60),
    ccc_cash_in numeric(15,5),
    ccc_cash_out numeric(15,5),
    ccc_remarks varchar(100),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    used_flag char(1),
    mlv_code_l1 char(3) NOT NULL,
    mlv_code_l2 char(3) NOT NULL,
    mlv_code_l3 char(3) NOT NULL,
    mlv_code_l4 char(3) NOT NULL,
    mlv_code_l5 char(3) NOT NULL,
    mlv_code_l6 char(3) NOT NULL,
    CONSTRAINT pk_company_cost_centers PRIMARY KEY (com_code, ccc_cost_serial)
);

-- company_cost_centers_org (20 columns)
CREATE TABLE company_cost_centers_org (
    com_code char(3) NOT NULL,
    coc_code_l1 char(3) NOT NULL,
    coc_code_l2 char(3) NOT NULL,
    coc_code_l3 char(3) NOT NULL,
    coc_code_l4 char(3) NOT NULL,
    coc_code_l5 char(3) NOT NULL,
    coc_code_l6 char(3) NOT NULL,
    org_code_l1 char(3) NOT NULL,
    org_code_l2 char(3) NOT NULL,
    org_code_l3 char(3) NOT NULL,
    org_code_l4 char(3) NOT NULL,
    org_code_l5 char(3) NOT NULL,
    org_code_l6 char(3) NOT NULL,
    cco_cash_in numeric(15,5),
    cco_cash_out numeric(15,5),
    cco_remarks varchar(100),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_company_cost_centers_org PRIMARY KEY (com_code, coc_code_l1, coc_code_l2, coc_code_l3, coc_code_l4, coc_code_l5, coc_code_l6, org_code_l1, org_code_l2, org_code_l3, org_code_l4, org_code_l5, org_code_l6)
);

-- company_modules (4 columns)
CREATE TABLE company_modules (
    mod_module_id char(10) NOT NULL,
    com_code char(3) NOT NULL,
    installed char(1),
    integerated char(1),
    CONSTRAINT pk_company_modules PRIMARY KEY (mod_module_id, com_code)
);

-- company_nature (9 columns)
CREATE TABLE company_nature (
    cna_code char(3) NOT NULL,
    cna_name_l1 varchar(60) NOT NULL,
    cna_name_l2 varchar(60),
    cna_is_related char(1) NOT NULL,
    cna_is_holding char(1) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_company_nature PRIMARY KEY (cna_code)
);

-- company_salesman (12 columns)
CREATE TABLE company_salesman (
    com_code char(3) NOT NULL,
    sal_serial double precision NOT NULL,
    compsal_total_commesions numeric(8,3),
    compsal_total_withdrawals numeric(8,3),
    compsal_total_returns numeric(8,3),
    compsal_total_cash_invoices numeric(8,3),
    compsal_total_credit_invoices numeric(8,3),
    compsal_total_collections numeric(8,3),
    sec_update_uid varchar(4),
    sec_update_date timestamp,
    sec_insert_uid varchar(4),
    sec_insert_date timestamp,
    CONSTRAINT pk_company_salesman PRIMARY KEY (com_code, sal_serial)
);

-- company_serials (10 columns)
CREATE TABLE company_serials (
    com_code char(3) NOT NULL,
    mod_module_id char(10) NOT NULL,
    cos_trans_type_1 char(2) NOT NULL,
    cos_trans_type_2 char(2) NOT NULL,
    cos_serial double precision NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    cos_fiscal_year char(11) NOT NULL,
    CONSTRAINT pk_company_serials PRIMARY KEY (com_code, mod_module_id, cos_trans_type_1, cos_trans_type_2, cos_fiscal_year)
);

-- company_stores (16 columns)
CREATE TABLE company_stores (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    cst_total_items numeric(7),
    cst_remarks varchar(100),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    cst_main_purchase char(1),
    cst_reorder_cover_day smallint,
    cst_max_cover_day smallint,
    chrt_serial double precision,
    ccc_cost_serial double precision,
    safe_chrt_serial double precision,
    m_charge_item double precision,
    m_change_item double precision,
    CONSTRAINT pk_company_stores PRIMARY KEY (com_code, sto_code)
);

-- company_stores_serials (11 columns)
CREATE TABLE company_stores_serials (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    mod_module_id char(10) NOT NULL,
    mtt_trans_type_1 char(10) NOT NULL,
    mtt_trans_type_2 char(10) NOT NULL,
    css_serial double precision NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    css_fiscal_year char(11) NOT NULL,
    CONSTRAINT pk_company_stores_serials PRIMARY KEY (com_code, sto_code, mod_module_id, mtt_trans_type_1, mtt_trans_type_2, css_fiscal_year)
);

-- company_trans_type3 (18 columns)
CREATE TABLE company_trans_type3 (
    com_code char(3) NOT NULL,
    ctt3_serial double precision NOT NULL,
    ctt3_code char(30) NOT NULL,
    ctt3_name1 varchar(60) NOT NULL,
    ctt3_name2 varchar(60),
    ctt3_dec1 numeric(15,5),
    ctt3_dec2 numeric(15,5),
    ctt3_dec3 numeric(15,5),
    ctt3_chr1 char(1),
    ctt3_chr2 char(1),
    ctt3_chr3 char(1),
    ctt3_str1 varchar(50),
    ctt3_str2 varchar(50),
    ctt3_str3 varchar(50),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_company_trans_type3 PRIMARY KEY (com_code, ctt3_serial)
);

-- company_type (7 columns)
CREATE TABLE company_type (
    cty_code char(3) NOT NULL,
    cty_name_l1 varchar(60) NOT NULL,
    cty_name_l2 varchar(60),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_company_type PRIMARY KEY (cty_code)
);

-- company_vendors (42 columns)
CREATE TABLE company_vendors (
    com_code char(3) NOT NULL,
    ven_serial double precision NOT NULL,
    vcomp_total_credit_cash numeric(15,5),
    vcomp_total_debit_cash numeric(15,5),
    vcomp_total_credit_paper numeric(15,5),
    vcomp_total_debit_paper numeric(15,5),
    vcomp_total_disc_tax numeric(15,5),
    vcomp_total_disc_for_us numeric(15,5),
    vcomp_balance_0 numeric(15,5),
    vcomp_balance_1 numeric(15,5),
    vcomp_balance_2 numeric(15,5),
    vcomp_balance_3 numeric(15,5),
    vcomp_balance_4 numeric(15,5),
    vcomp_balance_5 numeric(15,5),
    vcomp_balance_6 numeric(15,5),
    vcomp_balance_7 numeric(15,5),
    vcomp_balance_8 numeric(15,5),
    vcomp_balance_9 numeric(15,5),
    vcomp_balance_10 numeric(15,5),
    vcomp_balance_11 numeric(15,5),
    vcomp_balance_12 numeric(15,5),
    ven_manager_1 varchar(60),
    ven_manager_2 varchar(60),
    ven_manager_3 varchar(60),
    ven_dealing_type char(2),
    ven_bank_account varchar(15),
    ven_gl_account char(6),
    ven_facilities_type char(1),
    ven_facilities_day integer,
    ven_facilities_value numeric(15,5),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    cus_serial double precision,
    status_flag char(1),
    chrt_serial double precision,
    vcomp_total_goods_in numeric(15,5),
    vcomp_total_goods_out numeric(15,5),
    vcomp_last_month numeric(2),
    vcomp_last_year char(11),
    vcomp_post_on_main char(1),
    CONSTRAINT pk_company_vendors PRIMARY KEY (com_code, ven_serial)
);

-- contract_detail (23 columns)
CREATE TABLE contract_detail (
    cont_serial double precision NOT NULL,
    cont_detail_serial double precision NOT NULL,
    itg_code_l1 char(3),
    itg_code_l2 char(3),
    itg_code_l3 char(3),
    itg_code_l4 char(3),
    itg_code_l5 char(3),
    itg_code_l6 char(3),
    ic_code char(20),
    ig_code char(20),
    imo_code char(20),
    is_code char(20),
    itc_code char(20),
    its_code char(20),
    cont_disc_percent numeric(5,3) DEFAULT 0.0,
    cont_holding_cus_percent numeric(6,3) DEFAULT 0.0,
    cont_holding_cus_max_value numeric(15,5) DEFAULT 0.0,
    cont_cus_percent numeric(6,3) DEFAULT 0.0,
    cont_cus_max_value numeric(15,5) DEFAULT 0.0,
    sec_insert_date timestamp,
    sec_insert_uid varchar(10),
    sec_update_date timestamp,
    sec_update_uid varchar(10),
    CONSTRAINT pk_contract_detail PRIMARY KEY (cont_serial, cont_detail_serial)
);

-- contract_master (26 columns)
CREATE TABLE contract_master (
    cont_serial double precision NOT NULL,
    mi_code_l1 char(3) NOT NULL,
    mi_code_l2 char(3) NOT NULL,
    mi_code_l3 char(3) NOT NULL,
    mi_code_l4 char(3) NOT NULL,
    mi_code_l5 char(3) NOT NULL,
    mi_code_l6 char(3) NOT NULL,
    cont_state char(1) NOT NULL DEFAULT 0,
    cont_name_l1 varchar(60),
    cont_name_l2 varchar(60),
    cont_disc_percent numeric(5,3) DEFAULT 0.0,
    cont_disc_percent_flag char(1) DEFAULT 0,
    cont_holding_cus_percent numeric(6,3) DEFAULT 0.0,
    cont_holding_cus_max_value numeric(15,5) DEFAULT 0.0,
    cont_cus_percent numeric(6,3) DEFAULT 0.0,
    cont_cus_max_value numeric(15,5) DEFAULT 0.0,
    cont_paied_value_flag char(1) NOT NULL DEFAULT 0,
    cont_cus_max_month_value numeric(15,5) DEFAULT 0.0,
    cont_cus_max_year_value numeric(15,5) DEFAULT 0.0,
    cont_holding_cus_max_month_value numeric(15,5) DEFAULT 0.0,
    cont_holding_cus_max_year_value numeric(15,5) DEFAULT 0.0,
    sec_insert_date timestamp,
    sec_insert_uid varchar(10),
    sec_update_date timestamp,
    sec_update_uid varchar(10),
    cont_disc_flag_from char(1) DEFAULT 1,
    CONSTRAINT pk_contract_master PRIMARY KEY (cont_serial)
);

-- cost_centers (22 columns)
CREATE TABLE cost_centers (
    coc_code_l1 char(3) NOT NULL,
    coc_code_l2 char(3) NOT NULL,
    coc_code_l3 char(3) NOT NULL,
    coc_code_l4 char(3) NOT NULL,
    coc_code_l5 char(3) NOT NULL,
    coc_code_l6 char(3) NOT NULL,
    coc_parent_code_l1 char(3),
    coc_parent_code_l2 char(3),
    coc_parent_code_l3 char(3),
    coc_parent_code_l4 char(3),
    coc_parent_code_l5 char(3),
    coc_parent_code_l6 char(3),
    mlv_name_l1 varchar(60) NOT NULL,
    mlv_name_l2 varchar(60),
    mlv_children double precision NOT NULL,
    mlv_user_code char(20),
    mlv_remarks varchar(100),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    used_flag char(1),
    CONSTRAINT pk_cost_centers PRIMARY KEY (coc_code_l1, coc_code_l2, coc_code_l3, coc_code_l4, coc_code_l5, coc_code_l6)
);

-- country (21 columns)
CREATE TABLE country (
    cou_code_l1 char(3) NOT NULL,
    cou_code_l2 char(3) NOT NULL,
    cou_code_l3 char(3) NOT NULL,
    cou_code_l4 char(3) NOT NULL,
    cou_code_l5 char(3) NOT NULL,
    cou_code_l6 char(3) NOT NULL,
    cou_parent_code_l1 char(3),
    cou_parent_code_l2 char(3),
    cou_parent_code_l3 char(3),
    cou_parent_code_l4 char(3),
    cou_parent_code_l5 char(3),
    cou_parent_code_l6 char(3),
    mlv_name_l1 varchar(60) NOT NULL,
    mlv_name_l2 varchar(60),
    mlv_children double precision NOT NULL,
    mlv_user_code char(20),
    mlv_remarks varchar(100),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_country PRIMARY KEY (cou_code_l1, cou_code_l2, cou_code_l3, cou_code_l4, cou_code_l5, cou_code_l6)
);

-- credit_report (5 columns)
CREATE TABLE credit_report (
    shift_serial double precision NOT NULL /* default dropped: autoincrement */,
    user_code char(15),
    d_start timestamp,
    d_end timestamp,
    flag char(1)
);

-- cst_job_order_detail (16 columns)
CREATE TABLE cst_job_order_detail (
    com_code char(3) NOT NULL,
    joh_fiscal_year char(11) NOT NULL,
    joh_doc_serial double precision NOT NULL,
    jod_serial integer NOT NULL,
    itm_serial double precision NOT NULL,
    isp_code char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    jod_bom_qty numeric(15,5) NOT NULL,
    jod_actual_qty numeric(15,5),
    jod_return_qty numeric(15,5),
    jod_item_cost numeric(15,5),
    jod_labor_cost numeric(15,5),
    jod_other_cost numeric(15,5),
    CONSTRAINT pk_cst_job_order_detail PRIMARY KEY (com_code, joh_fiscal_year, joh_doc_serial, jod_serial)
);

-- cst_job_order_header (33 columns)
CREATE TABLE cst_job_order_header (
    com_code char(3) NOT NULL,
    joh_fiscal_year char(11) NOT NULL,
    joh_doc_serial double precision NOT NULL,
    itm_serial double precision NOT NULL,
    isp_code char(3),
    joh_reorder_fiscal_year char(11),
    joh_reorder_doc_serial double precision,
    cus_serial double precision,
    ccc_cost_serial double precision,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    joh_user_trans_no char(10),
    joh_job_order_type char(2),
    joh_trans_date timestamp,
    joh_user_date timestamp,
    joh_start_date timestamp,
    joh_finish_date timestamp,
    joh_close_date timestamp,
    joh_reorder char(1),
    joh_total_items_cost numeric(15,5),
    joh_orderd_qty numeric(15,5),
    joh_actual_qty numeric(15,5),
    joh_return_qty numeric(15,5),
    joh_batch_no varchar(12),
    joh_batch_year numeric(4),
    joh_total_labor_cost numeric(15,5),
    joh_total_other_cost numeric(15,5),
    joh_raw_status char(1),
    joh_production_status char(1),
    joh_status char(1),
    joh_doc_serial_char varchar(15) NOT NULL,
    CONSTRAINT pk_cst_job_order_header PRIMARY KEY (com_code, joh_fiscal_year, joh_doc_serial)
);

-- cur_detail_table (37 columns)
CREATE TABLE cur_detail_table (
    cur_code char(3) NOT NULL,
    cud_unit_abs char(10),
    cud_unit_rem char(10),
    cud_f1 numeric(7),
    cud_f1_d char(10),
    cud_f2 numeric(7),
    cud_f2_d char(10),
    cud_f3 numeric(7),
    cud_f3_d char(10),
    cud_f4 numeric(7),
    cud_f4_d char(10),
    cud_f5 numeric(7),
    cud_f5_d char(10),
    cud_f6 numeric(7),
    cud_f6_d char(10),
    cud_f7 numeric(7),
    cud_f7_d char(10),
    cud_f8 numeric(7),
    cud_f8_d char(10),
    cud_f9 numeric(7),
    cud_f9_d char(10),
    cud_f10 numeric(7),
    cud_f10_d char(10),
    cud_f11 numeric(7),
    cud_f11_d char(10),
    cud_f12 numeric(7),
    cud_f12_d char(10),
    cud_f13 numeric(7),
    cud_f13_d char(10),
    cud_f14 numeric(7),
    cud_f14_d char(10),
    cud_f15 numeric(7),
    cud_f15_d char(10),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_cur_detail_table PRIMARY KEY (cur_code)
);

-- cur_facility_group_discount (19 columns)
CREATE TABLE cur_facility_group_discount (
    cus_serial double precision NOT NULL,
    com_code char(3) NOT NULL,
    doc_date date NOT NULL,
    mlv_code_l1 char(3) NOT NULL,
    mlv_code_l2 char(3) NOT NULL,
    mlv_code_l3 char(3) NOT NULL,
    mlv_code_l4 char(3) NOT NULL,
    mlv_code_l5 char(3) NOT NULL,
    mlv_code_l6 char(3) NOT NULL,
    prt_code char(3),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    cfgd_qty numeric(15,5),
    cfgd_value numeric(15,5),
    cfgd_discount_precent numeric(6,4),
    cfgd_discount_value numeric(15,5),
    update_flag char(1),
    CONSTRAINT pk_cur_facility_group_discount PRIMARY KEY (cus_serial, com_code, doc_date, mlv_code_l1, mlv_code_l2, mlv_code_l3, mlv_code_l4, mlv_code_l5, mlv_code_l6)
);

-- cur_facility_item_discount (14 columns)
CREATE TABLE cur_facility_item_discount (
    cus_serial double precision NOT NULL,
    doc_date date NOT NULL,
    com_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    prt_code char(3),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    cfid_qty numeric(15,5),
    cfid_value numeric(15,5),
    cfid_discount_percent numeric(6,4),
    cfid_discount_value numeric(15,5),
    update_flag char(1),
    CONSTRAINT pk_cur_facility_item_discount PRIMARY KEY (cus_serial, doc_date, com_code, itm_serial)
);

-- cur_facility_table (34 columns)
CREATE TABLE cur_facility_table (
    com_code char(3) NOT NULL,
    cus_serial double precision NOT NULL,
    doc_date date NOT NULL,
    serial double precision,
    facility_period char(4),
    facility_volume numeric(15,5),
    guarantee_type char(1),
    guarantee_data varchar(60),
    p_o_manager1 varchar(60),
    p_o_manager2 varchar(60),
    bank1 varchar(60),
    bank1_add varchar(60),
    bank2_add varchar(60),
    bank2 varchar(60),
    ref1_name varchar(60),
    ref1_add varchar(60),
    ref1_phon char(15),
    ref2_name varchar(60),
    ref2_add varchar(60),
    ref2_phon char(15),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    prt_code char(3) NOT NULL,
    paid_percent numeric(5,2),
    max_limit numeric(15,5),
    qty_discount_limit numeric(15,5),
    value_discount_limit numeric(15,5),
    discount_value numeric(15,5),
    discount_percent numeric(6,4),
    type_flag char(1),
    discount_percent2 numeric(6,4) DEFAULT 0.0,
    discount_percent3 numeric(6,4) DEFAULT 0.0,
    CONSTRAINT pk_cur_facility_table PRIMARY KEY (com_code, cus_serial, doc_date)
);

-- currency (8 columns)
CREATE TABLE currency (
    cur_code char(3) NOT NULL,
    cur_name_l1 varchar(60) NOT NULL,
    cur_name_l2 varchar(60),
    cur_remarks varchar(100),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_currency PRIMARY KEY (cur_code)
);

-- currency_exchange (11 columns)
CREATE TABLE currency_exchange (
    cur_base_code char(3) NOT NULL,
    cur_exchange_code char(3) NOT NULL,
    cex_date timestamp NOT NULL,
    cex_buy_cash numeric(16,6) NOT NULL,
    cex_sell_cash numeric(16,6) NOT NULL,
    cex_buy_transfer numeric(16,6) NOT NULL,
    cex_sell_transfer numeric(16,6) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_currency_exchange PRIMARY KEY (cur_base_code, cur_exchange_code, cex_date)
);

-- current_settings (16 columns)
CREATE TABLE current_settings (
    user_code char(8),
    last_working_date timestamp,
    rep_store_trans_offset double precision,
    rep_other_trans_offset double precision,
    rep_master_offset double precision,
    rep_installed char(1),
    rep_hq char(1),
    rep_storecomp char(1),
    rep_site_id char(3),
    rep_site_serial smallint,
    rep_site_id2 char(3),
    rep_site_id3 char(3),
    rep_site_id4 char(3),
    rep_site_id5 char(3),
    last_backup_date timestamp,
    backup_missed_counter integer
);

-- cus_contract (14 columns)
CREATE TABLE cus_contract (
    com_code char(3) NOT NULL,
    cus_contract_serial double precision NOT NULL,
    cont_serial double precision NOT NULL,
    cus_serial double precision NOT NULL,
    con_date_from timestamp,
    con_date_to timestamp,
    con_state char(1) DEFAULT '1',
    con_disc varchar(60),
    sec_insert_date timestamp,
    sec_insert_uid varchar(10),
    sec_update_date timestamp,
    sec_update_uid varchar(10),
    start_month integer DEFAULT 1,
    start_year integer DEFAULT 1,
    CONSTRAINT pk_cus_contract PRIMARY KEY (com_code, cus_contract_serial)
);

-- cus_diseases (9 columns)
CREATE TABLE cus_diseases (
    cus_serial double precision NOT NULL,
    dis_serial double precision NOT NULL,
    cdt_date date NOT NULL,
    cdt_note varchar(100),
    cdt_doctor varchar(100),
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    CONSTRAINT pk_cus_diseases PRIMARY KEY (cus_serial, dis_serial, cdt_date)
);

-- customer (71 columns)
CREATE TABLE customer (
    cus_serial double precision NOT NULL,
    industry_code char(3),
    sector_code char(3),
    cou_code_l1 char(3),
    cou_code_l2 char(3),
    cou_code_l3 char(3),
    cou_code_l4 char(3),
    cou_code_l5 char(3),
    cou_code_l6 char(3),
    cus_holding_serial double precision,
    cur_code_1 char(3),
    cur_code_2 char(3),
    cur_code_3 char(3),
    cus_code char(30) NOT NULL,
    cus_name_1 varchar(150) NOT NULL,
    cus_name_2 varchar(60),
    cus_type char(1) NOT NULL,
    cus_nature char(1) NOT NULL,
    resp_manager varchar(60),
    company_type varchar(60),
    cus_address varchar(150),
    cus_telephone_1 char(15),
    cus_telephone_2 char(15),
    cus_telephone_3 char(15),
    cus_fax_1 char(15),
    cus_fax_2 char(15),
    cus_postal_number char(15),
    payment_method char(1),
    cus_kind char(1),
    working_time char(1),
    commercial_record char(30),
    insurance_number char(30),
    taxes_card char(30),
    insurance_file char(30),
    invoice_attention char(1),
    sales_certification char(1),
    cus_bank varchar(60),
    cus_telex char(15),
    gl_code char(30),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    satus_flag char(1),
    chrt_serial double precision,
    first_rec_date timestamp,
    last_visit_date timestamp,
    cus_target numeric(15,5),
    cus_minimum_charge numeric(15,5),
    cus_call_flag char(1),
    cus_call_data1 varchar(15),
    cus_call_data2 varchar(15),
    cus_call_data3 varchar(15),
    cus_call_data4 varchar(15),
    cus_call_data5 varchar(15),
    cus_call_data6 varchar(15),
    cus_call_data7 varchar(15),
    time_from1 time,
    time_from2 time,
    time_from3 time,
    time_from4 time,
    time_from5 time,
    time_from6 time,
    time_from7 time,
    time_to1 time,
    time_to2 time,
    time_to3 time,
    time_to4 time,
    time_to5 time,
    time_to6 time,
    time_to7 time,
    CONSTRAINT pk_customer PRIMARY KEY (cus_serial)
);

-- customer_comapny (48 columns)
CREATE TABLE customer_comapny (
    com_code char(3) NOT NULL,
    cus_serial double precision NOT NULL,
    cuscomp_total_credit_cash numeric(15,5),
    cuscomp_total_debit_cash numeric(15,5),
    cuscomp_total_credit_paper numeric(15,5),
    cuscomp_total_debit_paper numeric(15,5),
    cuscomp_total_disc_for_custome numeric(15,5),
    cuscomp_balance_0 numeric(15,5),
    cuscomp_balance_1 numeric(15,5),
    cuscomp_balance_2 numeric(15,5),
    cuscomp_balance_3 numeric(15,5),
    cuscomp_balance_4 numeric(15,5),
    cuscomp_balance_5 numeric(15,5),
    cuscomp_balance_6 numeric(15,5),
    cuscomp_balance_7 numeric(15,5),
    cuscomp_balance_8 numeric(15,5),
    cuscomp_balance_9 numeric(15,5),
    cuscomp_balance_10 numeric(15,5),
    cuscomp_balance_11 numeric(15,5),
    cuscomp_balance_12 numeric(15,5),
    resp_manager varchar(60),
    payment_method char(1),
    working_time char(1),
    invoice_attention char(1),
    sales_certification char(1),
    cus_bank varchar(60),
    gl_code char(30),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    ven_serial double precision,
    status_flag char(1),
    chrt_serial double precision,
    cuscomp_total_goods_in numeric(15,5),
    cuscomp_total_goods_out numeric(15,5),
    cuscomp_last_month numeric(2),
    cuscomp_last_year char(11),
    sal_sal_serial double precision,
    dist_sal_serial double precision,
    first_rec_date timestamp,
    last_visit_date timestamp,
    last_counter_rd varchar(60),
    cc_total_copon numeric(15,5) DEFAULT 0,
    total_cobons numeric(15,5) DEFAULT 0,
    cc_fcs_serial double precision,
    cus_target numeric(15,5),
    cus_minimum_charge numeric(15,5),
    CONSTRAINT pk_customer_comapny PRIMARY KEY (com_code, cus_serial)
);

-- customer_complain_inquire (14 columns)
CREATE TABLE customer_complain_inquire (
    com_code char(3) NOT NULL,
    doc_type char(1) NOT NULL,
    doc_serial double precision NOT NULL,
    cus_serial double precision NOT NULL,
    doc_date date NOT NULL,
    doc_category char(3),
    doc_subject varchar(100),
    doc_action varchar(100),
    doc_status char(1) DEFAULT 'N',
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    creation_type char(1),
    CONSTRAINT pk_customer_complain_inquire PRIMARY KEY (com_code, doc_type, doc_serial)
);

-- customer_ext (21 columns)
CREATE TABLE customer_ext (
    cus_serial double precision NOT NULL,
    birth_date date,
    address_2 varchar(100),
    address_3 varchar(100),
    address_4 varchar(100),
    title varchar(40),
    gender char(1),
    social_status char(1),
    marriage_date date,
    class char(2),
    pref_sub char(3),
    notes varchar(100),
    last_contact timestamp,
    main_cust_relation char(2),
    sec_insert_uid char(8),
    sec_insert_date timestamp,
    sec_update_uid char(8),
    sec_update_date timestamp,
    jt_code char(3) NOT NULL,
    cus_email varchar(100),
    deal_start_date date,
    CONSTRAINT pk_customer_ext PRIMARY KEY (cus_serial)
);

-- customer_item_group_discount (18 columns)
CREATE TABLE customer_item_group_discount (
    cus_serial double precision NOT NULL,
    com_code char(3) NOT NULL,
    cidg_date timestamp NOT NULL,
    mlv_code_l1 char(3),
    mlv_code_l2 char(3),
    mlv_code_l3 char(3),
    mlv_code_l4 char(3),
    mlv_code_l5 char(3),
    mlv_code_l6 char(3),
    prt_code char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    over_qty numeric(15,5),
    over_value numeric(15,5),
    discount_percent numeric(4,2),
    discount_value numeric(15,5),
    CONSTRAINT pk_customer_item_group_discount PRIMARY KEY (cus_serial, com_code, cidg_date)
);

-- customer_open_bal (9 columns)
CREATE TABLE customer_open_bal (
    cus_serial double precision NOT NULL,
    com_code char(3) NOT NULL,
    cob_date timestamp NOT NULL,
    chrt_serial double precision,
    cob_debit_amount numeric(15,5),
    cob_credit_amount numeric(15,5),
    cob_base_debit_amount numeric(15,5),
    cob_base_credit_amount numeric(15,5),
    cob_posted_flag char(1),
    CONSTRAINT pk_customer_open_bal PRIMARY KEY (cus_serial, com_code)
);

-- datawindow_character (16 columns)
CREATE TABLE datawindow_character (
    dw_name char(64) NOT NULL,
    dw_user_id char(8) NOT NULL,
    dw_col_name char(64) NOT NULL,
    dw_col_order real DEFAULT 0,
    dw_col_width real DEFAULT 0,
    dw_col_alignment char(1),
    dw_col_height real DEFAULT 0,
    dw_font_height real DEFAULT 0,
    dw_col_visible char(1) NOT NULL,
    dw_col_required char(1) NOT NULL,
    dw_col_text_color real DEFAULT 0,
    dw_col_back_color real DEFAULT 0,
    dw_font_weight real DEFAULT 0,
    dw_col_row_no real DEFAULT 0,
    dw_col_y real DEFAULT 0,
    dw_col_x real DEFAULT 0,
    CONSTRAINT pk_datawindow_character PRIMARY KEY (dw_name, dw_user_id, dw_col_name)
);

-- demand_report_header (9 columns)
CREATE TABLE demand_report_header (
    com_code char(3) NOT NULL,
    dem_demand_serial double precision NOT NULL,
    dem_demand_date date,
    dem_demand_total_number_of_items integer,
    dem_fiscal_year char(11) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_demand_report_header PRIMARY KEY (com_code, dem_demand_serial, dem_fiscal_year)
);

-- demand_report_items (13 columns)
CREATE TABLE demand_report_items (
    dem_demand_serial double precision NOT NULL,
    itm_serial double precision NOT NULL,
    dmi_quantity_required numeric(15,5),
    dmi_quantity_approved numeric(15,5),
    dmi_quantity_po numeric(15,5),
    dmi_last_purchase_price numeric(15,5),
    dmi_avrage_cost numeric(15,5),
    com_code char(3) NOT NULL,
    dem_fiscal_year char(11) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_demand_report_items PRIMARY KEY (dem_demand_serial, itm_serial, com_code, dem_fiscal_year)
);

-- demand_report_req (9 columns)
CREATE TABLE demand_report_req (
    com_code char(3) NOT NULL,
    dem_demand_serial double precision NOT NULL,
    req_serial double precision,
    dem_fiscal_year char(11) NOT NULL,
    req_fisical_year char(11),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_demand_report_req PRIMARY KEY (com_code, dem_demand_serial, dem_fiscal_year)
);

-- demand_report_vendors (14 columns)
CREATE TABLE demand_report_vendors (
    com_code char(3) NOT NULL,
    dem_demand_serial double precision NOT NULL,
    ven_serial double precision,
    po_serial double precision,
    dmv_quantity_po numeric(15,5),
    dmv_po_date date,
    dmv_delivery_date date,
    dmv_delivery_location char(15),
    dem_fiscal_year char(11) NOT NULL,
    po_fiscal_year char(11),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_demand_report_vendors PRIMARY KEY (com_code, dem_demand_serial, dem_fiscal_year)
);

-- diseases (10 columns)
CREATE TABLE diseases (
    dis_serial double precision NOT NULL,
    dis_code char(8),
    dis_name_1 varchar(60),
    dis_name_2 varchar(60),
    dis_type char(1),
    dis_notes varchar(100),
    sec_insert_uid char(8),
    sec_insert_date timestamp,
    sec_update_uid char(8),
    sec_update_date timestamp,
    CONSTRAINT pk_diseases PRIMARY KEY (dis_serial)
);

-- drug_interaction_item (7 columns)
CREATE TABLE drug_interaction_item (
    itm_base_serial double precision NOT NULL,
    itm_interaction_serial double precision NOT NULL,
    iti_remarks varchar(100),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_drug_interaction_item PRIMARY KEY (itm_base_serial, itm_interaction_serial)
);

-- dw_column_specs (5 columns)
CREATE TABLE dw_column_specs (
    ds_dwo_name varchar(60) NOT NULL,
    dcs_column_name char(60) NOT NULL,
    cho_ds_dwo_name varchar(60),
    chs_choice_code varchar(30),
    dcs_sensitivity char(1),
    CONSTRAINT pk_dw_column_specs PRIMARY KEY (ds_dwo_name, dcs_column_name)
);

-- dw_specs (2 columns)
CREATE TABLE dw_specs (
    ds_dwo_name varchar(60) NOT NULL,
    ds_first_column varchar(60) NOT NULL,
    CONSTRAINT pk_dw_specs PRIMARY KEY (ds_dwo_name)
);

-- education_sepc (22 columns)
CREATE TABLE education_sepc (
    edu_code_l1 char(3) NOT NULL,
    edu_code_l2 char(3) NOT NULL,
    edu_code_l3 char(3) NOT NULL,
    edu_code_l4 char(3) NOT NULL,
    edu_code_l5 char(3) NOT NULL,
    edu_code_l6 char(3) NOT NULL,
    edu_parent_code_l1 char(3),
    edu_parent_code_l2 char(3),
    edu_parent_code_l3 char(3),
    edu_parent_code_l4 char(3),
    edu_parent_code_l5 char(3),
    edu_parent_code_l6 char(3),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    mlv_name_l1 varchar(60) NOT NULL,
    mlv_name_l2 varchar(60),
    mlv_children double precision NOT NULL,
    mlv_user_code char(20),
    mlv_remarks varchar(100),
    used_flag char(1),
    CONSTRAINT pk_education_sepc PRIMARY KEY (edu_code_l1, edu_code_l2, edu_code_l3, edu_code_l4, edu_code_l5, edu_code_l6)
);

-- emp_all_ded (9 columns)
CREATE TABLE emp_all_ded (
    com_code char(3) NOT NULL,
    em_code char(6) NOT NULL,
    adg_code char(3) NOT NULL,
    ad_code char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    ead_value numeric(10,2) NOT NULL,
    CONSTRAINT pk_emp_all_ded PRIMARY KEY (com_code, em_code, adg_code, ad_code)
);

-- emp_all_ded_edit_value (10 columns)
CREATE TABLE emp_all_ded_edit_value (
    com_code char(3) NOT NULL,
    em_code char(6) NOT NULL,
    adg_group char(3) NOT NULL,
    ad_group char(3) NOT NULL,
    ead_date timestamp NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    ead_value numeric(10,2),
    CONSTRAINT pk_emp_all_ded_edit_value PRIMARY KEY (com_code, em_code, adg_group, ad_group, ead_date)
);

-- emp_banks (11 columns)
CREATE TABLE emp_banks (
    com_code char(3) NOT NULL,
    em_code char(6) NOT NULL,
    eb_serial double precision NOT NULL,
    bnk_code char(3) NOT NULL,
    cur_code char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    eb_factor numeric(5,2) NOT NULL,
    eb_bank_no varchar(30),
    CONSTRAINT pk_emp_banks PRIMARY KEY (com_code, em_code, eb_serial)
);

-- emp_benefits (10 columns)
CREATE TABLE emp_benefits (
    com_code char(3) NOT NULL,
    em_code char(6) NOT NULL,
    b_code char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    eb_get_date timestamp,
    eb_status char(1),
    eb_return_date timestamp,
    CONSTRAINT pk_emp_benefits PRIMARY KEY (com_code, em_code, b_code)
);

-- emp_holiday_balance (8 columns)
CREATE TABLE emp_holiday_balance (
    com_code char(3) NOT NULL,
    em_code char(6) NOT NULL,
    year_no integer NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    balance numeric(5,2),
    CONSTRAINT pk_emp_holiday_balance PRIMARY KEY (com_code, em_code, year_no)
);

-- emp_holiday_ob (8 columns)
CREATE TABLE emp_holiday_ob (
    eho_serial double precision NOT NULL,
    com_code char(3),
    em_code char(6),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    holiday_ob numeric(5,2),
    CONSTRAINT pk_emp_holiday_ob PRIMARY KEY (eho_serial)
);

-- emp_medical_ins (8 columns)
CREATE TABLE emp_medical_ins (
    com_code char(3) NOT NULL,
    em_code char(6) NOT NULL,
    cmi_serial double precision NOT NULL,
    emi_date timestamp NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_emp_medical_ins PRIMARY KEY (com_code, em_code, cmi_serial, emi_date)
);

-- emp_temp_table2 (16 columns)
CREATE TABLE emp_temp_table2 (
    ett_serial double precision NOT NULL,
    com_code char(3) NOT NULL,
    em_code char(6) NOT NULL,
    cur_code char(3),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    ett_name varchar(40),
    ett_div varchar(60),
    ett_dep varchar(60),
    ett_sec varchar(60),
    ett_cc varchar(60),
    ett_it_code char(3),
    ett_pay_percent numeric(3),
    ett_gr_code char(3),
    CONSTRAINT pk_emp_temp_table2 PRIMARY KEY (ett_serial)
);

-- emp_working_calender (8 columns)
CREATE TABLE emp_working_calender (
    com_code char(3) NOT NULL,
    wc_code char(3) NOT NULL,
    em_code char(6) NOT NULL,
    ewc_date timestamp NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_emp_working_calender PRIMARY KEY (com_code, wc_code, em_code, ewc_date)
);

-- employee (68 columns)
CREATE TABLE employee (
    com_code char(3) NOT NULL,
    em_code char(6) NOT NULL,
    em_name_l1 varchar(60) NOT NULL,
    em_name_l2 varchar(60),
    ccc_cost_serial double precision,
    ss_code char(3),
    n_code char(3),
    jt_code char(3),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    em_insure_no varchar(30),
    em_birth_date timestamp,
    em_hire_date timestamp,
    em_resignation_date timestamp,
    org_code_l1 char(3) NOT NULL,
    org_code_l2 char(3) NOT NULL,
    org_code_l3 char(3) NOT NULL,
    org_code_l4 char(3) NOT NULL,
    org_code_l5 char(3) NOT NULL,
    org_code_l6 char(3) NOT NULL,
    cur_code char(3),
    em_born_in varchar(60),
    em_id_code_no varchar(20),
    em_id_issued_from varchar(20),
    em_suggested_increase numeric(15,5),
    em_remarks varchar(100),
    em_unit char(1),
    em_deserve_over_time char(1),
    em_treatment_type char(1),
    em_salary_time char(1),
    em_health_insure_no varchar(20),
    em_employee_type char(1),
    em_salary_period char(1),
    chrm_code char(3),
    em_holiday_balance numeric(5,2),
    em_holiday_year numeric(5,2),
    em_f_working_year integer,
    em_last_h_year integer,
    lc_code char(3),
    em_holiday_ob numeric(5,2),
    gr_code char(3),
    it_code char(3),
    em_salary_factor numeric(5,2),
    em_address_l1 varchar(100),
    em_off_location_l1 varchar(100),
    em_police_st_l1 varchar(50),
    em_governerate_l1 varchar(50),
    em_contract_period integer,
    em_contract_date timestamp,
    em_address_l2 varchar(100),
    em_off_location_l2 varchar(100),
    em_police_st_l2 varchar(100),
    em_governerate_l2 varchar(100),
    edu_code_l1 char(3),
    edu_code_l2 char(3),
    edu_code_l3 char(3),
    edu_code_l4 char(3),
    edu_code_l5 char(3),
    edu_code_l6 char(3),
    em_serial double precision,
    em_sex char(1),
    em_insur_str_date timestamp,
    em_insur_end_date timestamp,
    em_telephone varchar(40),
    em_mail varchar(100),
    em_fax varchar(40),
    CONSTRAINT pk_employee PRIMARY KEY (com_code, em_code)
);

-- equation_in_parameters (13 columns)
CREATE TABLE equation_in_parameters (
    com_code char(3) NOT NULL,
    mod_module_id char(10) NOT NULL,
    mtt_trans_type_1 char(2) NOT NULL,
    mtt_trans_type_2 char(2) NOT NULL,
    in_dwcol_name varchar(60) NOT NULL,
    in_name_1 varchar(60),
    in_name_2 varchar(60),
    trans_equation_dwobject varchar(60) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    in_serial double precision,
    CONSTRAINT pk_equation_in_parameters PRIMARY KEY (com_code, mod_module_id, mtt_trans_type_1, mtt_trans_type_2, in_dwcol_name, trans_equation_dwobject)
);

-- equation_setup (19 columns)
CREATE TABLE equation_setup (
    com_code char(3) NOT NULL,
    mod_module_id char(10) NOT NULL,
    mtt_trans_type_1 char(2) NOT NULL,
    mtt_trans_type_2 char(2) NOT NULL,
    mtgl_serial double precision NOT NULL,
    equation_type char(1) NOT NULL,
    equation_expression varchar(1000),
    equation_name_1 varchar(60),
    equation_name_2 varchar(60),
    equation_show char(1),
    equation_dwcol_name varchar(60),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    equation_expression_name_1 varchar(1000),
    equation_expression_name_2 varchar(1000),
    gia_serial integer,
    mtgl_calc_type char(1),
    CONSTRAINT pk_equation_setup PRIMARY KEY (com_code, mod_module_id, mtt_trans_type_1, mtt_trans_type_2, mtgl_serial, equation_type)
);

-- equation_setup_journal (14 columns)
CREATE TABLE equation_setup_journal (
    com_code char(3) NOT NULL,
    mod_module_id char(10) NOT NULL,
    mtt_trans_type_1 char(2) NOT NULL,
    mtt_trans_type_2 char(2) NOT NULL,
    equation_type char(1) NOT NULL,
    mtgl_serial double precision NOT NULL,
    setup_change_date timestamp NOT NULL,
    setup_change_description varchar(200) NOT NULL,
    setup_change_uid varchar(8) NOT NULL,
    sec_update_uid varchar(8) NOT NULL,
    sec_update_date timestamp NOT NULL,
    sec_insert_uid varchar(8) NOT NULL,
    sec_insert_date timestamp NOT NULL,
    old_equation_expression varchar(1000),
    CONSTRAINT pk_equation_setup_journal PRIMARY KEY (com_code, mod_module_id, mtt_trans_type_1, mtt_trans_type_2, equation_type, mtgl_serial, setup_change_date, setup_change_uid)
);

-- fa_asset_card (34 columns)
CREATE TABLE fa_asset_card (
    com_code char(3) NOT NULL,
    fa_as_serial double precision NOT NULL,
    fa_as_code char(30) NOT NULL,
    fa_as_name_1 varchar(60),
    fa_as_name_2 varchar(60),
    fa_glasac_chart_serial double precision NOT NULL,
    fa_model varchar(30),
    fa_producer_name varchar(60),
    fa_producer_address varchar(60),
    fa_asset_life1 numeric(15,5),
    fa_prod_capacity varchar(30),
    fa_asset_life2 numeric(15,5),
    fa_ascl_serial double precision NOT NULL,
    fa_dep_months numeric(15,5),
    cur_code char(3),
    fa_as_value numeric(15,5),
    fa_as_dep_value numeric(15,5),
    fa_as_current_value numeric(15,5),
    fa_cumdep_chart_serial double precision NOT NULL,
    fa_expdep_chart_serial double precision NOT NULL,
    fa_place_chart_serial double precision NOT NULL,
    fa_asscont_chart_serial double precision NOT NULL,
    fa_cumdep_value numeric(15,5),
    fa_total_expenses numeric(15,5),
    fa_total_income numeric(15,5),
    used_flag char(1),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    fa_as_subserial_serial double precision,
    fa_purchase_tax_perc numeric(6,4),
    fa_sales_tax_perc numeric(6,4),
    fa_dep_perc numeric(6,4),
    CONSTRAINT pk_fa_asset_card PRIMARY KEY (com_code, fa_as_serial)
);

-- fa_asset_class (51 columns)
CREATE TABLE fa_asset_class (
    com_code char(3) NOT NULL,
    fa_serial double precision NOT NULL,
    fa_ascl_code char(30) NOT NULL,
    fa_ascl_name varchar(60) NOT NULL,
    fa_glasac_main_sub char(1) NOT NULL,
    fa_glasac_chart_serial double precision,
    fa_glasac_tree_code_l1 char(3),
    fa_glasac_tree_code_l2 char(3),
    fa_glasac_tree_code_l3 char(3),
    fa_glasac_tree_code_l4 char(3),
    fa_glasac_tree_code_l5 char(3),
    fa_glasac_tree_code_l6 char(3),
    fa_cumdep_main_sub char(1) NOT NULL,
    fa_cumdep_chart_serial double precision,
    fa_cumdep_tree_code_l1 char(3),
    fa_cumdep_tree_code_l2 char(3),
    fa_cumdep_tree_code_l3 char(3),
    fa_cumdep_tree_code_l4 char(3),
    fa_cumdep_tree_code_l5 char(3),
    fa_cumdep_tree_code_l6 char(3),
    fa_expdep_main_sub char(1) NOT NULL,
    fa_expdep_chart_serial double precision,
    fa_expdep_tree_code_l1 char(3),
    fa_expdep_tree_code_l2 char(3),
    fa_expdep_tree_code_l3 char(3),
    fa_expdep_tree_code_l4 char(3),
    fa_expdep_tree_code_l5 char(3),
    fa_expdep_tree_code_l6 char(3),
    fa_place_main_sub char(1) NOT NULL,
    fa_place_chart_serial double precision,
    fa_place_tree_code_l1 char(3),
    fa_place_tree_code_l2 char(3),
    fa_place_tree_code_l3 char(3),
    fa_place_tree_code_l4 char(3),
    fa_place_tree_code_l5 char(3),
    fa_place_tree_code_l6 char(3),
    fa_asscont_main_sub char(1) NOT NULL,
    fa_asscont_chart_serial double precision,
    fa_asscont_tree_code_l1 char(3),
    fa_asscont_tree_code_l2 char(3),
    fa_asscont_tree_code_l3 char(3),
    fa_asscont_tree_code_l4 char(3),
    fa_asscont_tree_code_l5 char(3),
    fa_asscont_tree_code_l6 char(3),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    used_flag char(1),
    fa_ascl_name_2 varchar(60),
    flag_status char(1),
    CONSTRAINT pk_fa_asset_class PRIMARY KEY (com_code, fa_serial)
);

-- fa_asset_serials (3 columns)
CREATE TABLE fa_asset_serials (
    com_code char(3) NOT NULL,
    table_name varchar(30) NOT NULL,
    serial double precision NOT NULL,
    CONSTRAINT pk_fa_asset_serials PRIMARY KEY (com_code, table_name)
);

-- fa_asset_setup (17 columns)
CREATE TABLE fa_asset_setup (
    com_code char(3) NOT NULL,
    year_days_no integer,
    year_months_no integer,
    month_days_no integer,
    start_date_mode char(1),
    no_life_dep_perc numeric(6,4),
    allowed_before_days_no integer,
    allowed_after_days_no integer,
    current_dep_date timestamp,
    last_as_subserial_value numeric(15,5),
    repeat_dep_mode char(1),
    dep_post_flag char(1),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    supplier_asset double precision,
    CONSTRAINT pk_fa_asset_setup PRIMARY KEY (com_code)
);

-- fa_asset_trans_detail (53 columns)
CREATE TABLE fa_asset_trans_detail (
    com_code char(3) NOT NULL,
    store_code char(3) NOT NULL,
    fah_doc_fiscal_year char(11) NOT NULL,
    fah_trans_type1 char(2) NOT NULL,
    fah_trans_type2 char(2) NOT NULL,
    fah_doc_serial double precision NOT NULL,
    fad_serial double precision NOT NULL,
    fa_as_serial double precision NOT NULL,
    fa_as_subserial varchar(30),
    fad_trans_qty numeric(15,5),
    fad_unit_price numeric(15,5),
    fad_discount numeric(15,5),
    fad_sales_tax numeric(15,5),
    fad_other_tax numeric(15,5),
    fad_other_cost numeric(15,5),
    fad_custom numeric(15,5),
    fad_old_qty numeric(15,5),
    fad_old_unit_price numeric(15,5),
    fad_cost_value numeric(15,5),
    ccc_cost_serial double precision,
    fa_as_subserial_qty_in numeric(15,5),
    fa_as_subserial_qty_out numeric(15,5),
    fa_as_subserial_status char(1),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    fad_item_value numeric(15,5),
    fa_as_subserial_cumdep numeric(15,5),
    fa_as_subserial_d_asset_exp numeric(15,5),
    fa_as_subserial_c_asset_exp numeric(15,5),
    fa_as_subserial_d_other_exp numeric(15,5),
    fa_as_subserial_c_other_exp numeric(15,5),
    fa_from_last_cost_serial double precision,
    fad_remarks varchar(60),
    fad_chart_serial double precision,
    fa_as_subserial_dep_perc numeric(6,4),
    fa_as_subserial_exp_cumdep numeric(15,5),
    fa_as_subserial_start_date timestamp,
    fa_as_subserial_last_price numeric(15,5),
    fa_as_subserial_asscont numeric(15,5),
    prev_store_code char(3),
    prev_fah_doc_fiscal_year char(11),
    prev_fah_trans_type1 char(2),
    prev_fah_trans_type2 char(2),
    prev_fah_doc_serial double precision,
    prev_fad_serial double precision,
    next_store_code char(3),
    next_fah_doc_fiscal_year char(11),
    next_fah_trans_type1 char(2),
    next_fah_trans_type2 char(2),
    next_fah_doc_serial double precision,
    next_fad_serial double precision,
    CONSTRAINT pk_fa_asset_trans_detail PRIMARY KEY (com_code, store_code, fah_doc_fiscal_year, fah_trans_type1, fah_trans_type2, fah_doc_serial, fad_serial)
);

-- fa_asset_trans_header (20 columns)
CREATE TABLE fa_asset_trans_header (
    com_code char(3) NOT NULL,
    store_code char(3) NOT NULL,
    fah_doc_fiscal_year char(11) NOT NULL,
    fah_trans_type1 char(2) NOT NULL,
    fah_trans_type2 char(2) NOT NULL,
    fah_doc_serial double precision NOT NULL,
    fah_trans_doc_no double precision NOT NULL,
    fah_trans_doc_date timestamp NOT NULL,
    fah_post_date timestamp,
    fah_ven_serial double precision,
    fah_cus_serial double precision,
    fah_inv_no double precision,
    fah_inv_date timestamp,
    fah_return_fiscal_year char(11),
    cur_code char(3),
    exchange_rate numeric(16,6),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_fa_asset_trans_header PRIMARY KEY (com_code, store_code, fah_doc_fiscal_year, fah_trans_type1, fah_trans_type2, fah_doc_serial)
);

-- fa_dep_journal_voucher_detail (25 columns)
CREATE TABLE fa_dep_journal_voucher_detail (
    com_code char(3) NOT NULL,
    jvh_doc_fiscal_year char(11) NOT NULL,
    jvh_trans_type1 char(2) NOT NULL,
    jvh_trans_type2 char(2) NOT NULL,
    jvh_doc_serial double precision NOT NULL,
    jvd_serial integer NOT NULL,
    debit_chrt_serial double precision,
    credit_chrt_serial double precision,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    jvd_debit_flag_type char(2),
    jvd_debit_flag char(2),
    jvd_debit_code_serial double precision,
    jvd_debit_amount numeric(15,5),
    jvd_credit_flag_type char(2),
    jvd_credit_flag char(2),
    jvd_credit_code_serial double precision,
    jvd_credit_amount numeric(15,5),
    ccc_cost_serial double precision,
    jvd_debit_code varchar(30),
    jvd_credit_code varchar(30),
    right_ccc_cost_serial double precision,
    jvd_notes varchar(500),
    CONSTRAINT pk_fa_dep_journal_voucher_detail PRIMARY KEY (com_code, jvh_doc_fiscal_year, jvh_trans_type1, jvh_trans_type2, jvh_doc_serial, jvd_serial)
);

-- fiat_table (7 columns)
CREATE TABLE fiat_table (
    ft_value numeric(7) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    ft_desc varchar(20),
    fl_lang char(3),
    CONSTRAINT pk_fiat_table PRIMARY KEY (ft_value)
);

-- financial_claim_setup (29 columns)
CREATE TABLE financial_claim_setup (
    com_code char(3) NOT NULL,
    fcs_serial double precision NOT NULL,
    fcs_code varchar(50) NOT NULL,
    fcs_name_l1 varchar(50) NOT NULL,
    fcs_name_l2 varchar(50),
    fcs_end_of_month integer NOT NULL,
    fcs_method1_name varchar(50) NOT NULL,
    fcs_method1_sign integer NOT NULL,
    fcs_method1_percent decimal(6,2) NOT NULL,
    fcs_method2_name varchar(50),
    fcs_method2_sign integer,
    fcs_method2_percent decimal(6,2),
    fcs_method3_name varchar(50),
    fcs_method3_sign integer,
    fcs_method3_percent decimal(6,2),
    fcs_method4_name varchar(50),
    fcs_method4_sign integer,
    fcs_method4_percent decimal(6,2),
    fcs_method5_name varchar(50),
    fcs_method5_sign integer,
    fcs_method5_percent decimal(6,2),
    fcs_method6_name varchar(50),
    fcs_method6_sign integer,
    fcs_method6_percent decimal(6,2),
    fcs_deactivate_flag char(1),
    sec_insert_date timestamp NOT NULL,
    sec_insert_uid varchar(8) NOT NULL,
    sec_update_date timestamp NOT NULL,
    sec_update_uid varchar(8) NOT NULL,
    CONSTRAINT pk_financial_claim_setup PRIMARY KEY (fcs_serial)
);

-- foad (9 columns)
CREATE TABLE foad (
    food_code char(4) NOT NULL,
    food_name1 varchar(60),
    food_name2 varchar(60),
    sec_update_uid char(4),
    sec_update_date integer,
    sec_insert_uid char(4),
    sec_insert_date integer,
    x1 integer NOT NULL,
    x2 integer,
    CONSTRAINT pk_foad PRIMARY KEY (food_code)
);

-- food (7 columns)
CREATE TABLE food (
    food_code char(4) NOT NULL,
    food_name1 varchar(60),
    food_name2 varchar(60),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_food PRIMARY KEY (food_code)
);

-- food_drug_interaction (7 columns)
CREATE TABLE food_drug_interaction (
    food_code char(4) NOT NULL,
    itm_serial double precision NOT NULL,
    remarks varchar(100),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_food_drug_interaction PRIMARY KEY (food_code, itm_serial)
);

-- future_menus (26 columns)
CREATE TABLE future_menus (
    fum_code_l1 char(3) NOT NULL,
    fum_code_l2 char(3) NOT NULL,
    fum_code_l3 char(3) NOT NULL,
    fum_code_l4 char(3) NOT NULL,
    fum_code_l5 char(3) NOT NULL,
    fum_code_l6 char(3) NOT NULL,
    fum_parent_code_l1 char(3),
    fum_parent_code_l2 char(3),
    fum_parent_code_l3 char(3),
    fum_parent_code_l4 char(3),
    fum_parent_code_l5 char(3),
    fum_parent_code_l6 char(3),
    mlv_name_l1 varchar(60) NOT NULL,
    mlv_name_l2 varchar(60),
    mlv_children double precision NOT NULL,
    mlv_user_code char(20),
    mlv_remarks varchar(100),
    mlv_remarks1 varchar(100),
    mlv_remarks2 varchar(100),
    mlv_remarks3 varchar(100),
    mlv_flag1 char(1),
    mlv_flag2 char(1),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_future_menus PRIMARY KEY (fum_code_l1, fum_code_l2, fum_code_l3, fum_code_l4, fum_code_l5, fum_code_l6)
);

-- general_rule (57 columns)
CREATE TABLE general_rule (
    com_code char(3) NOT NULL,
    gr_code char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    gr_name_l1 varchar(60) NOT NULL,
    gr_name_l2 varchar(60),
    gr_month_no_days numeric(2),
    gr_month_no_hours numeric(4),
    gr_day_no_hours numeric(2),
    gr_trainning_period numeric(2),
    gr_over_time1 char(1),
    gr_no_hours1 integer,
    gr_over_time2 char(1),
    gr_no_hours2 integer,
    gr_over_time3 char(1),
    gr_no_hours3 integer,
    gr_month_last_day integer,
    gr_delay_time1 char(1),
    gr_delay_time2 char(1),
    gr_delay_time3 char(1),
    gr_delay_hours1 integer,
    gr_delay_hours2 integer,
    gr_delay_hours3 integer,
    gr_over_factor1 numeric(5,2),
    gr_over_factor2 numeric(5,2),
    gr_over_factor3 numeric(5,2),
    gr_delay_factor1 numeric(5,2),
    gr_delay_factor2 numeric(5,2),
    gr_delay_factor3 numeric(5,2),
    gr_flag char(1),
    gr_factor numeric(5,2),
    gr_time1 time,
    gr_time2 time,
    gr_number1 double precision,
    gr_number2 double precision,
    gr_number3 double precision,
    gr_number4 double precision,
    gr_number5 double precision,
    gr_str1 varchar(100),
    gr_str2 varchar(100),
    gr_str3 varchar(100),
    gr_str4 varchar(100),
    gr_str5 varchar(100),
    gr_str6 varchar(100),
    gr_date1 timestamp,
    gr_date2 timestamp,
    gr_dec1 numeric(15,5),
    gr_dec2 numeric(15,5),
    gr_dec3 numeric(15,5),
    gr_dec4 numeric(15,5),
    gr_dec5 numeric(15,5),
    gr_dec6 numeric(15,5),
    gr_chr1 char(1),
    gr_chr2 char(1),
    gr_chr3 char(1),
    CONSTRAINT pk_general_rule PRIMARY KEY (com_code, gr_code)
);

-- gifts_and_bonus (22 columns)
CREATE TABLE gifts_and_bonus (
    com_code char(3) NOT NULL,
    adg_code char(3) NOT NULL,
    ad_code char(3) NOT NULL,
    gab_date timestamp NOT NULL,
    org_code_l1 char(3),
    org_code_l2 char(3),
    org_code_l3 char(3),
    org_code_l4 char(3),
    org_code_l5 char(3),
    org_code_l6 char(3),
    gab_days_count integer,
    gab_max_limit numeric(8,2),
    gab_min_limit numeric(8,2),
    gab_basic_or_total char(1),
    gab_month_count integer,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    gab_payslip_flag char(1),
    gab_value_dates_flag char(1),
    gab_value numeric(15,5),
    CONSTRAINT pk_gifts_and_bonus PRIMARY KEY (com_code, adg_code, ad_code, gab_date)
);

-- gl_balance_sheet_calc (16 columns)
CREATE TABLE gl_balance_sheet_calc (
    com_code char(3) NOT NULL,
    bss_serial integer NOT NULL,
    bsc_counter integer NOT NULL,
    mlv_code_l1 char(3),
    mlv_code_l2 char(3),
    mlv_code_l3 char(3),
    mlv_code_l4 char(3),
    mlv_code_l5 char(3),
    mlv_code_l6 char(3),
    bsc_operator char(1),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    bss_type char(1) NOT NULL,
    chrt_serial double precision,
    CONSTRAINT pk_gl_balance_sheet_calc PRIMARY KEY (com_code, bss_serial, bsc_counter, bss_type)
);

-- gl_balance_sheet_setup (31 columns)
CREATE TABLE gl_balance_sheet_setup (
    com_code char(3) NOT NULL,
    bss_serial integer NOT NULL,
    mlv_code_l1 char(3),
    mlv_code_l2 char(3),
    mlv_code_l3 char(3),
    mlv_code_l4 char(3),
    mlv_code_l5 char(3),
    mlv_code_l6 char(3),
    bss_desc_l1 varchar(60),
    bss_desc_l2 varchar(60),
    bss_header char(1),
    bss_displayed char(1),
    bss_display_total char(1),
    bss_comptued char(1),
    bss_parent_serial integer,
    bss_parent_serial6 integer,
    bss_parent_serial5 integer,
    bss_parent_serial4 integer,
    bss_parent_serial3 integer,
    bss_parent_serial2 integer,
    bss_parent_serial1 integer,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    bss_type char(1) NOT NULL,
    bss_item_no integer,
    bss_from_tree char(1),
    bss_d_c_flag char(1),
    bss_total_flag char(1),
    bss_total_value_flag char(1),
    CONSTRAINT pk_gl_balance_sheet_setup PRIMARY KEY (com_code, bss_serial, bss_type)
);

-- gl_balance_sheet_setup_detail (6 columns)
CREATE TABLE gl_balance_sheet_setup_detail (
    com_code char(3) NOT NULL,
    bss_serial integer NOT NULL,
    bss_type char(1) NOT NULL,
    bssd_year integer NOT NULL,
    bssd_month integer NOT NULL,
    bssd_value numeric(15,5),
    CONSTRAINT pk_gl_balance_sheet_setup_detail PRIMARY KEY (com_code, bss_serial, bss_type, bssd_year, bssd_month)
);

-- gl_bank_detail_summary (17 columns)
CREATE TABLE gl_bank_detail_summary (
    bat_code char(3) NOT NULL,
    bnk_code char(3) NOT NULL,
    com_code char(3) NOT NULL,
    cur_code char(3) NOT NULL,
    chb_bank_account_number varchar(30) NOT NULL,
    glbd_fiscal_year char(11) NOT NULL,
    glbd_month integer NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    glbd_cash_in numeric(15,5),
    glbd_cash_out numeric(15,5),
    glbd_paper_in numeric(15,5),
    glbd_paper_out numeric(15,5),
    calendar_year numeric(4),
    calendar_month numeric(2),
    CONSTRAINT pk_gl_bank_detail_summary PRIMARY KEY (bat_code, bnk_code, com_code, cur_code, chb_bank_account_number, glbd_fiscal_year, glbd_month)
);

-- gl_budget (10 columns)
CREATE TABLE gl_budget (
    com_code char(3) NOT NULL,
    chrt_serial double precision NOT NULL,
    b_fiscal_year char(11) NOT NULL,
    b_month smallint NOT NULL,
    b_budget_amnt numeric(15,5),
    b_budget_base_amnt numeric(15,5),
    b_actual_amnt numeric(15,5),
    b_actual_base_amnt numeric(15,5),
    b_calendar_year numeric(4),
    b_calendar_month numeric(2),
    CONSTRAINT pk_gl_budget PRIMARY KEY (com_code, chrt_serial, b_fiscal_year, b_month)
);

-- gl_cost_center_detail (18 columns)
CREATE TABLE gl_cost_center_detail (
    com_code char(3) NOT NULL,
    cur_code char(3) NOT NULL,
    glcc_fiscal_year char(11) NOT NULL,
    glcc_month integer NOT NULL,
    mod_module_id char(10) NOT NULL,
    mtt_trans_type_1 char(2) NOT NULL,
    mtt_trans_type_2 char(2) NOT NULL,
    ccc_cost_serial double precision NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    ccd_debit_amount numeric(15,5),
    ccd_credit_amount numeric(15,5),
    calendar_year numeric(4),
    calendar_month numeric(2),
    ccd_debit_base_amount numeric(15,5),
    ccd_credit_base_amount numeric(15,5),
    CONSTRAINT pk_gl_cost_center_detail PRIMARY KEY (com_code, cur_code, glcc_fiscal_year, glcc_month, mod_module_id, mtt_trans_type_1, mtt_trans_type_2, ccc_cost_serial)
);

-- gl_cost_center_summery (15 columns)
CREATE TABLE gl_cost_center_summery (
    com_code char(3) NOT NULL,
    glcc_fiscal_year char(11) NOT NULL,
    glcc_month integer NOT NULL,
    cur_code char(3) NOT NULL,
    ccc_cost_serial double precision NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    glcc_debit_amount numeric(15,5) NOT NULL,
    glcc_credit_amount numeric(15,5) NOT NULL,
    calendar_year numeric(4),
    calendar_month numeric(2),
    dlcc_debit_base_amount numeric(15,5),
    dlcc_credit_base_amount numeric(15,5),
    CONSTRAINT pk_gl_cost_center_summery PRIMARY KEY (com_code, glcc_fiscal_year, glcc_month, cur_code, ccc_cost_serial)
);

-- gl_integeration_accounts (15 columns)
CREATE TABLE gl_integeration_accounts (
    com_code char(3) NOT NULL,
    gia_serial integer NOT NULL,
    chrt_serial double precision,
    gia_name1 varchar(60),
    gia_name2 varchar(60),
    mlv_code_l1 char(3),
    mlv_code_l2 char(3),
    mlv_code_l3 char(3),
    mlv_code_l4 char(3),
    mlv_code_l5 char(3),
    mlv_code_l6 char(3),
    gia_user_edit_flag char(1),
    gia_sub_gen char(1),
    gia_show char(1),
    gia_counter integer,
    CONSTRAINT pk_gl_integeration_accounts PRIMARY KEY (com_code, gia_serial)
);

-- gl_journal_voucher_detail (45 columns)
CREATE TABLE gl_journal_voucher_detail (
    com_code char(3) NOT NULL,
    jvh_doc_fiscal_year char(11) NOT NULL,
    jvh_trans_type1 char(2) NOT NULL,
    jvh_trans_type2 char(2) NOT NULL,
    jvh_doc_serial double precision NOT NULL,
    jvd_serial integer NOT NULL,
    p_fiscal_year char(11),
    paper_type char(2),
    paper_in_out char(1),
    paper_serial double precision,
    debit_chrt_serial double precision,
    credit_chrt_serial double precision,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    jvd_debit_flag_type char(2),
    jvd_debit_flag char(2),
    jvd_debit_code_serial double precision,
    jvd_debit_amount numeric(15,5),
    jvd_credit_flag_type char(2),
    jvd_credit_flag char(2),
    jvd_credit_code_serial double precision,
    jvd_credit_amount numeric(15,5),
    jvd_paper_debit_credit char(1),
    jvd_paper_status char(1),
    jvd_detail_dist char(1),
    ccc_cost_serial double precision,
    jvd_dist_flag_type char(2),
    jvd_dist_flag char(2),
    old_chrt_serial double precision,
    paper_number varchar(20),
    paper_issue_date timestamp,
    paper_due_date timestamp,
    jvd_debit_code varchar(30),
    jvd_credit_code varchar(30),
    right_ccc_cost_serial double precision,
    jvd_old_flag_type char(2),
    jvd_old_flag char(2),
    org_jvh_doc_fiscal_year char(11),
    org_jvh_trans_type1 char(2),
    org_jvh_trans_type2 char(2),
    org_jvh_doc_serial double precision,
    org_jvd_serial integer,
    jvd_notes varchar(500),
    CONSTRAINT pk_gl_journal_voucher_detail PRIMARY KEY (com_code, jvh_doc_fiscal_year, jvh_trans_type1, jvh_trans_type2, jvh_doc_serial, jvd_serial)
);

-- gl_journal_voucher_header (37 columns)
CREATE TABLE gl_journal_voucher_header (
    com_code char(3) NOT NULL,
    jvh_doc_fiscal_year char(11) NOT NULL,
    jvh_trans_type1 char(2) NOT NULL,
    jvh_trans_type2 char(2) NOT NULL,
    jvh_doc_serial double precision NOT NULL,
    prev_jvh_doc_fiscal_year char(11),
    prev_jvh_trans_type1 char(2),
    prev_jvh_trans_type2 char(2),
    prev_jvh_doc_serial double precision,
    next_jvh_doc_fiscal_year char(11),
    next_jvh_trans_type1 char(2),
    next_jvh_trans_type2 char(2),
    next_jvh_doc_serial double precision,
    cur_code char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    jvh_doc_date date,
    jvh_portfolio_no numeric(4),
    jvh_portfolio_date timestamp,
    jvh_portfolio_fiscal char(11),
    jvh_cur_exchange_rate numeric(16,6),
    jvh_total_detail_value numeric(15,5),
    jvh_document_no numeric(10),
    jvh_previous_flag char(1),
    jvh_next_flag char(1),
    jvh_remarks varchar(60),
    jvh_posting_date timestamp,
    jvh_gen_module_id char(3),
    jvh_gen_sto_code char(3),
    jvh_gen_trans_type1 char(2),
    jvh_gen_trans_type2 char(2),
    jvh_gen_trans_no double precision,
    jvh_ven_cus_serial double precision,
    jvh_prev_doc_no numeric(10),
    jvh_gen_fiscal_year char(11),
    CONSTRAINT pk_gl_journal_voucher_header PRIMARY KEY (com_code, jvh_doc_fiscal_year, jvh_trans_type1, jvh_trans_type2, jvh_doc_serial)
);

-- gl_jv_summery (15 columns)
CREATE TABLE gl_jv_summery (
    chrt_serial double precision NOT NULL,
    com_code char(3) NOT NULL,
    cur_code char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    gljv_fiscal_year char(11) NOT NULL,
    gljv_month integer NOT NULL,
    gljv_debit_amount numeric(15,5) NOT NULL,
    gljv_credit_amount numeric(15,5) NOT NULL,
    calendar_year numeric(4),
    calendar_month numeric(2),
    gljv_base_debit_amount numeric(15,5),
    gljv_base_credit_amount numeric(15,5),
    CONSTRAINT pk_gl_jv_summery PRIMARY KEY (chrt_serial, com_code, cur_code, gljv_fiscal_year, gljv_month)
);

-- gl_label (6 columns)
CREATE TABLE gl_label (
    gl_lang char(3) NOT NULL,
    gl_label_type char(2) NOT NULL,
    gl_label_code char(2) NOT NULL,
    gl_label varchar(30),
    gl_code_required char(1),
    gl_show char(1),
    CONSTRAINT pk_gl_label PRIMARY KEY (gl_lang, gl_label_type, gl_label_code)
);

-- gl_notes_modifications (13 columns)
CREATE TABLE gl_notes_modifications (
    com_code char(3) NOT NULL,
    p_fiscal_year char(11) NOT NULL,
    paper_type char(2) NOT NULL,
    paper_in_out char(1) NOT NULL,
    paper_serial double precision NOT NULL,
    glnm_serial double precision NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    glnm_today_day date,
    glnm_doc_location char(10),
    glnm_refuse_reason char(1),
    CONSTRAINT pk_gl_notes_modifications PRIMARY KEY (com_code, p_fiscal_year, paper_type, paper_in_out, paper_serial, glnm_serial)
);

-- gl_papaer (35 columns)
CREATE TABLE gl_papaer (
    com_code char(3) NOT NULL,
    p_fiscal_year char(11) NOT NULL,
    paper_type char(2) NOT NULL,
    paper_in_out char(1) NOT NULL,
    paper_serial double precision NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    paper_number varchar(20) NOT NULL,
    issue_date timestamp NOT NULL,
    due_date timestamp NOT NULL,
    pay_date timestamp,
    paper_amount numeric(15,5),
    amount_paid numeric(15,5),
    paper_status char(1),
    paper_location char(1),
    paper_flag_type char(2),
    paper_flag char(2),
    paper_code_serial double precision,
    jvh_doc_fiscal_year char(11),
    jvh_trans_type1 char(2),
    jvh_trans_type2 char(2),
    jvh_doc_serial double precision,
    paper_endorsed char(1),
    paper_original_org varchar(50),
    cur_code char(3),
    paid_ret_chq numeric(15,5),
    intrst_ret_chq numeric(15,5),
    flag1 char(1),
    flag2 char(1),
    flag3 char(1),
    num_col1 numeric(15,5),
    num_col2 numeric(15,5),
    num_col3 numeric(15,5),
    CONSTRAINT pk_gl_papaer PRIMARY KEY (com_code, p_fiscal_year, paper_type, paper_in_out, paper_serial)
);

-- gl_paper_collection_detail (18 columns)
CREATE TABLE gl_paper_collection_detail (
    com_code char(3) NOT NULL,
    bnk_code char(3) NOT NULL,
    p_fiscal_year char(11) NOT NULL,
    paper_type char(2) NOT NULL,
    paper_in_out char(1) NOT NULL,
    paper_serial double precision NOT NULL,
    pch_serial integer NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    glnc_bank_expancess numeric(15,5),
    glnc_amount_collected numeric(15,5),
    pcd_bank_cash char(1),
    chrt_serial double precision,
    expens_chrt_serial double precision,
    pcd_exchange_rate numeric(16,6),
    pch_fiscal_year char(11) NOT NULL,
    CONSTRAINT pk_gl_paper_collection_detail PRIMARY KEY (com_code, bnk_code, p_fiscal_year, paper_type, paper_in_out, paper_serial, pch_serial, pch_fiscal_year)
);

-- gl_paper_collection_header (13 columns)
CREATE TABLE gl_paper_collection_header (
    com_code char(3) NOT NULL,
    bnk_code char(3) NOT NULL,
    pch_serial integer NOT NULL,
    pch_from_date timestamp,
    pch_to_date timestamp,
    pch_trans_date timestamp,
    pch_comments varchar(60),
    pch_bank_doc_no varchar(20),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    pch_fiscal_year char(11) NOT NULL,
    CONSTRAINT pk_gl_paper_collection_header PRIMARY KEY (com_code, bnk_code, pch_serial, pch_fiscal_year)
);

-- gl_period (8 columns)
CREATE TABLE gl_period (
    com_code char(3) NOT NULL,
    glp_fiscal_year char(11) NOT NULL,
    glp_month integer NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    glp_status char(1),
    CONSTRAINT pk_gl_period PRIMARY KEY (com_code, glp_fiscal_year, glp_month)
);

-- gl_voucher_detail_dist (30 columns)
CREATE TABLE gl_voucher_detail_dist (
    com_code char(3) NOT NULL,
    jvh_doc_fiscal_year char(11) NOT NULL,
    jvh_trans_type1 char(2) NOT NULL,
    jvh_trans_type2 char(2) NOT NULL,
    jvh_doc_serial double precision NOT NULL,
    jvd_serial integer NOT NULL,
    vdd_serial integer NOT NULL,
    vdd_flag char(2),
    vdd_module_id char(3),
    vdd_fiscal_year char(11),
    vdd_sto_code char(3),
    vdd_trans_type1 char(2),
    vdd_trans_type2 char(2),
    vdd_trans_no double precision,
    vdd_flag_type char(2),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    vdd_debit_credit char(1),
    vdd_amount numeric(15,5),
    vdd_trans_date timestamp,
    vdd_dropped char(1),
    vdd_dnpymnt numeric(15,5),
    vdd_dfrnc numeric(15,5),
    vdd_rsrv1 numeric(15,5),
    vdd_rsrv2 numeric(15,5),
    vdd_flag1 char(1),
    vdd_flag2 char(1),
    vdd_flag3 char(1),
    CONSTRAINT pk_gl_voucher_detail_dist PRIMARY KEY (com_code, jvh_doc_fiscal_year, jvh_trans_type1, jvh_trans_type2, jvh_doc_serial, jvd_serial, vdd_serial)
);

-- group_customer_price (16 columns)
CREATE TABLE group_customer_price (
    mlv_code_l1 char(3) NOT NULL,
    mlv_code_l2 char(3) NOT NULL,
    mlv_code_l3 char(3) NOT NULL,
    mlv_code_l4 char(3) NOT NULL,
    mlv_code_l5 char(3) NOT NULL,
    mlv_code_l6 char(3) NOT NULL,
    cus_serial double precision NOT NULL,
    com_code char(3) NOT NULL,
    gcp_price_date timestamp NOT NULL,
    gcp_price numeric(15,5),
    gcp_qty numeric(15,5),
    gcp_value numeric(15,5),
    gcp_discount numeric(4,2),
    gcp_discount_value numeric(15,5),
    iccp_price_factor2 char(1),
    gcp_sales_tax_2 numeric(4,2),
    CONSTRAINT pk_group_customer_price PRIMARY KEY (mlv_code_l1, mlv_code_l2, mlv_code_l3, mlv_code_l4, mlv_code_l5, mlv_code_l6, cus_serial, com_code, gcp_price_date)
);

-- hire_type (4 columns)
CREATE TABLE hire_type (
    ht_serial double precision NOT NULL,
    ht_name_l1 char(40),
    ht_name_l2 char(40),
    ht_notes varchar(80),
    CONSTRAINT pk_hire_type PRIMARY KEY (ht_serial)
);

-- holiday (10 columns)
CREATE TABLE holiday (
    com_code char(3) NOT NULL,
    v_year numeric(4) NOT NULL,
    v_start_date timestamp NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    v_end_date timestamp NOT NULL,
    v_name_l1 varchar(60) NOT NULL,
    v_name_l2 varchar(60),
    CONSTRAINT pk_holiday PRIMARY KEY (com_code, v_year, v_start_date)
);

-- industry (7 columns)
CREATE TABLE industry (
    industry_code char(3) NOT NULL,
    industry_name_1 varchar(60) NOT NULL,
    industry_name_2 varchar(60),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_industry PRIMARY KEY (industry_code)
);

-- ins_off_table (10 columns)
CREATE TABLE ins_off_table (
    in_off_serial double precision NOT NULL,
    in_off_name_l1 char(40),
    in_off_name_l2 char(40),
    in_off_address varchar(80),
    cou_code_l1 char(3),
    cou_code_l2 char(3),
    cou_code_l3 char(3),
    cou_code_l4 char(3),
    cou_code_l5 char(3),
    cou_code_l6 char(3),
    CONSTRAINT pk_ins_off_table PRIMARY KEY (in_off_serial)
);

-- insurance_tax (30 columns)
CREATE TABLE insurance_tax (
    com_code char(3) NOT NULL,
    it_code char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    it_name_l1 varchar(60) NOT NULL,
    it_name_l2 varchar(60),
    it_basic_insure_max numeric(15,5),
    it_com_share1_percent numeric(5,2),
    it_emp_share1_precent numeric(5,2),
    it_variable_insure_max numeric(15,5),
    it_com_share2_percent numeric(5,2),
    it_emp_share2_percent numeric(5,2),
    it_income_in_return numeric(15,5),
    it_resource_tax_percent numeric(5,2),
    it_growing_tax_max numeric(15,5),
    it_health_insure_percent numeric(5,2),
    it_health_insure_max numeric(15,5),
    it_general_exempt_max numeric(15,5),
    it_tax_slice1 numeric(15,5),
    it_tax_pecent1 numeric(5,2),
    it_tax_slice2 numeric(15,5),
    it_tax_pecent2 numeric(5,2),
    it_tax_slice3 numeric(15,5),
    it_tax_percent3 numeric(5,2),
    it_tax_slice4 numeric(15,5),
    it_tax_percent4 numeric(5,2),
    it_tax_slice5 numeric(15,5),
    it_tax_precent5 numeric(5,2),
    CONSTRAINT pk_insurance_tax PRIMARY KEY (com_code, it_code)
);

-- ip_settings (2 columns)
CREATE TABLE ip_settings (
    id double precision NOT NULL,
    ip varchar(20) NOT NULL,
    CONSTRAINT pk_ip_settings PRIMARY KEY (id)
);

-- isc_exp_from_transaction (13 columns)
CREATE TABLE isc_exp_from_transaction (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    trans_type_code_level1 char(2) NOT NULL,
    itm_serial double precision NOT NULL,
    trans_qty numeric(20,5) NOT NULL,
    expiry_date date NOT NULL,
    trans_type_sign integer NOT NULL,
    calendar_year numeric(4) NOT NULL,
    calendar_month numeric(2) NOT NULL,
    sec_insert_uid char(50) NOT NULL,
    sec_update_uid char(50) NOT NULL,
    sec_insert_date timestamp NOT NULL,
    sec_update_date timestamp NOT NULL,
    CONSTRAINT pk_isc_exp_from_transaction PRIMARY KEY (com_code, sto_code, trans_type_code_level1, itm_serial, expiry_date, calendar_year, calendar_month)
);

-- isc_from_transaction (12 columns)
CREATE TABLE isc_from_transaction (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    trans_type_code_level1 char(2) NOT NULL,
    itm_serial double precision NOT NULL,
    trans_qty numeric(20,5) NOT NULL,
    trans_type_sign integer NOT NULL,
    calendar_year numeric(4) NOT NULL,
    calendar_month numeric(2) NOT NULL,
    sec_insert_uid char(50) NOT NULL,
    sec_update_uid char(50) NOT NULL,
    sec_insert_date timestamp NOT NULL,
    sec_update_date timestamp NOT NULL,
    CONSTRAINT pk_isc_from_transaction PRIMARY KEY (com_code, sto_code, trans_type_code_level1, itm_serial, calendar_year, calendar_month)
);

-- iss_header_print_followup (8 columns)
CREATE TABLE iss_header_print_followup (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    trans_type_code_level1 char(2) NOT NULL,
    trans_type_code_level2 char(2) NOT NULL,
    trans_no double precision NOT NULL,
    fisical_year char(11) NOT NULL,
    sec_insert_uid varchar(8) NOT NULL,
    sec_insert_date timestamp NOT NULL,
    CONSTRAINT pk_iss_header_print_followup PRIMARY KEY (com_code, sto_code, trans_type_code_level1, trans_type_code_level2, trans_no, fisical_year, sec_insert_date)
);

-- issue_trans_header (61 columns)
CREATE TABLE issue_trans_header (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    trans_type_code_level1 char(2) NOT NULL,
    trans_type_code_level2 char(2) NOT NULL,
    trans_no double precision NOT NULL,
    cus_serial double precision,
    return_trans_type_code_level1 char(2),
    return_trans_type_code_level2 char(2),
    return_trans_no double precision,
    sal_serial double precision,
    fisical_year char(11) NOT NULL,
    trans_user_no char(10) NOT NULL,
    trans_date date,
    job_order_no char(10),
    invoice_no char(20),
    issue_on_request_no char(6),
    return_on_issue_no char(6),
    iss_total_number_of_items integer,
    total_discount_on_document numeric(15,5),
    total_document_value numeric(15,5),
    total_sales_tax_value numeric(15,5),
    total_other_cost_value numeric(15,5),
    iss_remarks varchar(100),
    iss_post_flag char(1),
    issue_type integer,
    credit_card_no char(20),
    credit_card_expiry_date date,
    received_by varchar(60),
    amount_paied numeric(15,5),
    iss_phone char(15),
    return_fisical_year char(11),
    car_number varchar(20),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    iss_posting_date timestamp,
    ccc_cost_serial double precision,
    job_order_fiscal_year char(11),
    cur_code char(3),
    exchange_rate numeric(16,6),
    delivery_date timestamp,
    notes varchar(60),
    issue_net_amount numeric(15,5),
    issue_gross_amount numeric(15,5),
    issue_dropped varchar(1),
    issue_total_returns numeric(15,5),
    issue_extra_type char(1),
    paper_count integer DEFAULT 0,
    contract_discount numeric(15,5) DEFAULT 0.0,
    iss_contract_flag char(1) DEFAULT '0',
    discount_cus_per numeric(5,2) DEFAULT 0.0,
    ih_cont_total_cus numeric(15,5) DEFAULT 0,
    ih_cont_total_ho_cus numeric(15,5) DEFAULT 0,
    total_replace_doc_value numeric(15,5) DEFAULT 0.0,
    total_replace_sales_tax_value numeric(15,5) DEFAULT 0.0,
    total_replace_discount numeric(15,5) DEFAULT 0.0,
    ithe_cobon_value numeric(15,5) DEFAULT 0,
    cash_from_cobon numeric(15,5) DEFAULT 0,
    cash_cobon numeric(15,5) DEFAULT 0,
    pay_cobon numeric(15,5) DEFAULT 0,
    CONSTRAINT pk_issue_trans_header PRIMARY KEY (com_code, sto_code, trans_type_code_level1, trans_type_code_level2, trans_no, fisical_year)
);

-- issue_trans_header_ext (39 columns)
CREATE TABLE issue_trans_header_ext (
    sto_code char(3) NOT NULL,
    com_code char(3) NOT NULL,
    trans_type_code_level1 char(2) NOT NULL,
    trans_type_code_level2 char(2) NOT NULL,
    trans_no double precision NOT NULL,
    fisical_year char(11) NOT NULL,
    default_sal_serial double precision,
    actual_dist_serial double precision,
    default_dist_serial double precision,
    iss_source_tax numeric(15,5),
    trans_type_code_level3 double precision,
    model varchar(60),
    route_no varchar(60),
    last_counter_rd varchar(60),
    v_char1 varchar(60),
    v_char2 varchar(60),
    v_char3 varchar(60),
    v_char4 varchar(60),
    v_char5 varchar(60),
    first_rec_date timestamp,
    last_visit_date timestamp,
    date1 timestamp,
    date2 timestamp,
    date3 timestamp,
    date4 timestamp,
    date5 timestamp,
    closed_flag char(1),
    num_col1 numeric(15,5),
    num_col2 numeric(15,5),
    num_col3 numeric(15,5),
    num_col4 numeric(15,5),
    num_col5 numeric(15,5),
    ret_fisical_year char(11),
    ret_trans_no double precision,
    ithext_contract_flag char(1) DEFAULT 0,
    net_alternat_items numeric(15,5) DEFAULT 0.0,
    ithe_cobon_value numeric(15,5) DEFAULT 0.0,
    ithe_pay_from_cobon numeric(15,5) DEFAULT 0,
    ithe_profet numeric(15,5) DEFAULT 0,
    CONSTRAINT pk_issue_trans_header_ext PRIMARY KEY (sto_code, com_code, trans_type_code_level1, trans_type_code_level2, trans_no, fisical_year)
);

-- issue_trans_items_ext (29 columns)
CREATE TABLE issue_trans_items_ext (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    trans_type_code_level1 char(2) NOT NULL,
    trans_type_code_level2 char(2) NOT NULL,
    trans_no double precision NOT NULL,
    iss_item_serial double precision NOT NULL,
    fisical_year char(11) NOT NULL,
    source_tax numeric(15,5),
    number1 numeric(15,5),
    number2 numeric(15,5),
    number3 numeric(15,5),
    string1 varchar(60),
    string2 varchar(60),
    flag1 char(1),
    flag2 char(1),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    ret_fisical_year char(11),
    ret_trans_no double precision,
    so_line_serial double precision,
    so_item_serial double precision,
    so_cus_serial double precision,
    inv_qty numeric(15,5) DEFAULT 0.0,
    main_alternate_flag char(1) DEFAULT '1',
    from_store_flag char(1) DEFAULT '1',
    replace_discount_value_for_item numeric(15,5) DEFAULT 0.0,
    replace_sales_tax_value numeric(15,5) DEFAULT 0.0,
    CONSTRAINT pk_issue_trans_items_ext PRIMARY KEY (com_code, sto_code, trans_type_code_level1, trans_type_code_level2, trans_no, iss_item_serial, fisical_year)
);

-- issue_transaction_items (38 columns)
CREATE TABLE issue_transaction_items (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    trans_type_code_level1 char(2) NOT NULL,
    trans_type_code_level2 char(2) NOT NULL,
    trans_no double precision NOT NULL,
    iss_item_serial double precision NOT NULL,
    isp_code char(3) NOT NULL,
    itm_serial double precision,
    trans_qty numeric(15,5) NOT NULL,
    unit_sales_price numeric(15,5),
    discount_value_for_item numeric(15,5),
    discount_value_for_header numeric(15,5),
    return_qty numeric(15,5),
    average_cost numeric(15,5),
    sales_tax_value numeric(15,5),
    expiry_date date,
    post_flag char(1),
    remarks varchar(100),
    fisical_year char(11) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    sal_serial double precision,
    price_flag char(1),
    theortical_qty numeric(15,5),
    notes varchar(200),
    before_disc_price numeric(15,5),
    bonus_itm_serial double precision,
    discount_limit_qty numeric(15,5),
    discount_limit_amount numeric(15,5),
    itm_input_code varchar(30),
    itm_input_code_no integer,
    previous_balance numeric(15,5) DEFAULT 0.0,
    next_balance numeric(15,5) DEFAULT 0,
    iti_cont_total_cus numeric(15,5) DEFAULT 0,
    iti_cont_total_ho_cus numeric(15,5) DEFAULT 0,
    isc_disc_with_bouns numeric(6,2) DEFAULT 0,
    CONSTRAINT pk_issue_transaction_items PRIMARY KEY (com_code, sto_code, trans_type_code_level1, trans_type_code_level2, trans_no, iss_item_serial, fisical_year)
);

-- issue_types (5 columns)
CREATE TABLE issue_types (
    x5 integer NOT NULL,
    x1 varchar(200),
    x2 varchar(200),
    x3 timestamp,
    x4 integer,
    CONSTRAINT pk_issue_types PRIMARY KEY (x5)
);

-- item_bouns_detail (13 columns)
CREATE TABLE item_bouns_detail (
    ibh_bouns_code char(6) NOT NULL,
    com_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    isp_code char(3),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    ibd_qty numeric(15,5) NOT NULL,
    ibd_and_or char(1),
    ibd_new_price_prcnt numeric(5,2),
    ibd_new_price_value numeric(15,5),
    ibd_factor double precision,
    CONSTRAINT pk_item_bouns_detail PRIMARY KEY (ibh_bouns_code, com_code, itm_serial)
);

-- item_bouns_header (22 columns)
CREATE TABLE item_bouns_header (
    com_code char(3) NOT NULL,
    ibh_bouns_code char(6) NOT NULL,
    itm_serial double precision,
    isp_code char(3),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    ibh_store_com_level char(1),
    ibh_description varchar(100),
    ibh_valid_from timestamp,
    ibh_valid_to timestamp,
    ibh_valid_flag char(1),
    ibh_item_amount_flag char(1),
    ibh_amount numeric(15,5),
    ibh_qty numeric(15,5),
    sto_code char(3),
    ibh_and_or char(1),
    ibh_factor double precision,
    from_disc_range numeric(15,5) DEFAULT 0.0,
    to_disc_range numeric(15,5) DEFAULT 0.0,
    disc_percent numeric(6,2) DEFAULT 0.0,
    CONSTRAINT pk_item_bouns_header PRIMARY KEY (com_code, ibh_bouns_code)
);

-- item_category (9 columns)
CREATE TABLE item_category (
    ic_code char(20) NOT NULL,
    ic_name_l1 varchar(60) NOT NULL,
    ic_name_l2 varchar(60),
    ic_remarks varchar(100),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    ic_picture varchar(30),
    CONSTRAINT pk_item_category PRIMARY KEY (ic_code)
);

-- item_chek_qty (10 columns)
CREATE TABLE item_chek_qty (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    il_qty numeric(15,5),
    il_received_flag char(1),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    marked char(1) DEFAULT '0',
    CONSTRAINT pk_item_chek_qty PRIMARY KEY (com_code, sto_code, itm_serial)
);

-- item_color (9 columns)
CREATE TABLE item_color (
    itc_code char(20) NOT NULL,
    isp_name_l1 varchar(60) NOT NULL,
    isp_name_l2 varchar(60),
    isp_remarks varchar(100),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    itc_picture varchar(30),
    CONSTRAINT pk_item_color PRIMARY KEY (itc_code)
);

-- item_company (58 columns)
CREATE TABLE item_company (
    itm_serial double precision NOT NULL,
    com_code char(3) NOT NULL,
    itu_small_issue_code char(3) NOT NULL,
    itu_stored_issue_code char(3) NOT NULL,
    itu_purchase_issue_code char(3) NOT NULL,
    itu_medium_issue_code char(3),
    itu_large_issue_code char(3),
    itc_alternate_flag char(1) NOT NULL,
    itc_replacement_flag char(1) NOT NULL,
    itc_expiry_date_flag char(1) NOT NULL,
    itc_inspection_flag char(1) NOT NULL,
    itc_planning_flag char(1) NOT NULL,
    itc_purchase_tax_percent numeric(15,5),
    itc_sales_tax_percent numeric(6,4),
    itc_other_tax_percent numeric(6,4),
    itc_custom_percent numeric(6,4),
    itc_last_purchase_unit_price numeric(15,5),
    itc_last_sales_unit_price numeric(15,5),
    itc_avr_cost numeric(15,5),
    itc_max_lead_time numeric(3),
    itc_shipment_time numeric(3),
    itc_other_lead_time numeric(3),
    itc_password varchar(15),
    itc_max_limit numeric(15,5),
    itc_min_limit numeric(15,5),
    itc_safety_stock numeric(15,5),
    itc_reorder_point numeric(15,5),
    itc_optimum_purchase_qty numeric(15,5),
    itc_avr_consumption_day numeric(15,5),
    itc_avr_consumption_month numeric(15,5),
    itc_avr_consumption_year numeric(15,5),
    itc_issue_factor_large_to_medium numeric(15,5),
    itc_issue_factor_medium_to_small numeric(15,5),
    itc_discount_1 numeric(6,4),
    itc_discount_2 numeric(6,4),
    itc_discount_3 numeric(6,4),
    itc_current_balance numeric(15,5),
    itc_avr_custom_price numeric(15,5),
    itc_avr_sales_price numeric(15,5),
    itc_avr_other_price numeric(15,5),
    itc_avr_general_price numeric(15,5),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    itc_factor_pur_to_small numeric(15,5),
    itc_po_qty numeric(15,5),
    chrt_serial double precision,
    status_flag char(1),
    itc_gl_code varchar(30),
    itt_code char(3),
    itc_trans_done char(1),
    itc_purchase_tax_perc numeric(6,4),
    itc_sales_tax_amount numeric(15,5),
    itc_tax_value numeric(15,5),
    itc_count_cycle numeric(15,5),
    added_profit numeric(6,4),
    cash_disc numeric(6,4),
    CONSTRAINT pk_item_company PRIMARY KEY (itm_serial, com_code)
);

-- item_company_customer_price (14 columns)
CREATE TABLE item_company_customer_price (
    com_code char(3) NOT NULL,
    cus_serial double precision NOT NULL,
    itm_serial double precision NOT NULL,
    iccp_price_date timestamp NOT NULL,
    iccp_price numeric(15,5),
    iccp_qty numeric(15,5),
    iccp_value numeric(15,5),
    iccp_discount numeric(4,2),
    iccp_discount_value numeric(15,5),
    iccp_price_factor char(1),
    iccp_sales_tax_2 numeric(4,2),
    used_flag char(1),
    isp_code char(3),
    iccp_factor numeric(16,4),
    CONSTRAINT pk_item_company_customer_price PRIMARY KEY (com_code, cus_serial, itm_serial, iccp_price_date)
);

-- item_company_price (20 columns)
CREATE TABLE item_company_price (
    itm_serial double precision NOT NULL,
    com_code char(3) NOT NULL,
    prt_code char(3) NOT NULL,
    icp_price_date timestamp NOT NULL,
    icp_price numeric(15,5) NOT NULL,
    icp_remarks varchar(60),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    icp_qty numeric(15,5),
    icp_value numeric(15,5),
    icp_discount numeric(6,4),
    icp_discount_value numeric(15,5),
    icp_price_factor char(1),
    icp_sales_tax_2 numeric(4,2),
    icp_discount1 numeric(15,5) DEFAULT 0.0,
    icp_discount2 numeric(15,5) DEFAULT 0.0,
    icp_discount3 numeric(15,5) DEFAULT 0.0,
    icp_price_befor_3disc numeric(15,5) DEFAULT 0.0,
    CONSTRAINT pk_item_company_price PRIMARY KEY (itm_serial, com_code, prt_code, icp_price_date)
);

-- item_company_store_price (17 columns)
CREATE TABLE item_company_store_price (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    prt_code char(3) NOT NULL,
    isp_price_date timestamp NOT NULL,
    isp_price numeric(15,5),
    isp_remarks varchar(100),
    isp_qty numeric(15,5),
    isp_value numeric(15,5),
    isp_discount numeric(6,4),
    isp_discount_value numeric(15,5),
    isp_price_factor char(1),
    isp_sales_tax_2 numeric(4,2),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    sec_update_uid varchar(8),
    CONSTRAINT pk_item_company_store_price PRIMARY KEY (com_code, sto_code, itm_serial, prt_code, isp_price_date)
);

-- item_company_vendor (14 columns)
CREATE TABLE item_company_vendor (
    ven_serial double precision NOT NULL,
    itm_serial double precision NOT NULL,
    itv_lead_time numeric(5,2),
    com_code char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    purchase_price numeric(15,5),
    discount_1 numeric(15,5),
    discount_2 numeric(15,5),
    discount_3 numeric(15,5),
    itu_code char(3),
    itv_factor_pur_to_small numeric(15,5),
    CONSTRAINT pk_item_company_vendor PRIMARY KEY (ven_serial, itm_serial, com_code)
);

-- item_company_vendor_1 (14 columns)
CREATE TABLE item_company_vendor_1 (
    ven_serial double precision NOT NULL,
    itm_serial double precision NOT NULL,
    itv_lead_time numeric(5,2),
    com_code char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    purchase_price numeric(15,5),
    discount_1 numeric(15,5),
    discount_2 numeric(15,5),
    discount_3 numeric(15,5),
    itu_code char(3),
    itv_factor_pur_to_small numeric(15,5),
    CONSTRAINT pk_item_company_vendor_1 PRIMARY KEY (ven_serial, itm_serial, com_code)
);

-- item_company_vendor_price (14 columns)
CREATE TABLE item_company_vendor_price (
    com_code char(3) NOT NULL,
    ven_serial double precision NOT NULL,
    itm_serial double precision NOT NULL,
    icvp_price_date timestamp NOT NULL,
    icvp_sales_tax numeric(15,5),
    icvp_sales_tax_percent numeric(4,2),
    icvp_discount_1 numeric(4,2),
    icvp_discount_2 numeric(4,2),
    icvp_discount_3 numeric(4,2),
    lead_time numeric(5,2),
    sales_price numeric(15,5),
    sales_tax_2 numeric(4,2),
    itu_code char(3),
    icvp_factor numeric(16,6),
    CONSTRAINT pk_item_company_vendor_price PRIMARY KEY (com_code, ven_serial, itm_serial, icvp_price_date)
);

-- item_cus_issue_hist (10 columns)
CREATE TABLE item_cus_issue_hist (
    com_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    cus_serial double precision NOT NULL,
    fiscal_year char(11) NOT NULL,
    first_issue_date timestamp,
    last_issue_date timestamp,
    last_return_date timestamp,
    total_issue numeric(15,5),
    total_return numeric(15,5),
    last_issue_qty numeric(15,5),
    CONSTRAINT pk_item_cus_issue_hist PRIMARY KEY (com_code, itm_serial, cus_serial, fiscal_year)
);

-- item_customer (7 columns)
CREATE TABLE item_customer (
    com_code char(3) NOT NULL,
    cus_serial double precision NOT NULL,
    itm_serial double precision NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_item_customer PRIMARY KEY (com_code, cus_serial, itm_serial)
);

-- item_errors_from_issue_and_ratr (12 columns)
CREATE TABLE item_errors_from_issue_and_ratr (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    trans_type_code_level1 char(2) NOT NULL,
    trans_type_code_level2 char(2) NOT NULL,
    fiscal_year char(11) NOT NULL,
    trans_number double precision NOT NULL,
    itm_serial double precision NOT NULL,
    trans_quantity decimal(16,5) NOT NULL,
    expiry_date date NOT NULL,
    iss_ratr_item_serial double precision NOT NULL,
    sec_insert_uid char(50) NOT NULL,
    sec_insert_date timestamp NOT NULL,
    CONSTRAINT pk_item_errors_from_issue_and_ratr PRIMARY KEY (com_code, sto_code, trans_type_code_level1, trans_type_code_level2, fiscal_year, trans_number, itm_serial, expiry_date, iss_ratr_item_serial)
);

-- item_exp_errors_from_issue_and_ratr (11 columns)
CREATE TABLE item_exp_errors_from_issue_and_ratr (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    trans_type_code_level1 char(2) NOT NULL,
    trans_type_code_level2 char(2) NOT NULL,
    fiscal_year char(11) NOT NULL,
    trans_number double precision NOT NULL,
    itm_serial double precision NOT NULL,
    trans_quantity decimal(16,5) NOT NULL,
    iss_ratr_item_serial double precision NOT NULL,
    sec_insert_uid char(50) NOT NULL,
    sec_insert_date timestamp NOT NULL,
    CONSTRAINT pk_item_exp_errors_from_issue_and_ratr PRIMARY KEY (com_code, sto_code, trans_type_code_level1, trans_type_code_level2, fiscal_year, trans_number, itm_serial, iss_ratr_item_serial)
);

-- item_gender (9 columns)
CREATE TABLE item_gender (
    ig_code char(20) NOT NULL,
    ig_name_l1 varchar(60) NOT NULL,
    ig_name_l2 varchar(60),
    ig_remarks varchar(200),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    ig_picture varchar(30),
    CONSTRAINT pk_item_gender PRIMARY KEY (ig_code)
);

-- item_groups (21 columns)
CREATE TABLE item_groups (
    itg_code_l1 char(3) NOT NULL,
    itg_code_l2 char(3) NOT NULL,
    itg_code_l3 char(3) NOT NULL,
    itg_code_l4 char(3) NOT NULL,
    itg_code_l5 char(3) NOT NULL,
    itg_code_l6 char(3) NOT NULL,
    itg_parent_code_l1 char(3),
    itg_parent_code_l2 char(3),
    itg_parent_code_l3 char(3),
    itg_parent_code_l4 char(3),
    itg_parent_code_l5 char(3),
    itg_parent_code_l6 char(3),
    mlv_name_l1 varchar(60) NOT NULL,
    mlv_name_l2 varchar(60),
    mlv_children double precision NOT NULL,
    mlv_user_code char(20),
    mlv_remarks varchar(100),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_item_groups PRIMARY KEY (itg_code_l1, itg_code_l2, itg_code_l3, itg_code_l4, itg_code_l5, itg_code_l6)
);

-- item_lacks (13 columns)
CREATE TABLE item_lacks (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    il_qty numeric(15,5),
    il_received_flag char(1),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    ven_serial double precision,
    last_pur_price decimal(15,5),
    last_pur_date timestamp,
    marked char(1) DEFAULT '0',
    CONSTRAINT pk_item_lacks PRIMARY KEY (com_code, sto_code, itm_serial)
);

-- item_lacks_local (10 columns)
CREATE TABLE item_lacks_local (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    il_qty numeric(15,5),
    il_received_flag char(1),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    marked char(1) DEFAULT '0',
    CONSTRAINT pk_item_lacks_local PRIMARY KEY (com_code, sto_code, itm_serial)
);

-- item_master (104 columns)
CREATE TABLE item_master (
    itm_serial double precision NOT NULL,
    itm_code varchar(30) NOT NULL,
    itg_code_l1 char(3) NOT NULL,
    itg_code_l2 char(3) NOT NULL,
    itg_code_l3 char(3) NOT NULL,
    itg_code_l4 char(3) NOT NULL,
    itg_code_l5 char(3) NOT NULL,
    itg_code_l6 char(3) NOT NULL,
    itt_code char(3) NOT NULL,
    itn_code char(3) NOT NULL,
    imo_code char(20),
    itc_code char(20),
    its_code char(20),
    itu_purchase_code char(3) NOT NULL,
    itu_stored_code char(3) NOT NULL,
    itu_small_issue_code char(3) NOT NULL,
    itu_medium_issue_code char(3),
    itu_large_issue_code char(3),
    itm_name_l1 varchar(60) NOT NULL,
    itm_name_l2 varchar(60),
    itm_scientific_name_l1 varchar(60),
    itm_scientific_name_l2 varchar(60),
    itm_din_num varchar(30),
    itm_volume numeric(15,5),
    itm_alternate_flag char(1) NOT NULL,
    itm_replacement_flag char(1) NOT NULL,
    itm_expiry_date_flag char(1) NOT NULL,
    itm_inspection_flag char(1) NOT NULL,
    itm_planning_flag char(1) NOT NULL,
    itm_purchase_tax_percent numeric(15,5),
    itm_sales_tax_percent numeric(6,4),
    itm_other_tax_percent numeric(6,4),
    itm_custom_percent numeric(6,4),
    itm_last_purchage_unit_price numeric(15,5),
    itm_last_sales_unit_price numeric(15,5),
    itm_avr_cost numeric(15,5),
    itm_max_lead_time numeric(3),
    itm_shipment_time numeric(3),
    itm_other_lead_time numeric(3),
    itm_password varchar(15),
    itm_max_limit numeric(15,5),
    itm_min_limit numeric(15,5),
    itm_safety_stock numeric(15,5),
    itm_reorder_point numeric(15,5),
    itm_optimum_purchase_qty numeric(15,5),
    itm_avr_consumption_day numeric(15,5),
    itm_avr_consumption_month numeric(15,5),
    itm_avr_consumption_year numeric(15,5),
    itm_issue_factor_large_to_medium numeric(15,5),
    itm_issue_factor_medium_to_small numeric(15,5),
    itm_discount_1 numeric(6,4),
    itm_discount_2 numeric(6,4),
    itm_discount_3 numeric(6,4),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    itm_issue_factor_pur_to_small numeric(15,5),
    satus_flag char(1),
    chrt_serial double precision,
    itm_gl_code varchar(30),
    itm_trans_done char(1),
    is_code char(20),
    ig_code char(20),
    ic_code char(20),
    itm_purchase_tax_perc numeric(6,4),
    itm_sales_tax_amount numeric(15,5),
    itm_tax_value numeric(15,5),
    itm_count_cycle double precision,
    added_profit numeric(6,4),
    cash_disc numeric(6,4),
    itm_code1 varchar(30),
    itm_code2 varchar(30),
    itm_code3 varchar(30),
    itm_code4 varchar(30),
    itm_pic varchar(60),
    itm_cancel varchar(1),
    itm_code5 varchar(30),
    itm_code6 varchar(30),
    itm_code7 varchar(30),
    itm_code8 varchar(30),
    itm_code9 varchar(30),
    itm_code10 varchar(30),
    itm_code11 varchar(30),
    itm_code12 varchar(30),
    itm_code13 varchar(30),
    itm_code14 varchar(30),
    itm_code15 varchar(30),
    itm_code16 varchar(30),
    itm_code17 varchar(30),
    itm_code18 varchar(30),
    itm_code19 varchar(30),
    itm_code20 varchar(30),
    itm_code21 varchar(30),
    itm_code22 varchar(30),
    itm_code23 varchar(30),
    itm_code24 varchar(30),
    itm_code25 varchar(30),
    itm_code26 varchar(30),
    itm_code27 varchar(30),
    itm_code28 varchar(30),
    itm_code29 varchar(30),
    itm_code30 varchar(30),
    menue_tab_code char(2),
    CONSTRAINT pk_item_master PRIMARY KEY (itm_serial)
);

-- item_matched (4 columns)
CREATE TABLE item_matched (
    item_serial double precision NOT NULL,
    motahida_code char(10) NOT NULL,
    shirka double precision NOT NULL,
    "name" char(60),
    CONSTRAINT pk_item_matched PRIMARY KEY (item_serial)
);

-- item_model (9 columns)
CREATE TABLE item_model (
    imo_code char(20) NOT NULL,
    isp_name_l1 varchar(60) NOT NULL,
    isp_name_l2 varchar(60),
    isp_remarks varchar(100),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    imo_picture varchar(30),
    CONSTRAINT pk_item_model PRIMARY KEY (imo_code)
);

-- item_nature (8 columns)
CREATE TABLE item_nature (
    itn_code char(3) NOT NULL,
    isp_name_l1 varchar(60) NOT NULL,
    isp_name_l2 varchar(60),
    isp_remarks varchar(100),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_item_nature PRIMARY KEY (itn_code)
);

-- item_new (19 columns)
CREATE TABLE item_new (
    id double precision NOT NULL,
    ven_serial double precision NOT NULL,
    name1 varchar(60) NOT NULL,
    name2 varchar(60) NOT NULL,
    price numeric(15,5) NOT NULL,
    status char(1) NOT NULL DEFAULT 'N',
    uid varchar(8) NOT NULL,
    discount1 numeric(15,5) NOT NULL,
    discount2 numeric(15,5) NOT NULL,
    discount3 numeric(15,5) NOT NULL,
    priced char(1) NOT NULL,
    selltax numeric(15,5) NOT NULL,
    factor char(3) NOT NULL,
    company varchar(100),
    ven_item_code varchar(30),
    download_time timestamp /* default dropped: current timestamp */,
    download_uid varchar(10),
    date1 date,
    "time" timestamp,
    CONSTRAINT pk_item_new PRIMARY KEY (id)
);

-- item_purchase_hist (14 columns)
CREATE TABLE item_purchase_hist (
    com_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    iph_fiscal_year char(11) NOT NULL,
    iph_serial double precision NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    iph_qty numeric(15,5),
    iph_avg_cost numeric(15,5),
    iph_avg_custom numeric(15,5),
    iph_avg_sales numeric(15,5),
    iph_avg_other numeric(15,5),
    iph_avg_general numeric(15,5),
    CONSTRAINT pk_item_purchase_hist PRIMARY KEY (com_code, itm_serial, iph_fiscal_year, iph_serial)
);

-- item_rfq (13 columns)
CREATE TABLE item_rfq (
    rfq_serial double precision NOT NULL,
    irf_serial integer NOT NULL,
    com_code char(3) NOT NULL,
    ven_serial double precision NOT NULL,
    itm_serial double precision NOT NULL,
    irf_quantity_requested numeric(15,5),
    irf_quantity_available numeric(15,5),
    irf_remarks varchar(100),
    rfq_fiscal_year char(11) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_item_rfq PRIMARY KEY (rfq_serial, irf_serial, com_code, rfq_fiscal_year)
);

-- item_season (9 columns)
CREATE TABLE item_season (
    is_code char(20) NOT NULL,
    is_name_l1 varchar(60) NOT NULL,
    is_name_l2 varchar(60),
    is_remarks varchar(100),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    is_picture varchar(30),
    CONSTRAINT pk_item_season PRIMARY KEY (is_code)
);

-- item_size (9 columns)
CREATE TABLE item_size (
    its_code char(20) NOT NULL,
    isp_name_l1 varchar(60) NOT NULL,
    isp_name_l2 varchar(60),
    isp_remarks varchar(100),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    its_picture varchar(30),
    CONSTRAINT pk_item_size PRIMARY KEY (its_code)
);

-- item_store_comp_ven_followup (9 columns)
CREATE TABLE item_store_comp_ven_followup (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    ven_serial double precision NOT NULL,
    itm_serial double precision NOT NULL,
    iscvf_year integer NOT NULL,
    iscvf_month integer NOT NULL,
    iscvf_total_po_qty numeric(15,5) NOT NULL DEFAULT 0,
    iscvf_total_rec_qty numeric(15,5) NOT NULL DEFAULT 0,
    iscvf_total_ret_rec_qty numeric(15,5) NOT NULL DEFAULT 0,
    CONSTRAINT pk_item_store_comp_ven_followup PRIMARY KEY (com_code, sto_code, ven_serial, itm_serial, iscvf_year, iscvf_month)
);

-- item_store_company (53 columns)
CREATE TABLE item_store_company (
    sto_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    isc_max_limit numeric(15,5),
    isc_min_limit numeric(15,5),
    isc_safety_stock numeric(15,5),
    isc_reorder_point numeric(15,5),
    isc_avr_consumption_day numeric(15,5),
    isc_avr_consumption_month numeric(15,5),
    isc_avr_consumption_year numeric(15,5),
    isc_discount_1 numeric(6,4),
    isc_discount_2 numeric(6,4),
    isc_discount_3 numeric(6,4),
    isc_location varchar(20),
    isc_open_balance numeric(15,5),
    isc_allocated_from_balance numeric(15,5),
    isc_allocated_out_balance numeric(15,5),
    isc_po numeric(15,5),
    isc_recived numeric(15,5),
    isc_current_balance numeric(15,5),
    isc_last_issue_date date,
    isc_last_add_date date,
    isc_balance_0 numeric(15,5),
    isc_balance_1 numeric(15,5),
    isc_balance_2 numeric(15,5),
    isc_balance_3 numeric(15,5),
    isc_balance_4 numeric(15,5),
    isc_balance_5 numeric(15,5),
    isc_balance_6 numeric(15,5),
    isc_balance_7 numeric(15,5),
    isc_balance_8 numeric(15,5),
    isc_balance_9 numeric(15,5),
    isc_balance_10 numeric(15,5),
    isc_balance_11 numeric(15,5),
    isc_balance_12 numeric(15,5),
    com_code char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    chrt_serial double precision,
    satus_flag char(1),
    isc_last_month numeric(2),
    isc_last_year varchar(11),
    itt_code char(3),
    isc_trans_done char(1),
    isc_last_inventory_date timestamp,
    isc_tax_value numeric(15,5),
    isc_count_cycle numeric(15,5),
    added_profit numeric(6,4),
    cash_disc numeric(6,4),
    issue_return_flag char(1) DEFAULT '0',
    item_user char(8),
    isc_iss_max_discount numeric(6,4) DEFAULT 0,
    CONSTRAINT pk_item_store_company PRIMARY KEY (sto_code, itm_serial, com_code)
);

-- item_store_company_expiry (9 columns)
CREATE TABLE item_store_company_expiry (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    exp_date date NOT NULL,
    exp_qty numeric(15,5),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_item_store_company_expiry PRIMARY KEY (com_code, sto_code, itm_serial, exp_date)
);

-- item_store_open_bal (17 columns)
CREATE TABLE item_store_open_bal (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    chrt_serial double precision,
    isp_code char(3),
    price_isp_code char(3),
    isob_factor numeric(15,5),
    isob_posted_flag char(1),
    isob_average_cost numeric(15,5),
    isob_expiry_flag char(1),
    isob_qty numeric(15,5),
    isob_sales_price numeric(15,5),
    isob_original_qty numeric(15,5),
    CONSTRAINT pk_item_store_open_bal PRIMARY KEY (com_code, sto_code, itm_serial)
);

-- item_store_open_bal_detail (11 columns)
CREATE TABLE item_store_open_bal_detail (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    isod_line_serial integer NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    isod_expiry_date timestamp,
    isod_qty numeric(15,5),
    isod_original_qty numeric(15,5),
    CONSTRAINT pk_item_store_open_bal_detail PRIMARY KEY (com_code, sto_code, itm_serial, isod_line_serial)
);

-- item_type (9 columns)
CREATE TABLE item_type (
    itt_code char(3) NOT NULL,
    isp_name_l1 varchar(60) NOT NULL,
    isp_name_l2 varchar(60),
    isp_remarks varchar(100),
    stockable_item char(1) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_item_type PRIMARY KEY (itt_code)
);

-- item_unit (8 columns)
CREATE TABLE item_unit (
    itu_code char(3) NOT NULL,
    isp_name_l1 varchar(60) NOT NULL,
    isp_name_l2 varchar(60),
    isp_remarks varchar(100),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_item_unit PRIMARY KEY (itu_code)
);

-- item_units_conversion (8 columns)
CREATE TABLE item_units_conversion (
    itu_base_code char(3) NOT NULL,
    itu_conversion_code char(3) NOT NULL,
    iuc_factor numeric(16,6) NOT NULL,
    iuc_remarks varchar(100),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_item_units_conversion PRIMARY KEY (itu_base_code, itu_conversion_code)
);

-- item_vendor_dowload (34 columns)
CREATE TABLE item_vendor_dowload (
    com_code char(3) NOT NULL,
    br_serial double precision NOT NULL,
    item_serial double precision NOT NULL,
    ven_serial double precision NOT NULL,
    prom1_qty varchar(15),
    bonus1_qty varchar(15),
    prom2_qty varchar(15),
    bonus2_qty varchar(15),
    prom3_qty varchar(15),
    bonus3_qty varchar(15),
    prom4_qty varchar(15),
    bonus4_qty varchar(15),
    prom5_qty varchar(15),
    bonus5_qty varchar(15),
    prom6_qty varchar(15),
    bonus6_qty varchar(15),
    prom7_qty varchar(15),
    bonus7_qty varchar(15),
    prom8_qty varchar(15),
    bonus8_qty varchar(15),
    prom9_qty varchar(15),
    bonus9_qty varchar(15),
    prom10_qty varchar(15),
    bonus10_qty varchar(15),
    ivd_quota numeric(15,5),
    ivd_itm_unit char(3),
    ivd_promotion_flag char(1),
    ivd_quota_flag char(1),
    ivd_stocked_flag char(1),
    ivd_new_flag char(1),
    sec_insert_date timestamp,
    sec_insert_uid varchar(10),
    sec_update_date timestamp,
    sec_update_uid varchar(10)
);

-- item_vendor_dowload_temp (34 columns)
CREATE TABLE item_vendor_dowload_temp (
    com_code char(3) NOT NULL,
    br_serial double precision NOT NULL,
    item_serial double precision NOT NULL,
    ven_serial double precision NOT NULL,
    prom1_qty varchar(15),
    bonus1_qty varchar(15),
    prom2_qty varchar(15),
    bonus2_qty varchar(15),
    prom3_qty varchar(15),
    bonus3_qty varchar(15),
    prom4_qty varchar(15),
    bonus4_qty varchar(15),
    prom5_qty varchar(15),
    bonus5_qty varchar(15),
    prom6_qty varchar(15),
    bonus6_qty varchar(15),
    prom7_qty varchar(15),
    bonus7_qty varchar(15),
    prom8_qty varchar(15),
    bonus8_qty varchar(15),
    prom9_qty varchar(15),
    bonus9_qty varchar(15),
    prom10_qty varchar(15),
    bonus10_qty varchar(15),
    ivd_quota numeric(15,5),
    ivd_itm_unit char(3),
    ivd_promotion_flag char(1),
    ivd_quota_flag char(1),
    ivd_stocked_flag char(1),
    ivd_new_flag char(1),
    sec_insert_date timestamp,
    sec_insert_uid varchar(10),
    sec_update_date timestamp,
    sec_update_uid varchar(10)
);

-- job_title (7 columns)
CREATE TABLE job_title (
    jt_code char(3) NOT NULL,
    jt_name_l1 varchar(60) NOT NULL,
    jt_name_l2 varchar(60),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_job_title PRIMARY KEY (jt_code)
);

-- language (8 columns)
CREATE TABLE language (
    lng_id char(3) NOT NULL,
    lng_name char(15) NOT NULL,
    lng_orientation numeric(1) NOT NULL,
    lng_number integer NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_language PRIMARY KEY (lng_id)
);

-- last_shift (9 columns)
CREATE TABLE last_shift (
    com_code char(3) NOT NULL,
    shft_code char(2),
    last_shft_date date,
    last_shft_serial double precision,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    cash_serial integer NOT NULL,
    CONSTRAINT pk_last_shift PRIMARY KEY (com_code, cash_serial)
);

-- licenses_modules (8 columns)
CREATE TABLE licenses_modules (
    lm_serial char(3) NOT NULL,
    module_id char(10) NOT NULL,
    volume_inf varchar(100) NOT NULL,
    station_id char(3) NOT NULL,
    rep_site_id char(3) NOT NULL,
    insert_date timestamp NOT NULL,
    update_date timestamp NOT NULL,
    activate_flag char(1) NOT NULL DEFAULT 0,
    CONSTRAINT pk_licenses_modules PRIMARY KEY (module_id, volume_inf)
);

-- livels_codes (7 columns)
CREATE TABLE livels_codes (
    lc_code char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    lc_name_l1 varchar(60) NOT NULL,
    lc_name_l2 varchar(60),
    CONSTRAINT pk_livels_codes PRIMARY KEY (lc_code)
);

-- lupdate (4 columns)
CREATE TABLE lupdate (
    id integer NOT NULL,
    lupdate varchar(20) NOT NULL,
    count1 integer NOT NULL,
    des varchar(10) NOT NULL
);

-- manual_in_out (8 columns)
CREATE TABLE manual_in_out (
    com_code char(3) NOT NULL,
    io_flag char(1) NOT NULL,
    io_date timestamp NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    cash_serial integer NOT NULL,
    CONSTRAINT pk_manual_in_out PRIMARY KEY (com_code, io_flag, io_date, cash_serial)
);

-- manufactures (5 columns)
CREATE TABLE manufactures (
    manuf_serial double precision NOT NULL /* default dropped: autoincrement */,
    manuf_name_l1 varchar(60) NOT NULL,
    manuf_name_l2 varchar(60),
    manuf_address varchar(100),
    manuf_telephone varchar(15),
    CONSTRAINT pk_manufactures PRIMARY KEY (manuf_serial)
);

-- matrix_setup (19 columns)
CREATE TABLE matrix_setup (
    mod_id char(10) NOT NULL,
    ms_type char(1) NOT NULL,
    ms_level double precision NOT NULL,
    ms_length integer NOT NULL,
    ms_name varchar(60) NOT NULL,
    ms_table_name varchar(60) NOT NULL,
    ms_field_name varchar(60),
    ms_dw_name varchar(60),
    ms_name1_length integer,
    ms_name2_length integer,
    ms_name1_gen_length integer,
    ms_name2_gen_length integer,
    ms_name1_gen_selected char(1),
    ms_name2_gen_selected char(1),
    ms_code_length integer,
    ms_code_gen_length integer,
    ms_code_gen_selected char(1),
    matrix char(1),
    ms_name_2 varchar(60),
    CONSTRAINT pk_matrix_setup PRIMARY KEY (mod_id, ms_type, ms_level)
);

-- medical_ins_tree (22 columns)
CREATE TABLE medical_ins_tree (
    mi_code_l1 char(3) NOT NULL,
    mi_code_l2 char(3) NOT NULL,
    mi_code_l3 char(3) NOT NULL,
    mi_code_l4 char(3) NOT NULL,
    mi_code_l5 char(3) NOT NULL,
    mi_code_l6 char(3) NOT NULL,
    mi_parent_code_l1 char(3),
    mi_parent_code_l2 char(3),
    mi_parent_code_l3 char(3),
    mi_parent_code_l4 char(3),
    mi_parent_code_l5 char(3),
    mi_parent_code_l6 char(3),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    mlv_name_l1 varchar(60) NOT NULL,
    mlv_name_l2 varchar(60),
    mlv_children double precision NOT NULL,
    mlv_user_code char(20),
    mlv_remarks varchar(100),
    used_flag char(1),
    CONSTRAINT pk_medical_ins_tree PRIMARY KEY (mi_code_l1, mi_code_l2, mi_code_l3, mi_code_l4, mi_code_l5, mi_code_l6)
);

-- menus_tabes (3 columns)
CREATE TABLE menus_tabes (
    tab_code char(2) NOT NULL,
    tab_name_l1 varchar(60) NOT NULL,
    itm_name_l2 varchar(60),
    CONSTRAINT pk_menus_tabes PRIMARY KEY (tab_code)
);

-- module_lang_tran_type_1 (9 columns)
CREATE TABLE module_lang_tran_type_1 (
    lng_id char(3) NOT NULL,
    mod_module_id char(10) NOT NULL,
    mltt1_type_1 char(2) NOT NULL,
    mltt1_desc varchar(60) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    mltt1_exist char(1),
    CONSTRAINT pk_module_lang_tran_type_1 PRIMARY KEY (lng_id, mod_module_id, mltt1_type_1)
);

-- module_lang_tran_type_2 (9 columns)
CREATE TABLE module_lang_tran_type_2 (
    lng_id char(3) NOT NULL,
    mod_module_id char(10) NOT NULL,
    mltt1_type_1 char(2) NOT NULL,
    mltt2_type_2 char(2) NOT NULL,
    mltt2_desc varchar(60) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_module_lang_tran_type_2 PRIMARY KEY (lng_id, mod_module_id, mltt1_type_1, mltt2_type_2)
);

-- module_language (7 columns)
CREATE TABLE module_language (
    lng_id char(3) NOT NULL,
    mod_module_id char(10) NOT NULL,
    mol_desc varchar(30) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_module_language PRIMARY KEY (lng_id, mod_module_id)
);

-- module_transactions (11 columns)
CREATE TABLE module_transactions (
    mod_module_id char(10) NOT NULL,
    mtt_trans_type_1 char(2) NOT NULL,
    mtt_trans_type_2 char(2) NOT NULL,
    mtt_scope char(10) NOT NULL,
    mtt_serial double precision,
    ts_table_name varchar(60),
    tcs_column_name varchar(60),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_module_transactions PRIMARY KEY (mod_module_id, mtt_trans_type_1, mtt_trans_type_2)
);

-- module_transactions_gl_account (27 columns)
CREATE TABLE module_transactions_gl_account (
    com_code char(3) NOT NULL,
    mod_module_id char(10) NOT NULL,
    mtt_trans_type_1 char(2) NOT NULL,
    mtt_trans_type_2 char(2) NOT NULL,
    mtgl_serial double precision NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    chrt_serial double precision,
    mtgl_description varchar(50),
    mtgl_description_2 varchar(50),
    mtgl_sub_ledger char(1),
    mtgl_debit_credit char(1),
    mtgl_percent numeric(5,2),
    gia_serial integer,
    mtgl_dw_col_name varchar(30),
    mlv_code_l1 char(3),
    mlv_code_l2 char(3),
    mlv_code_l3 char(3),
    mlv_code_l4 char(3),
    mlv_code_l5 char(3),
    mlv_code_l6 char(3),
    mtgl_user_edit_flag char(1),
    mtgl_sub_gen char(1),
    mtgl_show char(1),
    mtgl_used_flag char(1),
    CONSTRAINT pk_module_transactions_gl_account PRIMARY KEY (com_code, mod_module_id, mtt_trans_type_1, mtt_trans_type_2, mtgl_serial)
);

-- modules (8 columns)
CREATE TABLE modules (
    mod_module_id char(10) NOT NULL,
    mod_module_name varchar(30) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    mod_module_name2 varchar(30),
    mod_code char(2),
    CONSTRAINT pk_modules PRIMARY KEY (mod_module_id)
);

-- nationality (7 columns)
CREATE TABLE nationality (
    n_code char(3) NOT NULL,
    n_name_l1 varchar(60) NOT NULL,
    n_name_l2 varchar(60),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_nationality PRIMARY KEY (n_code)
);

-- newcodes (6 columns)
CREATE TABLE newcodes (
    id double precision NOT NULL,
    ven_serial double precision NOT NULL,
    old_code varchar(30) NOT NULL,
    new_code varchar(30) NOT NULL,
    sec_insert_uid varchar(30) NOT NULL,
    sec_insert_date timestamp NOT NULL /* default dropped: current timestamp */
);

-- open_bal_item_company (8 columns)
CREATE TABLE open_bal_item_company (
    com_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    price numeric(15,5) NOT NULL,
    posted_flag char(1) NOT NULL,
    CONSTRAINT pk_open_bal_item_company PRIMARY KEY (com_code, itm_serial)
);

-- order_lines_table (17 columns)
CREATE TABLE order_lines_table (
    ord_serial double precision NOT NULL,
    ord_line_local_serial double precision NOT NULL,
    itm_serial double precision NOT NULL,
    imo_code char(3),
    itc_code char(3),
    sales_price numeric(15,5),
    order_q numeric(15,5),
    sertif_q numeric(15,5),
    out_q numeric(15,5),
    return_q numeric(15,5),
    ord_qty_date date NOT NULL,
    com_code char(3) NOT NULL,
    ord_recived_qty numeric(15,5),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_order_lines_table PRIMARY KEY (ord_serial, ord_line_local_serial, ord_qty_date, com_code)
);

-- orders_header_tabel (15 columns)
CREATE TABLE orders_header_tabel (
    com_code char(3) NOT NULL,
    ord_serial double precision NOT NULL,
    cus_serial double precision NOT NULL,
    sal_serial double precision,
    year char(9),
    system_date date,
    doc_number char(20) NOT NULL,
    no_of_quantities numeric(2),
    emp_code char(30),
    ord_doc_date date,
    sal_com_code char(3),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_orders_header_tabel PRIMARY KEY (com_code, ord_serial)
);

-- orders_quantity_table (9 columns)
CREATE TABLE orders_quantity_table (
    com_code char(3) NOT NULL,
    ord_serial double precision NOT NULL,
    ord_line_local_serial double precision NOT NULL,
    ord_qty_date date NOT NULL,
    quntity numeric(12,2),
    sec_update_uid varchar(4),
    sec_update_date timestamp,
    sec_insert_uid varchar(4),
    sec_insert_date timestamp,
    CONSTRAINT pk_orders_quantity_table PRIMARY KEY (com_code, ord_serial, ord_line_local_serial)
);

-- organization_chart (22 columns)
CREATE TABLE organization_chart (
    org_code_l1 char(3) NOT NULL,
    org_code_l2 char(3) NOT NULL,
    org_code_l3 char(3) NOT NULL,
    org_code_l4 char(3) NOT NULL,
    org_code_l5 char(3) NOT NULL,
    org_code_l6 char(3) NOT NULL,
    org_parent_code_l1 char(3),
    org_parent_code_l2 char(3),
    org_parent_code_l3 char(3),
    org_parent_code_l4 char(3),
    org_parent_code_l5 char(3),
    org_parent_code_l6 char(3),
    mlv_name_l1 varchar(60) NOT NULL,
    mlv_name_l2 varchar(60),
    mlv_children double precision NOT NULL,
    mlv_user_code char(20),
    mlv_remarks varchar(100),
    org_salaries_budget numeric(15,5),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_organization_chart PRIMARY KEY (org_code_l1, org_code_l2, org_code_l3, org_code_l4, org_code_l5, org_code_l6)
);

-- organize_follow_up_transfers (8 columns)
CREATE TABLE organize_follow_up_transfers (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    station_id integer NOT NULL,
    occupied_flag char(1) NOT NULL,
    sec_insert_uid char(50) NOT NULL,
    sec_update_uid char(50) NOT NULL,
    sec_insert_date timestamp NOT NULL,
    sec_update_date timestamp NOT NULL,
    CONSTRAINT pk_organize_follow_up_transfers PRIMARY KEY (com_code)
);

-- organize_prepare_claim (7 columns)
CREATE TABLE organize_prepare_claim (
    com_code char(3) NOT NULL,
    station_id integer NOT NULL,
    occupied_flag char(1) NOT NULL,
    sec_insert_uid varchar(8) NOT NULL,
    sec_update_uid varchar(8) NOT NULL,
    sec_insert_date timestamp NOT NULL,
    sec_update_date timestamp NOT NULL,
    CONSTRAINT pk_organize_prepare_claim PRIMARY KEY (com_code)
);

-- pay_slip_calc (11 columns)
CREATE TABLE pay_slip_calc (
    com_code char(3) NOT NULL,
    pss_serial double precision NOT NULL,
    pss_type char(1) NOT NULL,
    psc_counter integer NOT NULL,
    psc_operator char(1) NOT NULL,
    adg_code char(3) NOT NULL,
    ad_code char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_pay_slip_calc PRIMARY KEY (com_code, pss_serial, pss_type, psc_counter)
);

-- pay_slip_setup (15 columns)
CREATE TABLE pay_slip_setup (
    com_code char(3) NOT NULL,
    pss_serial double precision NOT NULL,
    pss_type char(1) NOT NULL,
    pss_desc_l1 varchar(60),
    pss_desc_l2 varchar(60),
    pss_header char(1),
    pss_displayed char(1),
    pss_computed char(1),
    pss_item_no integer,
    pss_add_sub_flag char(1),
    pss_total_flag char(1),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_pay_slip_setup PRIMARY KEY (com_code, pss_serial, pss_type)
);

-- payroll_jv_acc_header_setup (15 columns)
CREATE TABLE payroll_jv_acc_header_setup (
    com_code char(3) NOT NULL,
    pjvhs_serial real NOT NULL,
    ccc_cost_serial double precision,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    pjvhs_desc_l1 char(60) NOT NULL,
    pjvhs_desc_l2 char(60) NOT NULL,
    pjvhs_displayed char(1),
    pjvhs_d_c_flag char(1),
    pjvhs_total_flag char(1),
    pjvhs_no integer,
    pjvhs_acc_no varchar(60),
    pjvhs_cost_center_flag char(1),
    CONSTRAINT pk_payroll_jv_acc_header_setup PRIMARY KEY (com_code, pjvhs_serial)
);

-- payroll_jv_acc_lines_setup (10 columns)
CREATE TABLE payroll_jv_acc_lines_setup (
    com_code char(3) NOT NULL,
    pjvhs_serial real NOT NULL,
    pjvls_counter real NOT NULL,
    adg_code char(3) NOT NULL,
    ad_code char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    pjvls_operator char(1) NOT NULL,
    CONSTRAINT pk_payroll_jv_acc_lines_setup PRIMARY KEY (com_code, pjvhs_serial, pjvls_counter)
);

-- payslip_calc_month (9 columns)
CREATE TABLE payslip_calc_month (
    com_code char(3) NOT NULL,
    pc_year integer NOT NULL,
    pc_month integer NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    pc_flag char(1) NOT NULL,
    pc_calc_date timestamp NOT NULL,
    CONSTRAINT pk_payslip_calc_month PRIMARY KEY (com_code, pc_year, pc_month)
);

-- payslip_monthly (11 columns)
CREATE TABLE payslip_monthly (
    adg_code char(3) NOT NULL,
    com_code char(3) NOT NULL,
    em_code char(6) NOT NULL,
    pm_code char(3) NOT NULL,
    pm_year integer NOT NULL,
    pm_month integer NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    pm_value numeric(10,3) NOT NULL,
    CONSTRAINT pk_payslip_monthly PRIMARY KEY (adg_code, com_code, em_code, pm_code, pm_year, pm_month)
);

-- payslip_monthly_copy (17 columns)
CREATE TABLE payslip_monthly_copy (
    adg_code char(3) NOT NULL,
    com_code char(3) NOT NULL,
    em_code char(6) NOT NULL,
    pmc_code char(3) NOT NULL,
    pmc_year integer NOT NULL,
    pmc_month integer NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    pm_value numeric(10,3) NOT NULL,
    org_code_l1 char(3) DEFAULT '000',
    org_code_l2 char(3) DEFAULT '000',
    org_code_l3 char(3) DEFAULT '000',
    org_code_l4 char(3) DEFAULT '000',
    org_code_l5 char(3) DEFAULT '000',
    org_code_l6 char(3) DEFAULT '000',
    CONSTRAINT pk_payslip_monthly_copy PRIMARY KEY (adg_code, com_code, em_code, pmc_code, pmc_year, pmc_month)
);

-- payslip_report_temp_table (26 columns)
CREATE TABLE payslip_report_temp_table (
    com_code char(3) NOT NULL,
    em_code char(6) NOT NULL,
    prtt_type_flag char(1) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    prtt_val1 numeric(15,2),
    prtt_val2 numeric(15,2),
    prtt_val3 numeric(15,2),
    prtt_val4 numeric(15,2),
    prtt_val5 numeric(15,2),
    prtt_val6 numeric(15,2),
    prtt_val7 numeric(15,2),
    prtt_val8 numeric(15,2),
    prtt_val9 numeric(15,2),
    prtt_val10 numeric(15,2),
    prtt_val11 numeric(15,2),
    prtt_val12 numeric(15,2),
    prtt_val13 numeric(15,2),
    prtt_val14 numeric(15,2),
    prtt_val15 numeric(15,2),
    prtt_val16 numeric(15,2),
    prtt_val17 numeric(15,2),
    prtt_val18 numeric(15,2),
    prtt_total numeric(15,2),
    CONSTRAINT pk_payslip_report_temp_table PRIMARY KEY (com_code, em_code, prtt_type_flag)
);

-- payslip_sheet_setup (8 columns)
CREATE TABLE payslip_sheet_setup (
    com_code char(3) NOT NULL,
    psss_type char(1) NOT NULL,
    psss_col_name varchar(20) NOT NULL,
    adg_code char(3),
    psss_code char(3),
    psss_text varchar(60),
    psss_visable char(1),
    psss_order integer,
    CONSTRAINT pk_payslip_sheet_setup PRIMARY KEY (com_code, psss_type, psss_col_name)
);

-- pbcatcol (20 columns)
CREATE TABLE pbcatcol (
    pbc_tnam char(129) NOT NULL,
    pbc_tid integer,
    pbc_ownr char(129) NOT NULL,
    pbc_cnam char(129) NOT NULL,
    pbc_cid smallint,
    pbc_labl char(254),
    pbc_lpos smallint,
    pbc_hdr char(254),
    pbc_hpos smallint,
    pbc_jtfy smallint,
    pbc_mask char(31),
    pbc_case smallint,
    pbc_hght smallint,
    pbc_wdth smallint,
    pbc_ptrn char(31),
    pbc_bmap char(1),
    pbc_init char(254),
    pbc_cmnt char(254),
    pbc_edit char(31),
    pbc_tag char(254)
);

-- pbcatedt (7 columns)
CREATE TABLE pbcatedt (
    pbe_name char(30) NOT NULL,
    pbe_edit char(254),
    pbe_type smallint,
    pbe_cntr integer,
    pbe_seqn smallint NOT NULL,
    pbe_flag integer,
    pbe_work char(32)
);

-- pbcatfmt (4 columns)
CREATE TABLE pbcatfmt (
    pbf_name char(30) NOT NULL,
    pbf_frmt char(254),
    pbf_type smallint,
    pbf_cntr integer
);

-- pbcatvld (5 columns)
CREATE TABLE pbcatvld (
    pbv_name char(30) NOT NULL,
    pbv_vald char(254),
    pbv_type smallint,
    pbv_cntr integer,
    pbv_msg char(254)
);

-- prepare_claim (9 columns)
CREATE TABLE prepare_claim (
    com_code char(3) NOT NULL,
    pc_year numeric(4) NOT NULL,
    pc_month numeric(2) NOT NULL,
    fcs_serial double precision NOT NULL,
    pc_no_of_customers integer NOT NULL,
    sec_insert_uid varchar(8) NOT NULL,
    sec_insert_date timestamp NOT NULL,
    sec_update_uid varchar(8) NOT NULL,
    sec_update_date timestamp NOT NULL,
    CONSTRAINT pk_prepare_claim PRIMARY KEY (com_code, pc_year, pc_month, fcs_serial)
);

-- price_type (8 columns)
CREATE TABLE price_type (
    prt_code char(3) NOT NULL,
    prt_name_l1 varchar(60) NOT NULL,
    prt_name_l2 varchar(60),
    prt_remarks varchar(100),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_price_type PRIMARY KEY (prt_code)
);

-- print_foter_txt (5 columns)
CREATE TABLE print_foter_txt (
    foter_name char(10) NOT NULL,
    foter_txt1 varchar(200),
    foter_txt2 varchar(200),
    foter_txt3 varchar(200),
    foter_txt4 varchar(200),
    CONSTRAINT pk_print_foter_txt PRIMARY KEY (foter_name)
);

-- promotion (12 columns)
CREATE TABLE promotion (
    id double precision NOT NULL,
    ven_serial double precision NOT NULL,
    itm_serial double precision,
    itm_name_l1 varchar(60),
    itm_name_l2 varchar(60),
    itm_code varchar(60),
    pro_des text,
    is_name varchar(60) NOT NULL,
    sec_insert_uid varchar(8) NOT NULL,
    sec_insert_date timestamp NOT NULL /* default dropped: timestamp */,
    pro_qty numeric(15,5) NOT NULL,
    itm_unit char(3) NOT NULL,
    CONSTRAINT pk_promotion PRIMARY KEY (id)
);

-- promotion_groub_detail (13 columns)
CREATE TABLE promotion_groub_detail (
    com_code char(3) NOT NULL,
    pro_serial integer NOT NULL,
    mlv_code_l1 char(3) NOT NULL,
    mlv_code_l2 char(3) NOT NULL,
    mlv_code_l3 char(3) NOT NULL,
    mlv_code_l4 char(3) NOT NULL,
    mlv_code_l5 char(3) NOT NULL,
    mlv_code_l6 char(3) NOT NULL,
    discount_value numeric(15,5),
    discount_percent numeric(4,2),
    qty_discount_limit numeric(15,5),
    value_discount_limit numeric(15,5),
    update_flag char(1),
    CONSTRAINT pk_promotion_groub_detail PRIMARY KEY (com_code, pro_serial, mlv_code_l1, mlv_code_l2, mlv_code_l3, mlv_code_l4, mlv_code_l5, mlv_code_l6)
);

-- promotion_header (14 columns)
CREATE TABLE promotion_header (
    pro_serial integer NOT NULL,
    prt_code char(3) NOT NULL,
    start_date date NOT NULL,
    end_date date NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    start_time time NOT NULL,
    end_time time NOT NULL,
    update_flag char(1),
    com_code char(3) NOT NULL,
    sto_code char(3),
    type_flag char(1),
    CONSTRAINT pk_promotion_header PRIMARY KEY (pro_serial, com_code)
);

-- promotion_items_detail (8 columns)
CREATE TABLE promotion_items_detail (
    pro_serial integer NOT NULL,
    com_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    discount_value numeric(15,5),
    discount_percent numeric(4,2),
    qty_discount_limit numeric(15,5),
    value_discount_limit numeric(15,5),
    update_flag char(1),
    CONSTRAINT pk_promotion_items_detail PRIMARY KEY (pro_serial, com_code, itm_serial)
);

-- promotion_temp (9 columns)
CREATE TABLE promotion_temp (
    id double precision NOT NULL,
    ven_b2b_serial double precision NOT NULL,
    itm_name_l1 varchar(60),
    itm_name_l2 varchar(60),
    pro_des text,
    is_name varchar(60) NOT NULL,
    sec_insert_uid varchar(8) NOT NULL,
    sec_insert_date timestamp NOT NULL /* default dropped: timestamp */,
    pro_qty numeric(15,5) NOT NULL,
    CONSTRAINT pk_promotion_temp PRIMARY KEY (id)
);

-- purchase_order_header (44 columns)
CREATE TABLE purchase_order_header (
    com_code char(3) NOT NULL,
    po_serial double precision NOT NULL,
    ven_serial double precision,
    po_user_code char(15),
    po_fiscal_year char(11) NOT NULL,
    po_total_po_value numeric(15,5),
    po_total_transportation numeric(15,5),
    po_total_tax numeric(15,5),
    po_total_expenses numeric(15,5),
    po_total_payment numeric(15,5),
    po_remarks varchar(100),
    po_paymrnt_type char(1),
    po_contract_code char(10),
    po_delivary_side char(1),
    po_date date,
    po_total_number_of_items integer,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    po_document_type char(1),
    po_posting_date timestamp,
    po_received_flag char(1),
    sto_code char(3),
    po_start_date timestamp,
    po_end_date timestamp,
    po_average_type char(1),
    po_com_sto_flag char(1),
    po_generator char(1),
    iss_sto_code char(3),
    iss_com_code char(3),
    trans_type_code_level1 char(2),
    trans_type_code_level2 char(2),
    trans_no double precision,
    fisical_year char(11),
    po_web_flag char(1) NOT NULL DEFAULT 'N',
    b2b_flag char(1) NOT NULL DEFAULT '0',
    po_items_have_stok char(1),
    po_new_items char(1),
    po_quota_flag char(1),
    po_prom_flag char(1),
    po_date_from_issue timestamp /* default dropped: today(*) */,
    po_date_to_issue timestamp /* default dropped: today(*) */,
    po_days_issue numeric(15,5) DEFAULT 0,
    CONSTRAINT pk_purchase_order_header PRIMARY KEY (com_code, po_serial, po_fiscal_year)
);

-- purchase_order_items (35 columns)
CREATE TABLE purchase_order_items (
    com_code char(3) NOT NULL,
    po_serial double precision NOT NULL,
    poi_item_serial double precision NOT NULL,
    ven_serial double precision,
    itm_serial double precision,
    poi_delivary_date date,
    poi_quantity numeric(15,5),
    poi_item_price numeric(15,5),
    poi_lead_time numeric(5,2),
    poi_recived_qty numeric(15,5),
    poi_return_qty numeric(15,5),
    poi_remarks varchar(100),
    po_fiscal_year char(11) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    poi_recived char(1),
    poi_current_balance numeric(15,5),
    poi_reorder_point numeric(15,5),
    poi_calc_qty numeric(15,5),
    poi_po_qty numeric(15,5),
    poi_expiry_date timestamp,
    poi_start_date timestamp,
    poi_end_date timestamp,
    isp_code char(3),
    poi_factor numeric(15,5),
    poi_actual_qty numeric(15,5) NOT NULL,
    poi_status varchar(1),
    poi_b2b_sent char(1),
    poi_bonus_qty numeric(15,5) DEFAULT 0,
    poi_quota_qty numeric(15,5) DEFAULT 0,
    poi_prom_text varchar(300),
    poi_bonus_flag char(1),
    poi_other_bouns numeric(15,5) DEFAULT 0,
    CONSTRAINT pk_purchase_order_items PRIMARY KEY (com_code, po_serial, poi_item_serial, po_fiscal_year)
);

-- purchase_order_send (3 columns)
CREATE TABLE purchase_order_send (
    com_code varchar(10) NOT NULL,
    po_serial varchar(10) NOT NULL,
    user_id varchar(10) NOT NULL,
    CONSTRAINT pk_purchase_order_send PRIMARY KEY (com_code, po_serial, user_id)
);

-- purchase_order_store_items (19 columns)
CREATE TABLE purchase_order_store_items (
    com_code char(3) NOT NULL,
    po_serial double precision NOT NULL,
    po_fiscal_year char(11) NOT NULL,
    poi_item_serial double precision NOT NULL,
    sto_code char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    posi_qty numeric(15,5) NOT NULL,
    posi_recieved_qty numeric(15,5),
    posi_return_qty numeric(15,5),
    posi_current_balance numeric(15,5),
    posi_reorder_point numeric(15,5),
    posi_po_qty numeric(15,5),
    posi_calc_qty numeric(15,5),
    itm_serial double precision,
    posi_avr_cons_day numeric(15,5),
    isp_code char(3),
    CONSTRAINT pk_purchase_order_store_items PRIMARY KEY (com_code, po_serial, po_fiscal_year, poi_item_serial, sto_code)
);

-- quta (12 columns)
CREATE TABLE quta (
    ucp_code varchar(10) NOT NULL,
    itm_code varchar(20),
    itm_name_l1 varchar(60),
    itm_name_l2 varchar(60),
    itm_unit integer NOT NULL,
    sec_insert_uid varchar(60) NOT NULL,
    sec_insert_date timestamp NOT NULL /* default dropped: current timestamp */,
    id double precision NOT NULL,
    ven_serial double precision NOT NULL,
    itm_serial double precision,
    quta_no double precision NOT NULL,
    sto_code char(3) NOT NULL
);

-- ratr_transaction_header (46 columns)
CREATE TABLE ratr_transaction_header (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    transaction_type_code_level1 char(2) NOT NULL,
    transaction_type_code_level2 char(2) NOT NULL,
    transaction_number double precision NOT NULL,
    return_transaction_type_code_level1 char(2),
    return_transaction_type_code_level2 char(2),
    return_transaction_number double precision,
    ven_serial double precision,
    ratr_fisical_year char(11) NOT NULL,
    transaction_date date NOT NULL,
    invoice_number char(10),
    invoice_date date,
    shippment_number char(10),
    total_items_value numeric(15,5),
    total_tax_value numeric(15,5),
    total_discount_value numeric(15,5),
    total_custom_value numeric(15,5),
    total_other_value numeric(15,5),
    closed_flag char(1),
    accept_items_value numeric(15,5),
    accept_tax_value numeric(15,5),
    accept_sales_tax_value numeric(15,5),
    accept_custom_value numeric(15,5),
    accept_other_value numeric(15,5),
    transaction_user_number char(10),
    ratr_total_number_of_items numeric(4),
    ratr_post_flag char(1),
    ratr_remarks varchar(100),
    ratr_total_sales_tax_value numeric(15,5),
    ratr_phone char(15),
    return_fisical_year char(11),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    ratr_posting_date timestamp,
    ratr_paid_amount numeric(15,5),
    job_order_fiscal_year char(11),
    job_order_no char(10),
    cur_code char(3),
    exchange_rate numeric(16,6),
    ratr_dropped varchar(1),
    ratr_return_store char(3),
    paper_count integer DEFAULT 0,
    other_tax numeric(15,5) DEFAULT 0,
    CONSTRAINT pk_ratr_transaction_header PRIMARY KEY (com_code, sto_code, transaction_type_code_level1, transaction_type_code_level2, transaction_number, ratr_fisical_year)
);

-- ratr_transaction_header_cost (14 columns)
CREATE TABLE ratr_transaction_header_cost (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    transaction_type_code_level1 char(2) NOT NULL,
    transaction_type_code_level2 char(2) NOT NULL,
    transaction_number double precision NOT NULL,
    mtgl_account_serial double precision NOT NULL,
    cost_value numeric(15,5),
    cost_percent numeric(5,2),
    ratr_fisical_year char(11) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    chrt_serial double precision,
    CONSTRAINT pk_ratr_transaction_header_cost PRIMARY KEY (com_code, sto_code, transaction_type_code_level1, transaction_type_code_level2, transaction_number, mtgl_account_serial, ratr_fisical_year)
);

-- ratr_transaction_header_po (13 columns)
CREATE TABLE ratr_transaction_header_po (
    sto_code char(3) NOT NULL,
    transaction_type_code_level1 char(2) NOT NULL,
    transaction_type_code_level2 char(2) NOT NULL,
    transaction_number double precision NOT NULL,
    po_serial double precision NOT NULL,
    ratr_po_remarks char(10),
    ratr_fisical_year char(11) NOT NULL,
    po_fiscal_year char(11) NOT NULL,
    com_code char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_ratr_transaction_header_po PRIMARY KEY (sto_code, transaction_type_code_level1, transaction_type_code_level2, transaction_number, po_serial, ratr_fisical_year, po_fiscal_year, com_code)
);

-- ratr_transaction_header_temp (46 columns)
CREATE TABLE ratr_transaction_header_temp (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    transaction_type_code_level1 char(2) NOT NULL,
    transaction_type_code_level2 char(2) NOT NULL,
    transaction_number double precision NOT NULL,
    return_transaction_type_code_level1 char(2),
    return_transaction_type_code_level2 char(2),
    return_transaction_number double precision,
    ven_serial double precision,
    ratr_fisical_year char(11) NOT NULL,
    transaction_date date NOT NULL,
    invoice_number char(10),
    invoice_date date,
    shippment_number char(10),
    total_items_value numeric(15,5),
    total_tax_value numeric(15,5),
    total_discount_value numeric(15,5),
    total_custom_value numeric(15,5),
    total_other_value numeric(15,5),
    closed_flag char(1),
    accept_items_value numeric(15,5),
    accept_tax_value numeric(15,5),
    accept_sales_tax_value numeric(15,5),
    accept_custom_value numeric(15,5),
    accept_other_value numeric(15,5),
    transaction_user_number char(10),
    ratr_total_number_of_items numeric(4),
    ratr_post_flag char(1),
    ratr_remarks varchar(100),
    ratr_total_sales_tax_value numeric(15,5),
    ratr_phone char(15),
    return_fisical_year char(11),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    ratr_posting_date timestamp,
    ratr_paid_amount numeric(15,5),
    job_order_fiscal_year char(11),
    job_order_no char(10),
    cur_code char(3),
    exchange_rate numeric(16,6),
    ratr_dropped varchar(1),
    ratr_return_store char(3),
    paper_count integer DEFAULT 0,
    other_tax numeric(15,5) DEFAULT 0,
    CONSTRAINT pk_ratr_transaction_header_temp PRIMARY KEY (com_code, sto_code, transaction_type_code_level1, transaction_type_code_level2, transaction_number, ratr_fisical_year)
);

-- ratr_transaction_items (44 columns)
CREATE TABLE ratr_transaction_items (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    transaction_type_code_level1 char(2) NOT NULL,
    transaction_type_code_level2 char(2) NOT NULL,
    transaction_number double precision NOT NULL,
    ratr_item_serial double precision NOT NULL,
    trx_measure_unit char(3),
    requested_unit char(3),
    ven_serial double precision,
    itm_serial double precision,
    expiration_date date,
    trx_quantity numeric(15,5),
    requisted_quantity numeric(15,5),
    ratr_unit_price numeric(15,5),
    receiving_quantity numeric(15,5),
    addition_quantity numeric(15,5),
    return_quantity numeric(15,5),
    discount_on_item_from_rule_value numeric(15,5),
    discount_on_item_from_document_value numeric(15,5),
    total_customs_value numeric(15,5),
    other_cost_value numeric(15,5),
    item_expense_distribution numeric(15,5),
    ratr_itm_tax_value numeric(15,5),
    ratr_itm_sales_tax_value numeric(15,5),
    ratr_total_quantity_items numeric(15,5),
    ratr_total_quantity_price numeric(15,5),
    ratr_fisical_year char(11) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    other_sto_code char(3),
    ratr_last_pur_price numeric(15,5),
    po_serial double precision,
    po_fiscal_year char(11),
    poi_item_serial double precision,
    ratr_factor numeric(15,5),
    ratr_sales_price numeric(15,5),
    ratr_notes varchar(500),
    itm_input_code varchar(30),
    itm_input_code_no integer,
    previous_balance numeric(15,5) DEFAULT 0,
    next_balance numeric(15,5) DEFAULT 0,
    ratr_other_bouns numeric(15,5) DEFAULT 0,
    CONSTRAINT pk_ratr_transaction_items PRIMARY KEY (com_code, sto_code, transaction_type_code_level1, transaction_type_code_level2, transaction_number, ratr_item_serial, ratr_fisical_year)
);

-- ratr_transaction_items_temp (44 columns)
CREATE TABLE ratr_transaction_items_temp (
    com_code char(3) NOT NULL,
    sto_code char(3) NOT NULL,
    transaction_type_code_level1 char(2) NOT NULL,
    transaction_type_code_level2 char(2) NOT NULL,
    transaction_number double precision NOT NULL,
    ratr_item_serial double precision NOT NULL,
    trx_measure_unit char(3),
    requested_unit char(3),
    ven_serial double precision,
    itm_serial double precision,
    expiration_date date,
    trx_quantity numeric(15,5),
    requisted_quantity numeric(15,5),
    ratr_unit_price numeric(15,5),
    receiving_quantity numeric(15,5) NOT NULL DEFAULT 0,
    addition_quantity numeric(15,5),
    return_quantity numeric(15,5),
    discount_on_item_from_rule_value numeric(15,5),
    discount_on_item_from_document_value numeric(15,5),
    total_customs_value numeric(15,5),
    other_cost_value numeric(15,5),
    item_expense_distribution numeric(15,5),
    ratr_itm_tax_value numeric(15,5),
    ratr_itm_sales_tax_value numeric(15,5),
    ratr_total_quantity_items numeric(15,5),
    ratr_total_quantity_price numeric(15,5),
    ratr_fisical_year char(11) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    other_sto_code char(3),
    ratr_last_pur_price numeric(15,5),
    po_serial double precision,
    po_fiscal_year char(11),
    poi_item_serial double precision,
    ratr_factor numeric(15,5),
    ratr_sales_price numeric(15,5),
    ratr_notes varchar(500),
    itm_input_code varchar(30),
    itm_input_code_no integer,
    previous_balance numeric(15,5) DEFAULT 0,
    next_balance numeric(15,5) DEFAULT 0,
    ratr_other_bouns numeric(15,5) DEFAULT 0,
    CONSTRAINT pk_ratr_transaction_items_temp PRIMARY KEY (com_code, sto_code, transaction_type_code_level1, transaction_type_code_level2, transaction_number, ratr_item_serial, ratr_fisical_year)
);

-- reference_for_transfer_between_branches (14 columns)
CREATE TABLE reference_for_transfer_between_branches (
    com_code varchar(3) NOT NULL,
    sto_to_code varchar(3) NOT NULL,
    sto_from_code varchar(3) NOT NULL,
    trans_number double precision NOT NULL,
    fiscal_year varchar(10) NOT NULL,
    trans_update_date timestamp NOT NULL,
    number_of_items double precision NOT NULL,
    sent_flag char(1) NOT NULL,
    request_flag char(1) NOT NULL,
    received_flag char(1) NOT NULL,
    sec_insert_uid varchar(50) NOT NULL,
    sec_update_uid varchar(50) NOT NULL,
    sec_insert_date timestamp NOT NULL,
    sec_update_date timestamp NOT NULL,
    CONSTRAINT pk_reference_for_transfer_between_branches PRIMARY KEY (com_code, sto_to_code, sto_from_code, trans_number, fiscal_year)
);

-- repeated_transaction (18 columns)
CREATE TABLE repeated_transaction (
    rt_serial double precision NOT NULL,
    com_code char(3) NOT NULL,
    adg_code char(3),
    ad_code char(3),
    em_code char(6),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    rt_date timestamp NOT NULL,
    rt_value numeric(10,2) NOT NULL,
    rt_mounth_count integer,
    rt_liquidate_date timestamp,
    rt_liquidate_value numeric(10,2),
    rt_persent numeric(5,2),
    rt_mounths_counter integer,
    rt_last_calc_date timestamp,
    rt_type char(1),
    CONSTRAINT pk_repeated_transaction PRIMARY KEY (rt_serial, com_code)
);

-- replacement_item (9 columns)
CREATE TABLE replacement_item (
    com_code char(3) NOT NULL,
    base_itm_serial double precision NOT NULL,
    replacment_itm_serial double precision NOT NULL,
    itr_date timestamp,
    itr_remarks varchar(60),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_replacement_item PRIMARY KEY (com_code, base_itm_serial, replacment_itm_serial)
);

-- request_for_quotation (14 columns)
CREATE TABLE request_for_quotation (
    com_code char(3) NOT NULL,
    rfq_serial double precision NOT NULL,
    ven_serial double precision NOT NULL,
    rfq_code char(6),
    rfq_fiscal_year char(11) NOT NULL,
    rfq_system_date date,
    rfq_date date,
    rfq_answer_date date,
    rfq_total_items numeric(6),
    rfq_remarks varchar(100),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_request_for_quotation PRIMARY KEY (com_code, rfq_serial, rfq_fiscal_year)
);

-- requisition_header (18 columns)
CREATE TABLE requisition_header (
    com_code char(3) NOT NULL,
    req_serial double precision NOT NULL,
    org_code_l1 char(3),
    org_code_l2 char(3),
    org_code_l3 char(3),
    org_code_l4 char(3),
    org_code_l5 char(3),
    org_code_l6 char(3),
    req_user_code char(10),
    req_fisical_year char(11) NOT NULL,
    req_date date,
    req_type char(1),
    req_total_number_of_items integer,
    req_remarks varchar(100),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_requisition_header PRIMARY KEY (com_code, req_serial, req_fisical_year)
);

-- requisition_items (14 columns)
CREATE TABLE requisition_items (
    com_code char(3) NOT NULL,
    req_serial double precision NOT NULL,
    itm_serial double precision NOT NULL,
    rqi_serial double precision NOT NULL,
    rqi_request_quantity numeric(15,5),
    rqi_approved_quantity numeric(15,5),
    rqi_recived_quantity numeric(15,5),
    rqi_recived_date date,
    rqi_remarks varchar(100),
    req_fisical_year char(11) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_requisition_items PRIMARY KEY (com_code, req_serial, rqi_serial, req_fisical_year)
);

-- salary_time_effect (14 columns)
CREATE TABLE salary_time_effect (
    adg_code char(3) NOT NULL,
    com_code char(3) NOT NULL,
    ste_code char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    ste_name_l1 varchar(60) NOT NULL,
    ste_name_l2 varchar(60),
    ste_treatment_type char(1),
    ste_day_hour_flag char(1),
    ste_payslip_flag char(1),
    ste_multiplay_factor numeric(15,5),
    ste_v_type_flag char(1),
    CONSTRAINT pk_salary_time_effect PRIMARY KEY (adg_code, com_code, ste_code)
);

-- salary_transaction_detail (15 columns)
CREATE TABLE salary_transaction_detail (
    st_serial double precision NOT NULL,
    com_code char(3) NOT NULL,
    st_fiscal_year char(11) NOT NULL,
    st_trans_type1 char(2) NOT NULL,
    st_trans_type2 char(2) NOT NULL,
    st_line_serial double precision NOT NULL,
    em_code char(6) NOT NULL,
    eb_serial double precision NOT NULL,
    eb_bank_no varchar(30) NOT NULL,
    st_total_salary numeric(10,3) NOT NULL,
    st_value numeric(10,3) NOT NULL,
    sec_update_uid varchar(10) NOT NULL,
    sec_update_date timestamp NOT NULL,
    sec_insert_date timestamp NOT NULL,
    sec_insert_uid varchar(10) NOT NULL,
    CONSTRAINT pk_salary_transaction_detail PRIMARY KEY (st_serial, com_code, st_fiscal_year, st_trans_type1, st_trans_type2, st_line_serial)
);

-- salary_transaction_header (14 columns)
CREATE TABLE salary_transaction_header (
    st_serial double precision NOT NULL,
    com_code char(3) NOT NULL,
    st_fiscal_year char(11) NOT NULL,
    st_trans_type1 char(2) NOT NULL,
    st_trans_type2 char(2) NOT NULL,
    st_date timestamp NOT NULL,
    bnk_code char(3),
    st_trans_type char(1) NOT NULL DEFAULT 0,
    st_month integer NOT NULL,
    st_year integer NOT NULL,
    sec_update_uid varchar(10) NOT NULL,
    sec_update_date timestamp NOT NULL,
    sec_insert_date timestamp NOT NULL,
    sec_insert_uid varchar(10) NOT NULL,
    CONSTRAINT pk_salary_transaction_header PRIMARY KEY (st_serial, com_code, st_fiscal_year, st_trans_type1, st_trans_type2)
);

-- sales_order_followup (21 columns)
CREATE TABLE sales_order_followup (
    com_code char(3) NOT NULL,
    so_serial double precision NOT NULL,
    so_fiscal_year char(11) NOT NULL,
    dlv_sto_code char(3) NOT NULL,
    cus_serial double precision NOT NULL,
    create_date timestamp,
    create_uid varchar(8),
    first_send_date timestamp,
    first_send_uid varchar(8),
    first_accept_date timestamp,
    first_accept_uid varchar(8),
    last_send_date timestamp,
    last_send_uid varchar(8),
    last_accept_date timestamp,
    last_accept_uid varchar(8),
    save_no_post_date timestamp,
    save_no_post_uid varchar(8),
    save_post_date timestamp,
    save_post_uid varchar(8),
    dlv_date timestamp,
    dlv_uid varchar(8),
    CONSTRAINT pk_sales_order_followup PRIMARY KEY (com_code, so_serial, so_fiscal_year)
);

-- sales_order_header (24 columns)
CREATE TABLE sales_order_header (
    com_code char(3) NOT NULL,
    so_serial double precision NOT NULL,
    cus_serial double precision NOT NULL,
    so_fiscal_year char(11) NOT NULL,
    so_type char(1) NOT NULL,
    so_date date NOT NULL,
    so_document_no char(10) NOT NULL,
    dlv_sto_code char(3) NOT NULL,
    so_address varchar(60),
    so_remarks varchar(100),
    so_total_value numeric(15,5) NOT NULL DEFAULT 0,
    so_items_status char(1) NOT NULL DEFAULT 'N',
    so_web_status char(1) NOT NULL DEFAULT 'N',
    so_total_number_items double precision NOT NULL,
    sec_update_uid varchar(8) NOT NULL,
    sec_update_date timestamp NOT NULL,
    sec_insert_date timestamp NOT NULL,
    sec_insert_uid varchar(8) NOT NULL,
    so_posting_date timestamp NOT NULL,
    creation_type char(1),
    so_total_issue numeric(15,5) DEFAULT 0,
    so_total_return numeric(15,5) DEFAULT 0,
    job_fiscal_year char(11),
    job_serial double precision,
    CONSTRAINT pk_sales_order_header PRIMARY KEY (com_code, so_serial, so_fiscal_year)
);

-- sales_order_items (16 columns)
CREATE TABLE sales_order_items (
    com_code char(3) NOT NULL,
    so_serial double precision NOT NULL,
    so_fiscal_year char(11) NOT NULL,
    so_item_serial double precision NOT NULL,
    itm_serial double precision NOT NULL,
    expiry_date date,
    isp_code char(3) NOT NULL,
    so_qty numeric(15,5) NOT NULL DEFAULT 0,
    dlv_sto_code char(3) NOT NULL,
    actual_sto_code char(3) NOT NULL,
    item_price numeric(15,5) NOT NULL,
    waiting_flag char(1) NOT NULL DEFAULT 0,
    so_received_qty numeric(15,5) NOT NULL DEFAULT 0,
    so_return_qty numeric(15,5) NOT NULL DEFAULT 0,
    item_cus_serial double precision NOT NULL,
    item_status char(1) NOT NULL DEFAULT 'N',
    CONSTRAINT pk_sales_order_items PRIMARY KEY (com_code, so_serial, so_fiscal_year, so_item_serial)
);

-- sales_tax_transaction (15 columns)
CREATE TABLE sales_tax_transaction (
    com_code char(3) NOT NULL,
    stt_date date NOT NULL,
    stt_serial integer NOT NULL,
    tax_amount numeric(15,5),
    document_amount numeric(15,5),
    cus_ven_serial double precision,
    stt_module_id char(6),
    store_code char(3),
    trans_type_1 char(2),
    trans_type_2 char(2),
    trans_serial double precision,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_sales_tax_transaction PRIMARY KEY (com_code, stt_date, stt_serial)
);

-- salesman (33 columns)
CREATE TABLE salesman (
    sal_serial double precision NOT NULL,
    cou_code_l1 char(3),
    cou_code_l2 char(3),
    cou_code_l3 char(3),
    cou_code_l4 char(3),
    cou_code_l5 char(3),
    cou_code_l6 char(3),
    sal_name_1 varchar(60) NOT NULL,
    sal_name_2 varchar(60),
    sal_add varchar(60),
    sal_phone char(15),
    sal_accounting_method char(1),
    sal_commission char(1),
    sal_work_line varchar(60),
    sal_type char(1),
    sal_code varchar(30) NOT NULL,
    com_code char(3) NOT NULL,
    sal_total_commesions numeric(15,5),
    sal_total_withdrawals numeric(15,5),
    sal_total_returns numeric(15,5),
    sal_total_cash_invoices numeric(15,5),
    sal_total_credit_invoices numeric(15,5),
    sal_total_collections numeric(15,5),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    sal_comm_precent numeric(5,2),
    sal_down_payment numeric(15,5),
    chrt_serial double precision,
    sal_account_code char(30),
    sal_category char(1),
    sal_discount_percent numeric(6,4) DEFAULT 0,
    CONSTRAINT pk_salesman PRIMARY KEY (sal_serial, com_code)
);

-- script_status (4 columns)
CREATE TABLE script_status (
    code integer NOT NULL,
    datto date,
    status varchar(3),
    tex_error varchar(200),
    CONSTRAINT pk_script_status PRIMARY KEY (code)
);

-- sectors (7 columns)
CREATE TABLE sectors (
    sector_code char(3) NOT NULL,
    sector_name_1 varchar(60) NOT NULL,
    sector_name_2 varchar(60),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_sectors PRIMARY KEY (sector_code)
);

-- security_groupings (2 columns)
CREATE TABLE security_groupings (
    user_code char(8) NOT NULL,
    sec_user_code char(8) NOT NULL,
    CONSTRAINT pk_security_groupings PRIMARY KEY (user_code, sec_user_code)
);

-- security_info (5 columns)
CREATE TABLE security_info (
    user_code char(8) NOT NULL,
    com_code char(3) NOT NULL,
    control varchar(64) NOT NULL,
    status char(1),
    "window" varchar(64) NOT NULL,
    CONSTRAINT pk_security_info PRIMARY KEY (user_code, com_code, control, "window")
);

-- security_template (5 columns)
CREATE TABLE security_template (
    "window" varchar(64) NOT NULL,
    control varchar(64) NOT NULL,
    object_type varchar(24),
    description1 varchar(100),
    description2 varchar(100),
    CONSTRAINT pk_security_template PRIMARY KEY ("window", control)
);

-- security_users (6 columns)
CREATE TABLE security_users (
    user_code char(8) NOT NULL,
    user_name char(50),
    user_status char(1),
    user_type char(1),
    pass_word char(15),
    lang char(3),
    CONSTRAINT pk_security_users PRIMARY KEY (user_code)
);

-- serials (2 columns)
CREATE TABLE serials (
    table_name char(50) NOT NULL,
    last_serial double precision,
    CONSTRAINT pk_serials PRIMARY KEY (table_name)
);

-- shift_report (12 columns)
CREATE TABLE shift_report (
    shift_serial double precision /* default dropped: autoincrement */,
    user_code char(15),
    d_start timestamp,
    d_end timestamp,
    cash numeric(15,5),
    credit numeric(15,5),
    visa numeric(15,5),
    actual_cash numeric(15,5),
    actual_credit numeric(15,5),
    actual_visa numeric(15,5),
    sto_code char(3),
    new_user_code char(15)
);

-- shifts (8 columns)
CREATE TABLE shifts (
    com_code char(3) NOT NULL,
    shft_code char(2) NOT NULL,
    shft_from time NOT NULL,
    shft_to time NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_shifts PRIMARY KEY (com_code, shft_code)
);

-- shifts_money (75 columns)
CREATE TABLE shifts_money (
    com_code char(3) NOT NULL,
    shft_code char(2) NOT NULL,
    shftmny_date timestamp NOT NULL,
    shftmny_serial double precision NOT NULL,
    shftmny_user_id char(8) NOT NULL,
    shftmny_money_in_open_1 numeric(15,5),
    shftmny_money_in_open_2 numeric(15,5),
    shftmny_money_in_open_3 numeric(15,5),
    shftmny_money_in_open_4 numeric(15,5),
    shftmny_money_in_open_5 numeric(15,5),
    shftmny_money_in_open_6 numeric(15,5),
    shftmny_money_in_open_7 numeric(15,5),
    shftmny_money_in_open_8 numeric(15,5),
    shftmny_money_in_open_9 numeric(15,5),
    shftmny_money_in_open_10 numeric(15,5),
    shftmny_money_in_1 numeric(15,5),
    shftmny_money_in_2 numeric(15,5),
    shftmny_money_in_3 numeric(15,5),
    shftmny_money_in_4 numeric(15,5),
    shftmny_money_in_5 numeric(15,5),
    shftmny_money_in_6 numeric(15,5),
    shftmny_money_in_7 numeric(15,5),
    shftmny_money_in_8 numeric(15,5),
    shftmny_money_in_9 numeric(15,5),
    shftmny_money_in_10 numeric(15,5),
    shftmny_money_out_1 numeric(15,5),
    shftmny_money_out_2 numeric(15,5),
    shftmny_money_out_3 numeric(15,5),
    shftmny_money_out_4 numeric(15,5),
    shftmny_money_out_5 numeric(15,5),
    shftmny_money_out_6 numeric(15,5),
    shftmny_money_out_7 numeric(15,5),
    shftmny_money_out_8 numeric(15,5),
    shftmny_money_out_9 numeric(15,5),
    shftmny_money_out_10 numeric(15,5),
    shftmny_money_out_open_1 numeric(15,5),
    shftmny_money_out_open_2 numeric(15,5),
    shftmny_money_out_open_3 numeric(15,5),
    shftmny_money_out_open_4 numeric(15,5),
    shftmny_money_out_open_5 numeric(15,5),
    shftmny_money_out_open_6 numeric(15,5),
    shftmny_money_out_open_7 numeric(15,5),
    shftmny_money_out_open_8 numeric(15,5),
    shftmny_money_out_open_9 numeric(15,5),
    shftmny_money_out_open_10 numeric(15,5),
    shftmny_start timestamp,
    shftmny_end timestamp,
    shftmny_closed char(1),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    shftmny_actual_cash numeric(15,5),
    shftmny_actual_credit numeric(15,5),
    shftmny_actual_card numeric(15,5),
    cash_serial integer NOT NULL,
    shftmny_money_in_open_11 numeric(15,5),
    shftmny_money_in_open_12 numeric(15,5),
    shftmny_money_in_open_13 numeric(15,5),
    shftmny_money_out_open_11 numeric(15,5),
    shftmny_money_out_open_12 numeric(15,5),
    shftmny_money_out_open_13 numeric(15,5),
    shftmny_money_in_11 numeric(15,5),
    shftmny_money_in_12 numeric(15,5),
    shftmny_money_in_13 numeric(15,5),
    shftmny_money_out_11 numeric(15,5),
    shftmny_money_out_12 numeric(15,5),
    shftmny_money_out_13 numeric(15,5),
    shftmny_handing char(1),
    shftmny_add1 numeric(15,5),
    shftmny_add2 numeric(15,5),
    shftmny_add3 numeric(15,5),
    shftmny_add4 numeric(15,5),
    shftmny_add5 numeric(15,5),
    shftmny_add6 numeric(15,5),
    CONSTRAINT pk_shifts_money PRIMARY KEY (com_code, shft_code, shftmny_date, shftmny_serial, cash_serial)
);

-- shortcut_setup (12 columns)
CREATE TABLE shortcut_setup (
    window_lang char(3) NOT NULL,
    user_id char(8) NOT NULL,
    window_name varchar(64) NOT NULL,
    window_desc varchar(100),
    window_parameter varchar(30) NOT NULL,
    show_flag char(1),
    button_order integer,
    button_color double precision,
    sec_update_uid varchar(8),
    sec_update_date timestamp /* default dropped: timestamp */,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp /* default dropped: timestamp */,
    CONSTRAINT pk_shortcut_setup PRIMARY KEY (window_lang, user_id, window_name, window_parameter)
);

-- social_status (9 columns)
CREATE TABLE social_status (
    ss_code char(3) NOT NULL,
    ss_name_l1 varchar(60) NOT NULL,
    ss_name_l2 varchar(60),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    ss_year_exempt_limit numeric(15,5),
    ss_year_raise numeric(15,5),
    CONSTRAINT pk_social_status PRIMARY KEY (ss_code)
);

-- store_date_serial (7 columns)
CREATE TABLE store_date_serial (
    sto_code char(3) NOT NULL,
    com_code char(3) NOT NULL,
    sds_module char(3) NOT NULL,
    sds_type1 char(2) NOT NULL,
    sds_type2 char(2) NOT NULL,
    sds_date timestamp NOT NULL,
    sds_serial double precision,
    CONSTRAINT pk_store_date_serial PRIMARY KEY (sto_code, com_code, sds_module, sds_type1, sds_type2, sds_date)
);

-- store_date_serial_ext (9 columns)
CREATE TABLE store_date_serial_ext (
    sto_code char(3) NOT NULL,
    com_code char(3) NOT NULL,
    sds_module char(3) NOT NULL,
    sds_type1 char(2) NOT NULL,
    sds_type2 char(2) NOT NULL,
    sds_type3 double precision NOT NULL,
    sds_life_flag char(1) NOT NULL,
    sds_date timestamp NOT NULL,
    sds_serial double precision NOT NULL,
    CONSTRAINT pk_store_date_serial_ext PRIMARY KEY (sto_code, com_code, sds_module, sds_type1, sds_type2, sds_type3, sds_life_flag, sds_date)
);

-- store_types (8 columns)
CREATE TABLE store_types (
    stt_code char(3) NOT NULL,
    stt_name_l1 varchar(60) NOT NULL,
    stt_name_l2 varchar(60),
    stt_remarks varchar(100),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_store_types PRIMARY KEY (stt_code)
);

-- stores (20 columns)
CREATE TABLE stores (
    sto_code char(3) NOT NULL,
    stt_code char(3) NOT NULL,
    cou_code_l1 char(3),
    cou_code_l2 char(3),
    cou_code_l3 char(3),
    cou_code_l4 char(3),
    cou_code_l5 char(3),
    cou_code_l6 char(3),
    sto_name_l1 varchar(60) NOT NULL,
    sto_name_l2 varchar(60),
    sto_remarks varchar(100),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    chrt_serial double precision,
    sto_main_purchase char(1),
    sto_reorder_cover_day smallint,
    sto_max_cover_day smallint,
    br_serial double precision,
    CONSTRAINT pk_stores PRIMARY KEY (sto_code)
);

-- system_balance (38 columns)
CREATE TABLE system_balance (
    mod_module_id char(10) NOT NULL,
    mtt_trans_type_1 char(2) NOT NULL,
    mtt_trans_type_2 char(2) NOT NULL,
    com_code char(3) NOT NULL,
    st_fiscal_year char(11) NOT NULL,
    code_serial double precision NOT NULL,
    st_month smallint NOT NULL,
    itm_serial double precision,
    cus_serial double precision,
    ven_serial double precision,
    st_counter integer,
    st_qty numeric(20,5),
    st_sales_value numeric(20,5),
    st_cost_value numeric(20,5),
    st_open_balance numeric(20,5),
    st_debit_cash numeric(20,5),
    st_credit_cash numeric(20,5),
    st_debit_note numeric(20,5),
    st_cerdit_note numeric(20,5),
    st_balance_1 numeric(20,5),
    st_balance_2 numeric(20,5),
    st_balance_3 numeric(20,5),
    st_balance_4 numeric(20,5),
    st_balance_5 numeric(20,5),
    st_balance_6 numeric(20,5),
    st_balance_7 numeric(20,5),
    st_balance_8 numeric(20,5),
    st_balance_9 numeric(20,5),
    st_balance_10 numeric(20,5),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    st_store_code char(3) NOT NULL,
    sto_code char(3),
    calendar_month numeric(2),
    calendar_year numeric(4),
    sal_serial double precision,
    CONSTRAINT pk_system_balance PRIMARY KEY (mod_module_id, mtt_trans_type_1, mtt_trans_type_2, com_code, st_fiscal_year, code_serial, st_month, st_store_code)
);

-- system_messages (8 columns)
CREATE TABLE system_messages (
    lng_id char(3) NOT NULL,
    mes_id double precision NOT NULL,
    mes_class char(2) NOT NULL,
    mes_text varchar(200) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_system_messages PRIMARY KEY (lng_id, mes_id)
);

-- system_parameter (12 columns)
CREATE TABLE system_parameter (
    com_code char(3) NOT NULL,
    module_id char(3) NOT NULL,
    window_name char(60) NOT NULL,
    control_name char(25) NOT NULL,
    column_name char(30) NOT NULL,
    status char(1),
    initial_value varchar(100),
    value_1 varchar(50),
    value_2 varchar(50),
    sp_comment varchar(100),
    sp_show char(1),
    detail_disc varchar(500),
    CONSTRAINT pk_system_parameter PRIMARY KEY (com_code, module_id, window_name, control_name, column_name)
);

-- sysuserperm (8 columns)
CREATE TABLE sysuserperm (
    user_id real,
    user_name char(128),
    resourceauth char(1),
    dbaauth char(1),
    scheduleauth char(1),
    publishauth char(1),
    remotedbaauth char(1),
    user_group char(1)
);

-- t_db (2 columns)
CREATE TABLE t_db (
    t_name char(18) NOT NULL,
    t_p char(12) NOT NULL
);

-- table_columns_specs (8 columns)
CREATE TABLE table_columns_specs (
    ts_table_name varchar(60) NOT NULL,
    tcs_column_name varchar(60) NOT NULL,
    tcs_primary_key char(1) NOT NULL,
    tcs_autoincrement char(10) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_table_columns_specs PRIMARY KEY (ts_table_name, tcs_column_name)
);

-- table_specs (5 columns)
CREATE TABLE table_specs (
    ts_table_name varchar(60) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_table_specs PRIMARY KEY (ts_table_name)
);

-- time_designator_daily (15 columns)
CREATE TABLE time_designator_daily (
    com_code char(3) NOT NULL,
    em_code char(6) NOT NULL,
    adg_code char(3) NOT NULL,
    tdd_date timestamp NOT NULL,
    ste_code char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    tdd_days_count numeric(5,2),
    tdd_hours_count numeric(5,2),
    tdd_confirm_flag char(1),
    tdd_alter_day timestamp,
    tdd_day_type char(1),
    tdd_end_date timestamp,
    CONSTRAINT pk_time_designator_daily PRIMARY KEY (com_code, em_code, adg_code, tdd_date, ste_code)
);

-- time_sheet_transaction (24 columns)
CREATE TABLE time_sheet_transaction (
    com_code char(3) NOT NULL,
    em_code char(6) NOT NULL,
    coc_code_l1 char(3) NOT NULL,
    coc_code_l2 char(3) NOT NULL,
    coc_code_l3 char(3) NOT NULL,
    coc_code_l4 char(3) NOT NULL,
    coc_code_l5 char(3) NOT NULL,
    coc_code_l6 char(3) NOT NULL,
    tst_date timestamp NOT NULL,
    tst_from_hour time,
    tst_to_hour time,
    tst_day_type char(1),
    tst_normal_time numeric(4,2),
    tst_over_time1 numeric(4,2),
    tst_over_time2 numeric(4,2),
    tst_over_time3 numeric(4,2),
    tst_over_time4 numeric(4,2),
    tst_over_time5 numeric(4,2),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    tst_date_2 timestamp,
    tst_flag_date_time char(1),
    CONSTRAINT pk_time_sheet_transaction PRIMARY KEY (com_code, em_code, coc_code_l1, coc_code_l2, coc_code_l3, coc_code_l4, coc_code_l5, coc_code_l6, tst_date)
);

-- trans_details (5 columns)
CREATE TABLE trans_details (
    id integer NOT NULL,
    "name" varchar(18),
    action_date timestamp,
    flg varchar(5),
    id_pw varchar(12)
);

-- trans_items (2 columns)
CREATE TABLE trans_items (
    itm_serial double precision NOT NULL,
    itm_code char(30),
    CONSTRAINT pk_trans_items PRIMARY KEY (itm_serial)
);

-- unique_columns (8 columns)
CREATE TABLE unique_columns (
    tab_ts_table_name varchar(60) NOT NULL,
    tcs_column_name varchar(60) NOT NULL,
    ts_table_name varchar(60) NOT NULL,
    unc_group char(10) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_unique_columns PRIMARY KEY (tab_ts_table_name, tcs_column_name, ts_table_name, unc_group)
);

-- update_item_balance (8 columns)
CREATE TABLE update_item_balance (
    com_code char(3) NOT NULL,
    station_id char(3) NOT NULL,
    function_name char(200) NOT NULL,
    update_done_flag char(1) NOT NULL,
    sec_insert_uid char(50) NOT NULL,
    sec_update_uid char(50) NOT NULL,
    sec_insert_date timestamp NOT NULL,
    sec_update_date timestamp NOT NULL,
    CONSTRAINT pk_update_item_balance PRIMARY KEY (com_code, function_name)
);

-- updated_items (15 columns)
CREATE TABLE updated_items (
    id double precision NOT NULL,
    ven_serial double precision NOT NULL,
    is_name1 varchar(60) NOT NULL,
    nprice numeric(15,5) NOT NULL,
    status char(1) NOT NULL DEFAULT 'N',
    "time" timestamp NOT NULL /* default dropped: current timestamp */,
    uid varchar(8) NOT NULL,
    discount1 numeric(15,5) NOT NULL,
    discount2 numeric(15,5) NOT NULL,
    discount3 numeric(15,5) NOT NULL,
    selltax numeric(15,5) NOT NULL,
    factor char(3) NOT NULL,
    sec_insert_uid varchar(8) NOT NULL,
    date1 date NOT NULL,
    sec_insert_date timestamp NOT NULL /* default dropped: current timestamp */,
    CONSTRAINT pk_updated_items PRIMARY KEY (id)
);

-- user_company (3 columns)
CREATE TABLE user_company (
    com_code char(3) NOT NULL,
    user_code char(8) NOT NULL,
    sal_serial double precision,
    CONSTRAINT pk_user_company PRIMARY KEY (com_code, user_code)
);

-- user_company_store (4 columns)
CREATE TABLE user_company_store (
    com_code char(3) NOT NULL,
    user_code char(8) NOT NULL,
    sto_code char(3) NOT NULL,
    ucs_status char(1),
    CONSTRAINT pk_user_company_store PRIMARY KEY (com_code, user_code, sto_code)
);

-- vendor (40 columns)
CREATE TABLE vendor (
    ven_serial double precision NOT NULL,
    ven_code varchar(30) NOT NULL,
    cou_code_l1 char(3),
    cou_code_l2 char(3),
    cou_code_l3 char(3),
    cou_code_l4 char(3),
    cou_code_l5 char(3),
    cou_code_l6 char(3),
    cur_code char(3),
    ven_name_l1 varchar(60) NOT NULL,
    ven_name_l2 varchar(60),
    ven_type char(1) NOT NULL,
    ven_nature char(1) NOT NULL,
    ven_manager_1 varchar(60),
    ven_manager_2 varchar(60),
    ven_manager_3 varchar(60),
    ven_address varchar(100),
    ven_telephone_1 varchar(15),
    ven_telephone_2 varchar(15),
    ven_fax_1 varchar(15),
    ven_fax_2 varchar(15),
    ven_telex varchar(15),
    ven_postal_number varchar(15),
    ven_dealing_type char(2) NOT NULL,
    ven_bank_account varchar(15),
    ven_gl_account char(6),
    ven_tax_number char(6),
    ven_sales_tax_number varchar(20),
    holding_ven_serial double precision,
    ven_company_type varchar(40),
    ven_facilities_type char(1),
    ven_facilities_day integer,
    ven_facilities_value numeric(15,5),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    satus_flag char(1),
    chrt_serial double precision,
    ven_post_on_main char(1),
    CONSTRAINT pk_vendor PRIMARY KEY (ven_serial)
);

-- vendor_b2b (3 columns)
CREATE TABLE vendor_b2b (
    ven_b2b_serial double precision NOT NULL,
    ven_serial double precision NOT NULL,
    ven_name varchar(60) NOT NULL,
    CONSTRAINT pk_vendor_b2b PRIMARY KEY (ven_b2b_serial)
);

-- vendor_open_bal (9 columns)
CREATE TABLE vendor_open_bal (
    ven_serial double precision NOT NULL,
    com_code char(3) NOT NULL,
    vob_date timestamp NOT NULL,
    chrt_serial double precision,
    vob_debit_amount numeric(15,5),
    vob_credit_amount numeric(15,5),
    vob_base_debit_amount numeric(15,5),
    vob_base_credit_amount numeric(15,5),
    vob_posted_flag char(1),
    CONSTRAINT pk_vendor_open_bal PRIMARY KEY (ven_serial, com_code)
);

-- vendor_quotation (17 columns)
CREATE TABLE vendor_quotation (
    com_code char(3) NOT NULL,
    veq_serial double precision NOT NULL,
    rfq_serial double precision,
    ven_serial double precision,
    veq_fiscal_year char(11) NOT NULL,
    veq_system_date date,
    veq_quotations_date date,
    veq_quotation_type char(1),
    veq_number_of_items integer,
    veq_validate_period numeric(7,2),
    veq_remarks varchar(100),
    veq_code char(6) NOT NULL,
    rfq_fiscal_year char(11),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_vendor_quotation PRIMARY KEY (com_code, veq_serial, veq_fiscal_year)
);

-- vendor_quotation_items (15 columns)
CREATE TABLE vendor_quotation_items (
    com_code char(3) NOT NULL,
    veq_serial double precision NOT NULL,
    vqi_serial integer NOT NULL,
    ven_serial double precision,
    itm_serial double precision,
    vqi_quantity numeric(15,5),
    vqi_economical_qty numeric(15,5),
    vqi_lead_time numeric(7,2),
    vqi_unit_price numeric(15,5),
    vqi_remarks varchar(100),
    veq_fiscal_year char(11) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_vendor_quotation_items PRIMARY KEY (com_code, veq_serial, vqi_serial, veq_fiscal_year)
);

-- work_station (7 columns)
CREATE TABLE work_station (
    cash_serial integer NOT NULL,
    ws_name1 varchar(50),
    ws_name2 varchar(50),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_work_station PRIMARY KEY (cash_serial)
);

-- work_station_company (9 columns)
CREATE TABLE work_station_company (
    com_code char(3) NOT NULL,
    cash_serial integer NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    cash_mc_type char(1),
    chrt_serial double precision,
    ws_status char(1),
    CONSTRAINT pk_work_station_company PRIMARY KEY (com_code, cash_serial)
);

-- working_calender (27 columns)
CREATE TABLE working_calender (
    com_code char(3) NOT NULL,
    wc_code char(3) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    wc_sat_type char(1),
    wc_sat_start time,
    wc_sat_end time,
    wc_sun_type char(1),
    wc_sun_start time,
    wc_sun_end time,
    wc_mon_type char(1),
    wc_mon_start time,
    wc_mon_end time,
    wc_tue_type char(1),
    wc_tue_start time,
    wc_tue_end time,
    wc_wed_type char(1),
    wc_wed_start time,
    wc_wed_end time,
    wc_thr_type char(1),
    wc_thr_start time,
    wc_thr_end time,
    wc_fri_type char(1),
    wc_fri_start time,
    wc_fri_end time,
    CONSTRAINT pk_working_calender PRIMARY KEY (com_code, wc_code)
);

-- year_company_vendor (16 columns)
CREATE TABLE year_company_vendor (
    ven_serial double precision NOT NULL,
    com_code char(3) NOT NULL,
    fiscal_year char(11) NOT NULL,
    balance_0 numeric(12,3),
    balance_1 numeric(12,3),
    balance_2 numeric(12,3),
    balance_3 numeric(12,3),
    balance_4 numeric(12,3),
    balance_5 numeric(12,3),
    balance_6 numeric(12,3),
    balance_7 numeric(12,3),
    balance_8 numeric(12,3),
    balance_9 numeric(12,3),
    balance_10 numeric(12,3),
    balance_11 numeric(12,3),
    balance_12 numeric(12,3),
    CONSTRAINT pk_year_company_vendor PRIMARY KEY (ven_serial, com_code, fiscal_year)
);

-- year_customer_company (16 columns)
CREATE TABLE year_customer_company (
    cus_serial double precision NOT NULL,
    com_code char(3) NOT NULL,
    ycc_fiscal_year char(11) NOT NULL,
    balance_0 numeric(12,3),
    balance_1 numeric(12,3),
    balance_2 numeric(12,3),
    balance_3 numeric(12,3),
    balance_4 numeric(12,3),
    balance_5 numeric(12,3),
    balance_6 numeric(12,3),
    balance_7 numeric(12,3),
    balance_8 numeric(12,3),
    balance_9 numeric(12,3),
    balance_10 numeric(12,3),
    balance_11 numeric(12,3),
    balance_12 numeric(12,3),
    CONSTRAINT pk_year_customer_company PRIMARY KEY (cus_serial, com_code, ycc_fiscal_year)
);

-- year_item_store_company (17 columns)
CREATE TABLE year_item_store_company (
    sto_code char(3) NOT NULL,
    com_code char(3) NOT NULL,
    itm_serial double precision NOT NULL,
    yisc_fiscal_year char(11) NOT NULL,
    balance_0 numeric(12,3),
    balance_1 numeric(12,3),
    balance_2 numeric(12,3),
    balance_3 numeric(12,3),
    balance_4 numeric(12,3),
    balance_5 numeric(12,3),
    balance_6 numeric(12,3),
    balance_7 numeric(12,3),
    balance_8 numeric(12,3),
    balance_9 numeric(12,3),
    balance_10 numeric(12,3),
    balance_11 numeric(12,3),
    balance_12 numeric(12,3),
    CONSTRAINT pk_year_item_store_company PRIMARY KEY (sto_code, com_code, itm_serial, yisc_fiscal_year)
);

-- yearly_increase_detail (10 columns)
CREATE TABLE yearly_increase_detail (
    com_code char(3) NOT NULL,
    em_code char(6) NOT NULL,
    yih_year integer NOT NULL,
    adg_code char(3) NOT NULL,
    ad_code char(3) NOT NULL,
    yid_value numeric(15,5) NOT NULL,
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    CONSTRAINT pk_yearly_increase_detail PRIMARY KEY (com_code, em_code, yih_year, adg_code, ad_code)
);

-- yearly_increase_header (11 columns)
CREATE TABLE yearly_increase_header (
    com_code char(3) NOT NULL,
    em_code char(6) NOT NULL,
    yih_year integer NOT NULL,
    yih_bonus numeric(15,5),
    sec_update_uid varchar(8),
    sec_update_date timestamp,
    sec_insert_uid varchar(8),
    sec_insert_date timestamp,
    yih_increase numeric(15,5),
    yih_confirm_bonus char(1),
    yih_confirm_increase char(1),
    CONSTRAINT pk_yearly_increase_header PRIMARY KEY (com_code, em_code, yih_year)
);

-- Foreign keys are added after every table exists (dependency-safe order).
ALTER TABLE choice_specs ADD CONSTRAINT "DW_SPECS" FOREIGN KEY (ds_dwo_name) REFERENCES dw_specs (ds_dwo_name);
ALTER TABLE choice_specs ADD CONSTRAINT "CHOICE_TYPES" FOREIGN KEY (cht_type_name) REFERENCES choice_types (cht_type_name);
ALTER TABLE dw_column_specs ADD CONSTRAINT "DW_SPECS" FOREIGN KEY (ds_dwo_name) REFERENCES dw_specs (ds_dwo_name);
ALTER TABLE dw_column_specs ADD CONSTRAINT "CHOICE_SPECS" FOREIGN KEY (cho_ds_dwo_name, chs_choice_code) REFERENCES choice_specs (ds_dwo_name, chs_choice_code);
ALTER TABLE choice_dwo ADD CONSTRAINT "CHOICE_SPECS" FOREIGN KEY (ds_dwo_name, chs_choice_code) REFERENCES choice_specs (ds_dwo_name, chs_choice_code);
ALTER TABLE choice_modified_columns ADD CONSTRAINT "CHOICE_SPECS" FOREIGN KEY (ds_dwo_name, chs_choice_code) REFERENCES choice_specs (ds_dwo_name, chs_choice_code);
ALTER TABLE choice_modified_columns ADD CONSTRAINT "CHOICE_DWO" FOREIGN KEY (cho_ds_dwo_name, cho_chs_choice_code, cdw_dwo_name) REFERENCES choice_dwo (ds_dwo_name, chs_choice_code, cdw_dwo_name);
ALTER TABLE column_dependencies ADD CONSTRAINT "DW_COLUMN_SPECS" FOREIGN KEY (ds_dwo_name, dcs_column_name) REFERENCES dw_column_specs (ds_dwo_name, dcs_column_name);
ALTER TABLE column_dependencies ADD CONSTRAINT "DW_COLUMN_SPECS001" FOREIGN KEY (dw__ds_dwo_name, dw__dcs_column_name) REFERENCES dw_column_specs (ds_dwo_name, dcs_column_name);
ALTER TABLE country ADD CONSTRAINT fk_relation_301 FOREIGN KEY (cou_parent_code_l1, cou_parent_code_l2, cou_parent_code_l3, cou_parent_code_l4, cou_parent_code_l5, cou_parent_code_l6) REFERENCES country (cou_code_l1, cou_code_l2, cou_code_l3, cou_code_l4, cou_code_l5, cou_code_l6);
ALTER TABLE item_groups ADD CONSTRAINT fk_relation_300 FOREIGN KEY (itg_code_l1, itg_code_l2, itg_code_l3, itg_code_l4, itg_code_l5, itg_code_l6) REFERENCES item_groups (itg_code_l1, itg_code_l2, itg_code_l3, itg_code_l4, itg_code_l5, itg_code_l6);
ALTER TABLE cost_centers ADD CONSTRAINT "FK_RELATION_299" FOREIGN KEY (coc_parent_code_l1, coc_parent_code_l2, coc_parent_code_l3, coc_parent_code_l4, coc_parent_code_l5, coc_parent_code_l6) REFERENCES cost_centers (coc_code_l1, coc_code_l2, coc_code_l3, coc_code_l4, coc_code_l5, coc_code_l6);
ALTER TABLE organization_chart ADD CONSTRAINT "FK_RELATION_4080" FOREIGN KEY (org_parent_code_l1, org_parent_code_l2, org_parent_code_l3, org_parent_code_l4, org_parent_code_l5, org_parent_code_l6) REFERENCES organization_chart (org_code_l1, org_code_l2, org_code_l3, org_code_l4, org_code_l5, org_code_l6);
ALTER TABLE stores ADD CONSTRAINT "FK_RELATION_68" FOREIGN KEY (stt_code) REFERENCES store_types (stt_code);
ALTER TABLE stores ADD CONSTRAINT "FK_RELATION_525" FOREIGN KEY (cou_code_l1, cou_code_l2, cou_code_l3, cou_code_l4, cou_code_l5, cou_code_l6) REFERENCES country (cou_code_l1, cou_code_l2, cou_code_l3, cou_code_l4, cou_code_l5, cou_code_l6);
ALTER TABLE stores ADD CONSTRAINT "FK_STORE_CHART" FOREIGN KEY (chrt_serial) REFERENCES chart_of_accounts (chrt_serial);
ALTER TABLE stores ADD CONSTRAINT fk_store_branch FOREIGN KEY (br_serial) REFERENCES branches (br_serial);
ALTER TABLE vendor ADD CONSTRAINT "FK_RELATION_2227" FOREIGN KEY (cur_code) REFERENCES currency (cur_code);
ALTER TABLE vendor ADD CONSTRAINT "FK_RELATION_2226" FOREIGN KEY (cou_code_l1, cou_code_l2, cou_code_l3, cou_code_l4, cou_code_l5, cou_code_l6) REFERENCES country (cou_code_l1, cou_code_l2, cou_code_l3, cou_code_l4, cou_code_l5, cou_code_l6);
ALTER TABLE vendor ADD CONSTRAINT "FK_RELATION_8765" FOREIGN KEY (holding_ven_serial) REFERENCES vendor (ven_serial);
ALTER TABLE vendor ADD CONSTRAINT "FK_RELATION_116320" FOREIGN KEY (chrt_serial) REFERENCES chart_of_accounts (chrt_serial);
ALTER TABLE company ADD CONSTRAINT "FK_RELATION_452" FOREIGN KEY (cur_code) REFERENCES currency (cur_code);
ALTER TABLE company ADD CONSTRAINT "FK_RELATION_321" FOREIGN KEY (cty_code) REFERENCES company_type (cty_code);
ALTER TABLE company ADD CONSTRAINT "FK_RELATION_320" FOREIGN KEY (cna_code) REFERENCES company_nature (cna_code);
ALTER TABLE company ADD CONSTRAINT "FK_HOLDING_401" FOREIGN KEY (com_holding_code) REFERENCES company (com_code);
ALTER TABLE company_stores ADD CONSTRAINT "FK_RELATION_482" FOREIGN KEY (sto_code) REFERENCES stores (sto_code);
ALTER TABLE company_stores ADD CONSTRAINT "FK_RELATION_481" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE company_stores ADD CONSTRAINT "FK_COMPANY_STORES_COST_CENTER" FOREIGN KEY (com_code, ccc_cost_serial) REFERENCES company_cost_centers (com_code, ccc_cost_serial);
ALTER TABLE company_stores ADD CONSTRAINT "FK_SAFE_STORE_CHART_ACCOUNT" FOREIGN KEY (com_code, safe_chrt_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE company_stores ADD CONSTRAINT fk_company_chart_store FOREIGN KEY (com_code, chrt_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE company_stores ADD CONSTRAINT fk_comp_store_items FOREIGN KEY (m_change_item) REFERENCES item_master (itm_serial);
ALTER TABLE company_vendors ADD CONSTRAINT fk_relation_100058 FOREIGN KEY (com_code, chrt_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE company_vendors ADD CONSTRAINT "FK_RELATION_2583" FOREIGN KEY (ven_serial) REFERENCES vendor (ven_serial);
ALTER TABLE company_vendors ADD CONSTRAINT "FK_RELATION_2584" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE company_vendors ADD CONSTRAINT "FK_RELATION_86353" FOREIGN KEY (com_code, cus_serial) REFERENCES customer_comapny (com_code, cus_serial);
ALTER TABLE customer_comapny ADD CONSTRAINT "FK_RELATION_19856" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE customer_comapny ADD CONSTRAINT "FK_RELATION_86354" FOREIGN KEY (com_code, ven_serial) REFERENCES company_vendors (com_code, ven_serial);
ALTER TABLE customer_comapny ADD CONSTRAINT "FK_RELATION_19819" FOREIGN KEY (cus_serial) REFERENCES customer (cus_serial);
ALTER TABLE customer_comapny ADD CONSTRAINT "FK_CUSTOMER_SALES_MAN" FOREIGN KEY (sal_sal_serial, com_code) REFERENCES salesman (sal_serial, com_code);
ALTER TABLE customer_comapny ADD CONSTRAINT "FK_CUSTOMER_DIST_MAN" FOREIGN KEY (dist_sal_serial, com_code) REFERENCES salesman (sal_serial, com_code);
ALTER TABLE customer_comapny ADD CONSTRAINT fk_relation_100057 FOREIGN KEY (com_code, chrt_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE company_salesman ADD CONSTRAINT "FK_RELATION_19872" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE item_store_company ADD CONSTRAINT "FK_RELATION_1736" FOREIGN KEY (com_code, sto_code) REFERENCES company_stores (com_code, sto_code);
ALTER TABLE item_store_company ADD CONSTRAINT fk_relation_695 FOREIGN KEY (itm_serial, com_code) REFERENCES item_company (itm_serial, com_code);
ALTER TABLE item_store_company ADD CONSTRAINT "FK_ITEM_STORE_TYPE" FOREIGN KEY (itt_code) REFERENCES item_type (itt_code);
ALTER TABLE item_store_company ADD CONSTRAINT "FK_RELATION_84986" FOREIGN KEY (com_code, chrt_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE item_company_vendor ADD CONSTRAINT "FK_RELATION_2586" FOREIGN KEY (com_code, ven_serial) REFERENCES company_vendors (com_code, ven_serial);
ALTER TABLE item_company_vendor ADD CONSTRAINT fk_relation_2587 FOREIGN KEY (itm_serial, com_code) REFERENCES item_company (itm_serial, com_code);
ALTER TABLE item_company_vendor ADD CONSTRAINT "FK_RELATION_116323" FOREIGN KEY (itu_code) REFERENCES item_unit (itu_code);
ALTER TABLE item_master ADD CONSTRAINT "FK_RELATION_621" FOREIGN KEY (itg_code_l1, itg_code_l2, itg_code_l3, itg_code_l4, itg_code_l5, itg_code_l6) REFERENCES item_groups (itg_code_l1, itg_code_l2, itg_code_l3, itg_code_l4, itg_code_l5, itg_code_l6);
ALTER TABLE item_master ADD CONSTRAINT "FK_PURCHASE_3207" FOREIGN KEY (itu_purchase_code) REFERENCES item_unit (itu_code);
ALTER TABLE item_master ADD CONSTRAINT "FK_STORED_3208" FOREIGN KEY (itu_stored_code) REFERENCES item_unit (itu_code);
ALTER TABLE item_master ADD CONSTRAINT "FK_SMALL_ISSUE_3209" FOREIGN KEY (itu_small_issue_code) REFERENCES item_unit (itu_code);
ALTER TABLE item_master ADD CONSTRAINT "FK_MEDIUM_3210" FOREIGN KEY (itu_medium_issue_code) REFERENCES item_unit (itu_code);
ALTER TABLE item_master ADD CONSTRAINT "FK_LARGE_ISSUE_3211" FOREIGN KEY (itu_large_issue_code) REFERENCES item_unit (itu_code);
ALTER TABLE item_master ADD CONSTRAINT "FK_NATURE_623" FOREIGN KEY (itn_code) REFERENCES item_nature (itn_code);
ALTER TABLE item_master ADD CONSTRAINT "FK_MODEL_624" FOREIGN KEY (imo_code) REFERENCES item_model (imo_code);
ALTER TABLE item_master ADD CONSTRAINT "FK_COLOR_625" FOREIGN KEY (itc_code) REFERENCES item_color (itc_code);
ALTER TABLE item_master ADD CONSTRAINT "FK_SIZE_626" FOREIGN KEY (its_code) REFERENCES item_size (its_code);
ALTER TABLE item_master ADD CONSTRAINT fk_type_622 FOREIGN KEY (itt_code) REFERENCES item_type (itt_code);
ALTER TABLE item_master ADD CONSTRAINT "FK_RELATION_114797" FOREIGN KEY (chrt_serial) REFERENCES chart_of_accounts (chrt_serial);
ALTER TABLE item_master ADD CONSTRAINT "FK_ITEM_SEASON_MASTER" FOREIGN KEY (is_code) REFERENCES item_season (is_code);
ALTER TABLE item_master ADD CONSTRAINT "FK_ITEM_GENDER_MASTER" FOREIGN KEY (ig_code) REFERENCES item_gender (ig_code);
ALTER TABLE item_master ADD CONSTRAINT "FK_ITEM_CATEGORY_MASTER" FOREIGN KEY (ic_code) REFERENCES item_category (ic_code);
ALTER TABLE customer ADD CONSTRAINT "FK_RELATION_9861" FOREIGN KEY (cur_code_2) REFERENCES currency (cur_code);
ALTER TABLE customer ADD CONSTRAINT "FK_RELATION_9862" FOREIGN KEY (cur_code_3) REFERENCES currency (cur_code);
ALTER TABLE customer ADD CONSTRAINT "FK_RELATION_9860" FOREIGN KEY (cur_code_1) REFERENCES currency (cur_code);
ALTER TABLE customer ADD CONSTRAINT "FK_RELATION_8763" FOREIGN KEY (cou_code_l1, cou_code_l2, cou_code_l3, cou_code_l4, cou_code_l5, cou_code_l6) REFERENCES country (cou_code_l1, cou_code_l2, cou_code_l3, cou_code_l4, cou_code_l5, cou_code_l6);
ALTER TABLE customer ADD CONSTRAINT "FK_RELATION_8753" FOREIGN KEY (industry_code) REFERENCES industry (industry_code);
ALTER TABLE customer ADD CONSTRAINT "FK_RELATION_8754" FOREIGN KEY (sector_code) REFERENCES sectors (sector_code);
ALTER TABLE customer ADD CONSTRAINT "FK_RELATION_8764" FOREIGN KEY (cus_holding_serial) REFERENCES customer (cus_serial);
ALTER TABLE customer ADD CONSTRAINT "FK_RELATION_116319" FOREIGN KEY (chrt_serial) REFERENCES chart_of_accounts (chrt_serial);
ALTER TABLE currency_exchange ADD CONSTRAINT "FK_CURRENCY1_100" FOREIGN KEY (cur_exchange_code) REFERENCES currency (cur_code);
ALTER TABLE currency_exchange ADD CONSTRAINT "FK_CURRENCY2_1737" FOREIGN KEY (cur_base_code) REFERENCES currency (cur_code);
ALTER TABLE company_cost_centers_org ADD CONSTRAINT "FK_RELATION_491" FOREIGN KEY (coc_code_l1, coc_code_l2, coc_code_l3, coc_code_l4, coc_code_l5, coc_code_l6) REFERENCES organization_chart (org_code_l1, org_code_l2, org_code_l3, org_code_l4, org_code_l5, org_code_l6);
ALTER TABLE item_units_conversion ADD CONSTRAINT "FK_UNIT2_523" FOREIGN KEY (itu_conversion_code) REFERENCES item_unit (itu_code);
ALTER TABLE item_units_conversion ADD CONSTRAINT "FK_UNIT1_524" FOREIGN KEY (itu_base_code) REFERENCES item_unit (itu_code);
ALTER TABLE item_company_price ADD CONSTRAINT fk_relation_944 FOREIGN KEY (itm_serial, com_code) REFERENCES item_company (itm_serial, com_code);
ALTER TABLE item_company_price ADD CONSTRAINT "FK_RELATION_945" FOREIGN KEY (prt_code) REFERENCES price_type (prt_code);
ALTER TABLE alternate_item ADD CONSTRAINT "FK_ITEM2_9652" FOREIGN KEY (itm_alternate_serial) REFERENCES item_master (itm_serial);
ALTER TABLE alternate_item ADD CONSTRAINT "FK_ITEM1_9662" FOREIGN KEY (itm_base_serial) REFERENCES item_master (itm_serial);
ALTER TABLE drug_interaction_item ADD CONSTRAINT "FK_ITEM2_9653" FOREIGN KEY (itm_interaction_serial) REFERENCES item_master (itm_serial);
ALTER TABLE drug_interaction_item ADD CONSTRAINT "FK_ITEM1_9663" FOREIGN KEY (itm_base_serial) REFERENCES item_master (itm_serial);
ALTER TABLE cur_detail_table ADD CONSTRAINT "FK_RELATION_9213" FOREIGN KEY (cur_code) REFERENCES currency (cur_code);
ALTER TABLE system_messages ADD CONSTRAINT "FK_RELATION_18252" FOREIGN KEY (lng_id) REFERENCES language (lng_id);
ALTER TABLE salesman ADD CONSTRAINT fk_relation_126108 FOREIGN KEY (com_code, chrt_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE salesman ADD CONSTRAINT "FK_RELATION_24498" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE salesman ADD CONSTRAINT "FK_RELATION_9296" FOREIGN KEY (cou_code_l1, cou_code_l2, cou_code_l3, cou_code_l4, cou_code_l5, cou_code_l6) REFERENCES country (cou_code_l1, cou_code_l2, cou_code_l3, cou_code_l4, cou_code_l5, cou_code_l6);
ALTER TABLE table_columns_specs ADD CONSTRAINT "FK_RELATION_25373" FOREIGN KEY (ts_table_name) REFERENCES table_specs (ts_table_name);
ALTER TABLE unique_columns ADD CONSTRAINT "FK_RELATION_25365" FOREIGN KEY (ts_table_name) REFERENCES table_specs (ts_table_name);
ALTER TABLE unique_columns ADD CONSTRAINT "FK_RELATION_25374" FOREIGN KEY (tab_ts_table_name, tcs_column_name) REFERENCES table_columns_specs (ts_table_name, tcs_column_name);
ALTER TABLE orders_header_tabel ADD CONSTRAINT "FK_RELATION_19857" FOREIGN KEY (com_code, cus_serial) REFERENCES customer_comapny (com_code, cus_serial);
ALTER TABLE orders_header_tabel ADD CONSTRAINT "FK_RELATION_20739" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE orders_header_tabel ADD CONSTRAINT "FK_RELATION_24500" FOREIGN KEY (sal_serial, sal_com_code) REFERENCES salesman (sal_serial, com_code);
ALTER TABLE order_lines_table ADD CONSTRAINT "FK_RELATION_21343" FOREIGN KEY (ord_serial, com_code) REFERENCES orders_header_tabel (ord_serial, com_code);
ALTER TABLE order_lines_table ADD CONSTRAINT fk_relation_9333 FOREIGN KEY (itm_serial, com_code) REFERENCES item_company (itm_serial, com_code);
ALTER TABLE item_store_company_expiry ADD CONSTRAINT "FK_RELATION_19817" FOREIGN KEY (com_code, sto_code, itm_serial) REFERENCES item_store_company (com_code, sto_code, itm_serial);
ALTER TABLE request_for_quotation ADD CONSTRAINT "FK_RELATION_2900" FOREIGN KEY (com_code, ven_serial) REFERENCES company_vendors (com_code, ven_serial);
ALTER TABLE request_for_quotation ADD CONSTRAINT "FK_RELATION_5848" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE vendor_quotation ADD CONSTRAINT "FK_RELATION_5826" FOREIGN KEY (com_code, rfq_serial, rfq_fiscal_year) REFERENCES request_for_quotation (com_code, rfq_serial, rfq_fiscal_year);
ALTER TABLE vendor_quotation ADD CONSTRAINT "FK_RELATION_5831" FOREIGN KEY (com_code, ven_serial) REFERENCES company_vendors (com_code, ven_serial);
ALTER TABLE vendor_quotation ADD CONSTRAINT "FK_RELATION_6768" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE requisition_header ADD CONSTRAINT "FK_RELATION_7043" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE requisition_header ADD CONSTRAINT "FK_RELATION_7044" FOREIGN KEY (org_code_l1, org_code_l2, org_code_l3, org_code_l4, org_code_l5, org_code_l6) REFERENCES organization_chart (org_code_l1, org_code_l2, org_code_l3, org_code_l4, org_code_l5, org_code_l6);
ALTER TABLE purchase_order_header ADD CONSTRAINT "FK_RELATION_7448" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE purchase_order_header ADD CONSTRAINT "FK_RELATION_7449" FOREIGN KEY (com_code, ven_serial) REFERENCES company_vendors (com_code, ven_serial);
ALTER TABLE purchase_order_header ADD CONSTRAINT "FK_COMPANY_STORE_PO_HEADER" FOREIGN KEY (com_code, sto_code) REFERENCES company_stores (com_code, sto_code);
ALTER TABLE demand_report_header ADD CONSTRAINT "FK_RELATION_8255" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE item_rfq ADD CONSTRAINT "FK_RELATION_4897" FOREIGN KEY (com_code, ven_serial, itm_serial) REFERENCES item_company_vendor (com_code, ven_serial, itm_serial);
ALTER TABLE item_rfq ADD CONSTRAINT "FK_RELATION_4898" FOREIGN KEY (rfq_serial, com_code, rfq_fiscal_year) REFERENCES request_for_quotation (rfq_serial, com_code, rfq_fiscal_year);
ALTER TABLE vendor_quotation_items ADD CONSTRAINT "FK_RELATION_5834" FOREIGN KEY (com_code, veq_serial, veq_fiscal_year) REFERENCES vendor_quotation (com_code, veq_serial, veq_fiscal_year);
ALTER TABLE vendor_quotation_items ADD CONSTRAINT "FK_RELATION_5835" FOREIGN KEY (com_code, ven_serial, itm_serial) REFERENCES item_company_vendor (com_code, ven_serial, itm_serial);
ALTER TABLE requisition_items ADD CONSTRAINT "FK_RELATION_7071" FOREIGN KEY (com_code, req_serial, req_fisical_year) REFERENCES requisition_header (com_code, req_serial, req_fisical_year);
ALTER TABLE requisition_items ADD CONSTRAINT fk_relation_7072 FOREIGN KEY (com_code, itm_serial) REFERENCES item_company (com_code, itm_serial);
ALTER TABLE purchase_order_items ADD CONSTRAINT "FK_RELATION_7453" FOREIGN KEY (com_code, po_serial, po_fiscal_year) REFERENCES purchase_order_header (com_code, po_serial, po_fiscal_year);
ALTER TABLE purchase_order_items ADD CONSTRAINT "FK_RELATION_7456" FOREIGN KEY (ven_serial, itm_serial, com_code) REFERENCES item_company_vendor (ven_serial, itm_serial, com_code);
ALTER TABLE purchase_order_items ADD CONSTRAINT "FK_ITEM_PURCHASE_ORDER_ITEM" FOREIGN KEY (isp_code) REFERENCES item_unit (itu_code);
ALTER TABLE demand_report_vendors ADD CONSTRAINT "FK_RELATION_8284" FOREIGN KEY (com_code, po_serial, po_fiscal_year) REFERENCES purchase_order_header (com_code, po_serial, po_fiscal_year);
ALTER TABLE demand_report_vendors ADD CONSTRAINT "FK_RELATION_8278" FOREIGN KEY (com_code, dem_demand_serial, dem_fiscal_year) REFERENCES demand_report_header (com_code, dem_demand_serial, dem_fiscal_year);
ALTER TABLE demand_report_vendors ADD CONSTRAINT "FK_RELATION_8280" FOREIGN KEY (com_code, ven_serial) REFERENCES company_vendors (com_code, ven_serial);
ALTER TABLE demand_report_req ADD CONSTRAINT "FK_RELATION_8282" FOREIGN KEY (com_code, dem_demand_serial, dem_fiscal_year) REFERENCES demand_report_header (com_code, dem_demand_serial, dem_fiscal_year);
ALTER TABLE demand_report_req ADD CONSTRAINT "FK_RELATION_8283" FOREIGN KEY (com_code, req_serial, req_fisical_year) REFERENCES requisition_header (com_code, req_serial, req_fisical_year);
ALTER TABLE demand_report_items ADD CONSTRAINT "FK_RELATION_8257" FOREIGN KEY (dem_demand_serial, com_code, dem_fiscal_year) REFERENCES demand_report_header (dem_demand_serial, com_code, dem_fiscal_year);
ALTER TABLE demand_report_items ADD CONSTRAINT fk_relation_8258 FOREIGN KEY (itm_serial, com_code) REFERENCES item_company (itm_serial, com_code);
ALTER TABLE module_language ADD CONSTRAINT "FK_RELATION_18256" FOREIGN KEY (mod_module_id) REFERENCES modules (mod_module_id);
ALTER TABLE module_language ADD CONSTRAINT "FK_RELATION_18258" FOREIGN KEY (lng_id) REFERENCES language (lng_id);
ALTER TABLE module_lang_tran_type_1 ADD CONSTRAINT "FK_RELATION_18266" FOREIGN KEY (lng_id, mod_module_id) REFERENCES module_language (lng_id, mod_module_id);
ALTER TABLE module_transactions ADD CONSTRAINT "FK_RELATION_25375" FOREIGN KEY (ts_table_name, tcs_column_name) REFERENCES table_columns_specs (ts_table_name, tcs_column_name);
ALTER TABLE module_transactions ADD CONSTRAINT "FK_RELATION_17511" FOREIGN KEY (mod_module_id) REFERENCES modules (mod_module_id);
ALTER TABLE module_lang_tran_type_2 ADD CONSTRAINT "FK_RELATION_18272" FOREIGN KEY (lng_id, mod_module_id, mltt1_type_1) REFERENCES module_lang_tran_type_1 (lng_id, mod_module_id, mltt1_type_1);
ALTER TABLE ratr_transaction_header ADD CONSTRAINT "FK_RELATION_104202" FOREIGN KEY (cur_code) REFERENCES currency (cur_code);
ALTER TABLE ratr_transaction_header ADD CONSTRAINT "FK_RELATION_11528" FOREIGN KEY (com_code, sto_code) REFERENCES company_stores (com_code, sto_code);
ALTER TABLE ratr_transaction_header ADD CONSTRAINT "FK_RELATION_11530" FOREIGN KEY (com_code, ven_serial) REFERENCES company_vendors (com_code, ven_serial);
ALTER TABLE ratr_transaction_header ADD CONSTRAINT "FK_RELATION_11527" FOREIGN KEY (com_code, sto_code, return_transaction_type_code_level1, return_transaction_type_code_level2, return_transaction_number, return_fisical_year) REFERENCES ratr_transaction_header (com_code, sto_code, transaction_type_code_level1, transaction_type_code_level2, transaction_number, ratr_fisical_year);
ALTER TABLE ratr_transaction_header_po ADD CONSTRAINT "FK_RELATION_11548" FOREIGN KEY (sto_code, transaction_type_code_level1, transaction_type_code_level2, transaction_number, ratr_fisical_year, com_code) REFERENCES ratr_transaction_header (sto_code, transaction_type_code_level1, transaction_type_code_level2, transaction_number, ratr_fisical_year, com_code);
ALTER TABLE ratr_transaction_header_po ADD CONSTRAINT "FK_RELATION_11549" FOREIGN KEY (po_serial, po_fiscal_year, com_code) REFERENCES purchase_order_header (po_serial, po_fiscal_year, com_code);
ALTER TABLE ratr_transaction_header_cost ADD CONSTRAINT "FK_RELATION_12897" FOREIGN KEY (com_code, sto_code, transaction_type_code_level1, transaction_type_code_level2, transaction_number, ratr_fisical_year) REFERENCES ratr_transaction_header (com_code, sto_code, transaction_type_code_level1, transaction_type_code_level2, transaction_number, ratr_fisical_year);
ALTER TABLE ratr_transaction_header_cost ADD CONSTRAINT "FK_RELATION_119044" FOREIGN KEY (com_code, chrt_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE shifts ADD CONSTRAINT "FK_RELATION_28073" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE last_shift ADD CONSTRAINT "FK_RELATION_28754" FOREIGN KEY (com_code, shft_code) REFERENCES shifts (com_code, shft_code);
ALTER TABLE last_shift ADD CONSTRAINT "FK_RELATION_28755" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE last_shift ADD CONSTRAINT "FK_WORK_STATION_LAST_SHIFT" FOREIGN KEY (com_code, cash_serial) REFERENCES work_station_company (com_code, cash_serial);
ALTER TABLE shifts_money ADD CONSTRAINT "FK_RELATION_27172" FOREIGN KEY (com_code, shft_code) REFERENCES shifts (com_code, shft_code);
ALTER TABLE shifts_money ADD CONSTRAINT "FK_WORK_STATION_SHIFTS_MONEY" FOREIGN KEY (com_code, cash_serial) REFERENCES work_station_company (com_code, cash_serial);
ALTER TABLE company_serials ADD CONSTRAINT "FK_RELATION_29662" FOREIGN KEY (mod_module_id) REFERENCES modules (mod_module_id);
ALTER TABLE company_serials ADD CONSTRAINT "FK_RELATION_29663" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE user_company ADD CONSTRAINT "FK_RELATION_33407" FOREIGN KEY (user_code) REFERENCES security_users (user_code);
ALTER TABLE user_company ADD CONSTRAINT "FK_RELATION_33408" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE user_company ADD CONSTRAINT fk_user_sal FOREIGN KEY (com_code, sal_serial) REFERENCES salesman (com_code, sal_serial);
ALTER TABLE security_groupings ADD CONSTRAINT "FK_SECURITY_GROUPINGS_GROUP" FOREIGN KEY (user_code) REFERENCES security_users (user_code);
ALTER TABLE security_groupings ADD CONSTRAINT "FK_SECURITY_GROUPINGS_USER" FOREIGN KEY (sec_user_code) REFERENCES security_users (user_code);
ALTER TABLE ratr_transaction_items ADD CONSTRAINT "FK_RELATION_11588" FOREIGN KEY (trx_measure_unit) REFERENCES item_unit (itu_code);
ALTER TABLE ratr_transaction_items ADD CONSTRAINT "FK_RELATION_11589" FOREIGN KEY (requested_unit) REFERENCES item_unit (itu_code);
ALTER TABLE ratr_transaction_items ADD CONSTRAINT "FK_ITEMS_STORE" FOREIGN KEY (com_code, other_sto_code) REFERENCES company_stores (com_code, sto_code);
ALTER TABLE ratr_transaction_items ADD CONSTRAINT "FK_ratr_transaction_store" FOREIGN KEY (sto_code, itm_serial, com_code) REFERENCES item_store_company (sto_code, itm_serial, com_code);
ALTER TABLE ratr_transaction_items ADD CONSTRAINT "FK_PURCHASE_OEDER_ITEM_RATR_IT" FOREIGN KEY (com_code, po_serial, poi_item_serial, po_fiscal_year) REFERENCES purchase_order_items (com_code, po_serial, poi_item_serial, po_fiscal_year);
ALTER TABLE ratr_transaction_items ADD CONSTRAINT "FK_RELATION_11553" FOREIGN KEY (com_code, sto_code, transaction_type_code_level1, transaction_type_code_level2, transaction_number, ratr_fisical_year) REFERENCES ratr_transaction_header (com_code, sto_code, transaction_type_code_level1, transaction_type_code_level2, transaction_number, ratr_fisical_year);
ALTER TABLE year_company_vendor ADD CONSTRAINT "FK_RELATION_35337" FOREIGN KEY (ven_serial, com_code) REFERENCES company_vendors (ven_serial, com_code);
ALTER TABLE year_item_store_company ADD CONSTRAINT "FK_RELATION_35356" FOREIGN KEY (sto_code, com_code, itm_serial) REFERENCES item_store_company (sto_code, com_code, itm_serial);
ALTER TABLE year_customer_company ADD CONSTRAINT "FK_RELATION_35373" FOREIGN KEY (cus_serial, com_code) REFERENCES customer_comapny (cus_serial, com_code);
ALTER TABLE current_settings ADD CONSTRAINT "FK_RELATION_36359" FOREIGN KEY (user_code) REFERENCES security_users (user_code);
ALTER TABLE item_company ADD CONSTRAINT "FK_RELATION_680" FOREIGN KEY (itm_serial) REFERENCES item_master (itm_serial);
ALTER TABLE item_company ADD CONSTRAINT "FK_RELATION_679" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE item_company ADD CONSTRAINT "FK_RELATION_84976" FOREIGN KEY (com_code, chrt_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE item_company ADD CONSTRAINT "FK_SMALL_918" FOREIGN KEY (itu_small_issue_code) REFERENCES item_unit (itu_code);
ALTER TABLE item_company ADD CONSTRAINT "FK_STORED_919" FOREIGN KEY (itu_stored_issue_code) REFERENCES item_unit (itu_code);
ALTER TABLE item_company ADD CONSTRAINT "FK_MEDIUM_920" FOREIGN KEY (itu_purchase_issue_code) REFERENCES item_unit (itu_code);
ALTER TABLE item_company ADD CONSTRAINT "FK_LARGE_921" FOREIGN KEY (itu_medium_issue_code) REFERENCES item_unit (itu_code);
ALTER TABLE item_company ADD CONSTRAINT "FK_PURCHASE_922" FOREIGN KEY (itu_large_issue_code) REFERENCES item_unit (itu_code);
ALTER TABLE item_company ADD CONSTRAINT "FK_ITEM_TYPE_COMPANY" FOREIGN KEY (itt_code) REFERENCES item_type (itt_code);
ALTER TABLE customer_item_group_discount ADD CONSTRAINT "FK_RELATION_46740" FOREIGN KEY (mlv_code_l1, mlv_code_l2, mlv_code_l3, mlv_code_l4, mlv_code_l5, mlv_code_l6) REFERENCES item_groups (itg_code_l1, itg_code_l2, itg_code_l3, itg_code_l4, itg_code_l5, itg_code_l6);
ALTER TABLE customer_item_group_discount ADD CONSTRAINT "FK_RELATION_46739" FOREIGN KEY (cus_serial, com_code) REFERENCES customer_comapny (cus_serial, com_code);
ALTER TABLE customer_item_group_discount ADD CONSTRAINT "FK_RELATION_46741" FOREIGN KEY (prt_code) REFERENCES price_type (prt_code);
ALTER TABLE account_chart_tree ADD CONSTRAINT fk_relation_57831 FOREIGN KEY (parent_tree_code_l1, parent_tree_code_l2, parent_tree_code_l3, parent_tree_code_l4, parent_tree_code_l5, parent_tree_code_l6) REFERENCES account_chart_tree (tree_code_l1, tree_code_l2, tree_code_l3, tree_code_l4, tree_code_l5, tree_code_l6);
ALTER TABLE company_cost_centers ADD CONSTRAINT "FK_RELATION_4079" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE company_cost_centers ADD CONSTRAINT "FK_RELATION_83601" FOREIGN KEY (mlv_code_l1, mlv_code_l2, mlv_code_l3, mlv_code_l4, mlv_code_l5, mlv_code_l6) REFERENCES cost_centers (coc_code_l1, coc_code_l2, coc_code_l3, coc_code_l4, coc_code_l5, coc_code_l6);
ALTER TABLE company_chart_of_account ADD CONSTRAINT "FK_RELATION_88452" FOREIGN KEY (cur_code) REFERENCES currency (cur_code);
ALTER TABLE company_chart_of_account ADD CONSTRAINT "FK_RELATION_83609" FOREIGN KEY (cost_code_l1, cost_code_l2, cost_code_l3, cost_code_l4, cost_code_l5, cost_code_l6) REFERENCES cost_centers (coc_code_l1, coc_code_l2, coc_code_l3, coc_code_l4, coc_code_l5, coc_code_l6);
ALTER TABLE company_chart_of_account ADD CONSTRAINT "FK_RELATION_15419" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE company_chart_of_account ADD CONSTRAINT "FK_COMP_COST_CENTER_CHART" FOREIGN KEY (com_code, ccc_cost_serial) REFERENCES company_cost_centers (com_code, ccc_cost_serial);
ALTER TABLE company_chart_of_account ADD CONSTRAINT "FK_RELATION_81516" FOREIGN KEY (com_code, tree_code_l1, tree_code_l2, tree_code_l3, tree_code_l4, tree_code_l5, tree_code_l6) REFERENCES company_account_chart_tree (com_code, tree_code_l1, tree_code_l2, tree_code_l3, tree_code_l4, tree_code_l5, tree_code_l6);
ALTER TABLE company_chart_of_account ADD CONSTRAINT "FK_RELATION_24494" FOREIGN KEY (chrt_serial) REFERENCES chart_of_accounts (chrt_serial);
ALTER TABLE company_chart_of_account ADD CONSTRAINT "FK_RELATION_93326" FOREIGN KEY (com_code, cash_serial) REFERENCES work_station_company (com_code, cash_serial);
ALTER TABLE company_account_chart_tree ADD CONSTRAINT "FK_RELATION_60365" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE company_account_chart_tree ADD CONSTRAINT "FK_CHART_TREE_COMP" FOREIGN KEY (tree_code_l1, tree_code_l2, tree_code_l3, tree_code_l4, tree_code_l5, tree_code_l6) REFERENCES account_chart_tree (tree_code_l1, tree_code_l2, tree_code_l3, tree_code_l4, tree_code_l5, tree_code_l6);
ALTER TABLE gl_journal_voucher_header ADD CONSTRAINT "FK_RELATION_75090" FOREIGN KEY (cur_code) REFERENCES currency (cur_code);
ALTER TABLE gl_journal_voucher_header ADD CONSTRAINT "FK_RELATION_63001" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE gl_journal_voucher_header ADD CONSTRAINT "FK_VOUCHER_HEADER_PREVIOUS" FOREIGN KEY (com_code, prev_jvh_doc_fiscal_year, prev_jvh_trans_type1, prev_jvh_trans_type2, prev_jvh_doc_serial) REFERENCES gl_journal_voucher_header (com_code, jvh_doc_fiscal_year, jvh_trans_type1, jvh_trans_type2, jvh_doc_serial);
ALTER TABLE gl_journal_voucher_header ADD CONSTRAINT "FK_RELATION_45282" FOREIGN KEY (com_code, next_jvh_doc_fiscal_year, next_jvh_trans_type1, next_jvh_trans_type2, next_jvh_doc_serial) REFERENCES gl_journal_voucher_header (com_code, jvh_doc_fiscal_year, jvh_trans_type1, jvh_trans_type2, jvh_doc_serial);
ALTER TABLE gl_papaer ADD CONSTRAINT "FK_RELATION_64348" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE gl_papaer ADD CONSTRAINT "FK_RELATION_64356" FOREIGN KEY (com_code, jvh_doc_fiscal_year, jvh_trans_type1, jvh_trans_type2, jvh_doc_serial) REFERENCES gl_journal_voucher_header (com_code, jvh_doc_fiscal_year, jvh_trans_type1, jvh_trans_type2, jvh_doc_serial);
ALTER TABLE gl_papaer ADD CONSTRAINT "FK_CURRENCY_PAPER" FOREIGN KEY (cur_code) REFERENCES currency (cur_code);
ALTER TABLE gl_integeration_accounts ADD CONSTRAINT "FK_RELATION_90549" FOREIGN KEY (com_code, mlv_code_l1, mlv_code_l2, mlv_code_l3, mlv_code_l4, mlv_code_l5, mlv_code_l6) REFERENCES company_account_chart_tree (com_code, tree_code_l1, tree_code_l2, tree_code_l3, tree_code_l4, tree_code_l5, tree_code_l6);
ALTER TABLE gl_integeration_accounts ADD CONSTRAINT "FK_RELATION_83606" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE gl_integeration_accounts ADD CONSTRAINT "FK_RELATION_83607" FOREIGN KEY (com_code, chrt_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE gl_cost_center_summery ADD CONSTRAINT "FK_RELATION_45460" FOREIGN KEY (cur_code) REFERENCES currency (cur_code);
ALTER TABLE gl_cost_center_summery ADD CONSTRAINT "FK_RELATION_68427" FOREIGN KEY (com_code, ccc_cost_serial) REFERENCES company_cost_centers (com_code, ccc_cost_serial);
ALTER TABLE chart_of_accounts ADD CONSTRAINT "FK_ACCOUNT_TREE" FOREIGN KEY (tree_code_l1, tree_code_l2, tree_code_l3, tree_code_l4, tree_code_l5, tree_code_l6) REFERENCES account_chart_tree (tree_code_l1, tree_code_l2, tree_code_l3, tree_code_l4, tree_code_l5, tree_code_l6);
ALTER TABLE chart_of_accounts ADD CONSTRAINT "FK_RELATION_89500" FOREIGN KEY (cur_code) REFERENCES currency (cur_code);
ALTER TABLE gl_notes_modifications ADD CONSTRAINT "FK_RELATION_73751" FOREIGN KEY (com_code, p_fiscal_year, paper_type, paper_in_out, paper_serial) REFERENCES gl_papaer (com_code, p_fiscal_year, paper_type, paper_in_out, paper_serial);
ALTER TABLE gl_jv_summery ADD CONSTRAINT "FK_RELATION_69783" FOREIGN KEY (chrt_serial, com_code) REFERENCES company_chart_of_account (chrt_serial, com_code);
ALTER TABLE gl_jv_summery ADD CONSTRAINT "FK_RELATION_69784" FOREIGN KEY (cur_code) REFERENCES currency (cur_code);
ALTER TABLE gl_cost_center_detail ADD CONSTRAINT "FK_RELATION_68445" FOREIGN KEY (mod_module_id, mtt_trans_type_1, mtt_trans_type_2) REFERENCES module_transactions (mod_module_id, mtt_trans_type_1, mtt_trans_type_2);
ALTER TABLE gl_cost_center_detail ADD CONSTRAINT "FK_RELATION_77780" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE gl_period ADD CONSTRAINT "FK_RELATION_77780" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE module_transactions_gl_account ADD CONSTRAINT "FK_RELATION_80478" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE module_transactions_gl_account ADD CONSTRAINT "FK_RELATION_87404" FOREIGN KEY (mod_module_id, mtt_trans_type_1, mtt_trans_type_2) REFERENCES module_transactions (mod_module_id, mtt_trans_type_1, mtt_trans_type_2);
ALTER TABLE module_transactions_gl_account ADD CONSTRAINT "FK_COMP_CHART_MODULE_TRANS_GL" FOREIGN KEY (com_code, chrt_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE module_transactions_gl_account ADD CONSTRAINT "FK_RELATION_90548" FOREIGN KEY (com_code, mlv_code_l1, mlv_code_l2, mlv_code_l3, mlv_code_l4, mlv_code_l5, mlv_code_l6) REFERENCES company_account_chart_tree (com_code, tree_code_l1, tree_code_l2, tree_code_l3, tree_code_l4, tree_code_l5, tree_code_l6);
ALTER TABLE module_transactions_gl_account ADD CONSTRAINT "FK_RELATION_83608" FOREIGN KEY (com_code, gia_serial) REFERENCES gl_integeration_accounts (com_code, gia_serial);
ALTER TABLE work_station_company ADD CONSTRAINT "FK_RELATION_91942" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE work_station_company ADD CONSTRAINT "FK_WORK_STATION_COMPANY" FOREIGN KEY (cash_serial) REFERENCES work_station (cash_serial);
ALTER TABLE work_station_company ADD CONSTRAINT "FK_COMPANY_CHART_WORK_STATION" FOREIGN KEY (com_code, chrt_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE company_modules ADD CONSTRAINT "FK_RELATION_94385" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE company_modules ADD CONSTRAINT "FK_RELATION_94386" FOREIGN KEY (mod_module_id) REFERENCES modules (mod_module_id);
ALTER TABLE company_bank_accounts ADD CONSTRAINT "FK_RELATION_59037" FOREIGN KEY (cur_code) REFERENCES currency (cur_code);
ALTER TABLE company_bank_accounts ADD CONSTRAINT "FK_RELATION_68446" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE company_bank_accounts ADD CONSTRAINT "FK_RELATION_59036" FOREIGN KEY (bnk_code) REFERENCES banks (bnk_code);
ALTER TABLE company_bank_accounts ADD CONSTRAINT "FK_RELATION_59038" FOREIGN KEY (bat_code) REFERENCES bank_account_types (bat_code);
ALTER TABLE company_bank_accounts ADD CONSTRAINT fk_relation_75066 FOREIGN KEY (com_code, chrt_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE bank_account_transaction ADD CONSTRAINT "FK_RELATION_82555" FOREIGN KEY (com_code, bat_code, bnk_code, cur_code, chb_bank_account_number) REFERENCES company_bank_accounts (com_code, bat_code, bnk_code, cur_code, chb_bank_account_number);
ALTER TABLE gl_bank_detail_summary ADD CONSTRAINT "FK_RELATION_68460" FOREIGN KEY (bat_code, bnk_code, com_code, cur_code, chb_bank_account_number) REFERENCES company_bank_accounts (bat_code, bnk_code, com_code, cur_code, chb_bank_account_number);
ALTER TABLE gl_journal_voucher_detail ADD CONSTRAINT "FK_RELATION_83602" FOREIGN KEY (com_code, ccc_cost_serial) REFERENCES company_cost_centers (com_code, ccc_cost_serial);
ALTER TABLE gl_journal_voucher_detail ADD CONSTRAINT "FK_RELATION_117869" FOREIGN KEY (com_code, right_ccc_cost_serial) REFERENCES company_cost_centers (com_code, ccc_cost_serial);
ALTER TABLE gl_journal_voucher_detail ADD CONSTRAINT "FK_DEBIT_CHART_ACCOUNT" FOREIGN KEY (com_code, debit_chrt_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE gl_journal_voucher_detail ADD CONSTRAINT "FK_CREDIT_CHART_ACCOUNT" FOREIGN KEY (com_code, credit_chrt_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE gl_journal_voucher_detail ADD CONSTRAINT "FK_RELATION_102706" FOREIGN KEY (com_code, old_chrt_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE gl_journal_voucher_detail ADD CONSTRAINT "FK_RELATION_45316" FOREIGN KEY (com_code, jvh_doc_fiscal_year, jvh_trans_type1, jvh_trans_type2, jvh_doc_serial) REFERENCES gl_journal_voucher_header (com_code, jvh_doc_fiscal_year, jvh_trans_type1, jvh_trans_type2, jvh_doc_serial);
ALTER TABLE gl_journal_voucher_detail ADD CONSTRAINT "FK_DEBIT_GL_PAPER_DETAIL" FOREIGN KEY (com_code, p_fiscal_year, paper_type, paper_in_out, paper_serial) REFERENCES gl_papaer (com_code, p_fiscal_year, paper_type, paper_in_out, paper_serial);
ALTER TABLE gl_journal_voucher_detail ADD CONSTRAINT "FK_GL_JOURNAL_VOUCHER_SELF" FOREIGN KEY (com_code, org_jvh_doc_fiscal_year, org_jvh_trans_type1, org_jvh_trans_type2, org_jvh_doc_serial, org_jvd_serial) REFERENCES gl_journal_voucher_detail (com_code, jvh_doc_fiscal_year, jvh_trans_type1, jvh_trans_type2, jvh_doc_serial, jvd_serial);
ALTER TABLE gl_voucher_detail_dist ADD CONSTRAINT "FK_GL_DETAIL_DIST" FOREIGN KEY (com_code, jvh_doc_fiscal_year, jvh_trans_type1, jvh_trans_type2, jvh_doc_serial, jvd_serial) REFERENCES gl_journal_voucher_detail (com_code, jvh_doc_fiscal_year, jvh_trans_type1, jvh_trans_type2, jvh_doc_serial, jvd_serial);
ALTER TABLE cur_facility_table ADD CONSTRAINT "FK_RELATION_40616" FOREIGN KEY (prt_code) REFERENCES price_type (prt_code);
ALTER TABLE cur_facility_table ADD CONSTRAINT "FK_RELATION_29688" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE cur_facility_table ADD CONSTRAINT fk_cus_com FOREIGN KEY (com_code, cus_serial) REFERENCES customer_comapny (com_code, cus_serial);
ALTER TABLE cur_facility_table ADD CONSTRAINT "FK_RELATION_9899" FOREIGN KEY (cus_serial) REFERENCES customer (cus_serial);
ALTER TABLE promotion_header ADD CONSTRAINT "FK_RELATION_121765" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE promotion_header ADD CONSTRAINT "FK_RELATION_41765" FOREIGN KEY (prt_code) REFERENCES price_type (prt_code);
ALTER TABLE promotion_header ADD CONSTRAINT "FK_RELATION_121766" FOREIGN KEY (com_code, sto_code) REFERENCES company_stores (com_code, sto_code);
ALTER TABLE replacement_item ADD CONSTRAINT "FK_RELATION_97280" FOREIGN KEY (com_code, base_itm_serial) REFERENCES item_company (com_code, itm_serial);
ALTER TABLE replacement_item ADD CONSTRAINT "FK_RELATION_97281" FOREIGN KEY (com_code, replacment_itm_serial) REFERENCES item_company (com_code, itm_serial);
ALTER TABLE sales_tax_transaction ADD CONSTRAINT "FK_RELATION_97238" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE food_drug_interaction ADD CONSTRAINT "FK_RELATION_97248" FOREIGN KEY (itm_serial) REFERENCES item_master (itm_serial);
ALTER TABLE food_drug_interaction ADD CONSTRAINT "FK_RELATION_97256" FOREIGN KEY (food_code) REFERENCES food (food_code);
ALTER TABLE item_customer ADD CONSTRAINT "FK_RELATION_98721" FOREIGN KEY (com_code, itm_serial) REFERENCES item_company (com_code, itm_serial);
ALTER TABLE item_customer ADD CONSTRAINT "FK_RELATION_98720" FOREIGN KEY (com_code, cus_serial) REFERENCES customer_comapny (com_code, cus_serial);
ALTER TABLE item_company_vendor_price ADD CONSTRAINT "FK_RELATION_116324" FOREIGN KEY (itu_code) REFERENCES item_unit (itu_code);
ALTER TABLE item_company_vendor_price ADD CONSTRAINT "FK_RELATION_101175" FOREIGN KEY (com_code, ven_serial, itm_serial) REFERENCES item_company_vendor (com_code, ven_serial, itm_serial);
ALTER TABLE item_company_customer_price ADD CONSTRAINT "FK_RELATION_101203" FOREIGN KEY (com_code, cus_serial, itm_serial) REFERENCES item_customer (com_code, cus_serial, itm_serial);
ALTER TABLE item_company_customer_price ADD CONSTRAINT "FK_RELATION_126113" FOREIGN KEY (isp_code) REFERENCES item_unit (itu_code);
ALTER TABLE group_customer_price ADD CONSTRAINT "FK_RELATION_111761" FOREIGN KEY (cus_serial, com_code) REFERENCES customer_comapny (cus_serial, com_code);
ALTER TABLE group_customer_price ADD CONSTRAINT "FK_RELATION_111762" FOREIGN KEY (mlv_code_l1, mlv_code_l2, mlv_code_l3, mlv_code_l4, mlv_code_l5, mlv_code_l6) REFERENCES item_groups (itg_code_l1, itg_code_l2, itg_code_l3, itg_code_l4, itg_code_l5, itg_code_l6);
ALTER TABLE promotion_items_detail ADD CONSTRAINT "FK_RELATION_116330" FOREIGN KEY (com_code, itm_serial) REFERENCES item_company (com_code, itm_serial);
ALTER TABLE promotion_groub_detail ADD CONSTRAINT "FK_RELATION_116338" FOREIGN KEY (mlv_code_l1, mlv_code_l2, mlv_code_l3, mlv_code_l4, mlv_code_l5, mlv_code_l6) REFERENCES item_groups (itg_code_l1, itg_code_l2, itg_code_l3, itg_code_l4, itg_code_l5, itg_code_l6);
ALTER TABLE cur_facility_item_discount ADD CONSTRAINT "FK_RELATION_122946" FOREIGN KEY (cus_serial, doc_date, com_code) REFERENCES cur_facility_table (cus_serial, doc_date, com_code);
ALTER TABLE cur_facility_item_discount ADD CONSTRAINT "FK_RELATION_122947" FOREIGN KEY (com_code, itm_serial) REFERENCES item_company (com_code, itm_serial);
ALTER TABLE cur_facility_item_discount ADD CONSTRAINT "FK_RELATION_122951" FOREIGN KEY (prt_code) REFERENCES price_type (prt_code);
ALTER TABLE cur_facility_group_discount ADD CONSTRAINT "FK_RELATION_122949" FOREIGN KEY (cus_serial, com_code, doc_date) REFERENCES cur_facility_table (cus_serial, com_code, doc_date);
ALTER TABLE cur_facility_group_discount ADD CONSTRAINT "FK_RELATION_122950" FOREIGN KEY (mlv_code_l1, mlv_code_l2, mlv_code_l3, mlv_code_l4, mlv_code_l5, mlv_code_l6) REFERENCES item_groups (itg_code_l1, itg_code_l2, itg_code_l3, itg_code_l4, itg_code_l5, itg_code_l6);
ALTER TABLE cur_facility_group_discount ADD CONSTRAINT "FK_RELATION_122952" FOREIGN KEY (prt_code) REFERENCES price_type (prt_code);
ALTER TABLE customer_open_bal ADD CONSTRAINT fk_relation_126122 FOREIGN KEY (com_code, chrt_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE customer_open_bal ADD CONSTRAINT "FK_RELATION_126121" FOREIGN KEY (cus_serial, com_code) REFERENCES customer_comapny (cus_serial, com_code);
ALTER TABLE vendor_open_bal ADD CONSTRAINT "FK_RELATION_126130" FOREIGN KEY (ven_serial, com_code) REFERENCES company_vendors (ven_serial, com_code);
ALTER TABLE vendor_open_bal ADD CONSTRAINT fk_relation_126131 FOREIGN KEY (com_code, chrt_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE chart_open_bal ADD CONSTRAINT "FK_RELATION_126133" FOREIGN KEY (chrt_serial, com_code) REFERENCES company_chart_of_account (chrt_serial, com_code);
ALTER TABLE education_sepc ADD CONSTRAINT "FK_RELATION_129313" FOREIGN KEY (edu_parent_code_l1, edu_parent_code_l2, edu_parent_code_l3, edu_parent_code_l4, edu_parent_code_l5, edu_parent_code_l6) REFERENCES education_sepc (edu_code_l1, edu_code_l2, edu_code_l3, edu_code_l4, edu_code_l5, edu_code_l6);
ALTER TABLE employee ADD CONSTRAINT "FK_CURRENCY_EMPLOYEE" FOREIGN KEY (cur_code) REFERENCES currency (cur_code);
ALTER TABLE employee ADD CONSTRAINT "FK_ORGANIZATION_EMPLOYEE" FOREIGN KEY (org_code_l1, org_code_l2, org_code_l3, org_code_l4, org_code_l5, org_code_l6) REFERENCES organization_chart (org_code_l1, org_code_l2, org_code_l3, org_code_l4, org_code_l5, org_code_l6);
ALTER TABLE employee ADD CONSTRAINT "FK_COMPANY_EMPLOYEE" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE employee ADD CONSTRAINT "FK_COMP_COST_CENTER_EMPLOYEE" FOREIGN KEY (com_code, ccc_cost_serial) REFERENCES company_cost_centers (com_code, ccc_cost_serial);
ALTER TABLE employee ADD CONSTRAINT "FK_EDUCATION_EMPLOYEE" FOREIGN KEY (edu_code_l1, edu_code_l2, edu_code_l3, edu_code_l4, edu_code_l5, edu_code_l6) REFERENCES education_sepc (edu_code_l1, edu_code_l2, edu_code_l3, edu_code_l4, edu_code_l5, edu_code_l6);
ALTER TABLE employee ADD CONSTRAINT "FK_JOB_EMPLOYEE" FOREIGN KEY (jt_code) REFERENCES job_title (jt_code);
ALTER TABLE employee ADD CONSTRAINT "FK_SOCIAL_EMPLOYEE" FOREIGN KEY (ss_code) REFERENCES social_status (ss_code);
ALTER TABLE employee ADD CONSTRAINT "FK_NATIONALITY_EMPLOYEE" FOREIGN KEY (n_code) REFERENCES nationality (n_code);
ALTER TABLE employee ADD CONSTRAINT "FK_INSURANCE_TAX_EMPLOYEE" FOREIGN KEY (com_code, it_code) REFERENCES insurance_tax (com_code, it_code);
ALTER TABLE employee ADD CONSTRAINT "FK_GENERAL_RULE_EMPLOYEE" FOREIGN KEY (com_code, gr_code) REFERENCES general_rule (com_code, gr_code);
ALTER TABLE employee ADD CONSTRAINT "FK_COMP_HOLIDAY_EMP" FOREIGN KEY (com_code, chrm_code) REFERENCES comp_holiday_rule_master (com_code, chrm_code);
ALTER TABLE employee ADD CONSTRAINT "FK_LIVELS_CODE_EMPLOYEE" FOREIGN KEY (lc_code) REFERENCES livels_codes (lc_code);
ALTER TABLE working_calender ADD CONSTRAINT "FK_COMPANY_WORKING_CALENDER" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE attendance_sheet ADD CONSTRAINT "FK_EMPLOYEE_ATTENDANCE" FOREIGN KEY (com_code, em_code) REFERENCES employee (com_code, em_code);
ALTER TABLE attendance_sheet ADD CONSTRAINT "FK_CAUSE_ATTENDNACE" FOREIGN KEY (c_code) REFERENCES cause (c_code);
ALTER TABLE allowan_deduction ADD CONSTRAINT "FK_ALLOW_DEDUC_GRUOP_ALLOW" FOREIGN KEY (adg_code) REFERENCES allowan_deduc_group (adg_code);
ALTER TABLE allowan_deduction ADD CONSTRAINT "FK_RELATION_134809" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE allowan_deduction ADD CONSTRAINT "FK_COMP_CHART_ALLOWAN_DEDUC" FOREIGN KEY (com_code, chrt_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE salary_time_effect ADD CONSTRAINT "FK_ALLOWN_DEDUC_GR_SALARY_TIME" FOREIGN KEY (adg_code) REFERENCES allowan_deduc_group (adg_code);
ALTER TABLE salary_time_effect ADD CONSTRAINT "FK_COMPANY_SALARY_TIME" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE insurance_tax ADD CONSTRAINT "FK_COMPANY_INSURANCE_TAX" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE general_rule ADD CONSTRAINT "FK_COMPANY_GENERAL_RULES" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE holiday ADD CONSTRAINT "FK_COMPANY_HOLDAY" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE emp_working_calender ADD CONSTRAINT "FK_EMPLOYEE_WORKING_CALENDER" FOREIGN KEY (com_code, em_code) REFERENCES employee (com_code, em_code);
ALTER TABLE emp_working_calender ADD CONSTRAINT "FK_WORKING_CALENDER_EMP_WORK" FOREIGN KEY (com_code, wc_code) REFERENCES working_calender (com_code, wc_code);
ALTER TABLE gl_balance_sheet_setup ADD CONSTRAINT "FK_COMPANY_GL_BALANCE" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE gl_balance_sheet_setup ADD CONSTRAINT "FK_COMPANY_ACCOUNT_CHART_BALAN" FOREIGN KEY (com_code, mlv_code_l1, mlv_code_l2, mlv_code_l3, mlv_code_l4, mlv_code_l5, mlv_code_l6) REFERENCES company_account_chart_tree (com_code, tree_code_l1, tree_code_l2, tree_code_l3, tree_code_l4, tree_code_l5, tree_code_l6);
ALTER TABLE gl_balance_sheet_calc ADD CONSTRAINT "FK_GL_BALANCE_SHEET_CALC_CHART" FOREIGN KEY (com_code, chrt_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE gl_balance_sheet_calc ADD CONSTRAINT "FK_RELATION_140310" FOREIGN KEY (com_code, bss_serial, bss_type) REFERENCES gl_balance_sheet_setup (com_code, bss_serial, bss_type);
ALTER TABLE gl_balance_sheet_calc ADD CONSTRAINT "FK_RELATION_140315" FOREIGN KEY (com_code, mlv_code_l1, mlv_code_l2, mlv_code_l3, mlv_code_l4, mlv_code_l5, mlv_code_l6) REFERENCES company_account_chart_tree (com_code, tree_code_l1, tree_code_l2, tree_code_l3, tree_code_l4, tree_code_l5, tree_code_l6);
ALTER TABLE item_store_open_bal ADD CONSTRAINT fk_item_store_chart_of_acc FOREIGN KEY (com_code, chrt_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE item_store_open_bal ADD CONSTRAINT "FK_ITEM_STORE_ITEM_UNIT" FOREIGN KEY (isp_code) REFERENCES item_unit (itu_code);
ALTER TABLE item_store_open_bal ADD CONSTRAINT "FK_ITEM_STORE_OPEN_BAL_UNIT" FOREIGN KEY (price_isp_code) REFERENCES item_unit (itu_code);
ALTER TABLE item_store_open_bal ADD CONSTRAINT "FK_ITEM_STORE_OPEN_BAL" FOREIGN KEY (com_code, sto_code, itm_serial) REFERENCES item_store_company (com_code, sto_code, itm_serial);
ALTER TABLE manual_in_out ADD CONSTRAINT "FK_COMPANY_MANUAL_IN_OUT" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE manual_in_out ADD CONSTRAINT "FK_CASHIER_MANUAL_IN_OUT" FOREIGN KEY (com_code, cash_serial) REFERENCES work_station_company (com_code, cash_serial);
ALTER TABLE comp_holiday_rule_master ADD CONSTRAINT "FK_COMP_HOLIDAY_RULE" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE comp_holiday_rule_detail ADD CONSTRAINT "FK_COMP_HOLIDAY_RULE_MASTER_DE" FOREIGN KEY (com_code, chrm_code) REFERENCES comp_holiday_rule_master (com_code, chrm_code);
ALTER TABLE time_designator_daily ADD CONSTRAINT "FK_RELATION_155937" FOREIGN KEY (com_code, em_code) REFERENCES employee (com_code, em_code);
ALTER TABLE time_designator_daily ADD CONSTRAINT "FK_SALARY_TIME_DESIGNATOR" FOREIGN KEY (com_code, adg_code, ste_code) REFERENCES salary_time_effect (com_code, adg_code, ste_code);
ALTER TABLE gl_paper_collection_header ADD CONSTRAINT "FK_PAPER_COLLEC_HED_BANK" FOREIGN KEY (bnk_code) REFERENCES banks (bnk_code);
ALTER TABLE gl_paper_collection_header ADD CONSTRAINT "FK_RELATION_163489" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE gl_paper_collection_detail ADD CONSTRAINT "FK_PAPER_COLLEC_COLEC_CHART" FOREIGN KEY (com_code, chrt_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE gl_paper_collection_detail ADD CONSTRAINT "FK_PAPER_COLLEC_EXPENS_CHART_" FOREIGN KEY (com_code, expens_chrt_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE gl_paper_collection_detail ADD CONSTRAINT "FK_PAPER_COLLECTION_PAPER" FOREIGN KEY (com_code, p_fiscal_year, paper_type, paper_in_out, paper_serial) REFERENCES gl_papaer (com_code, p_fiscal_year, paper_type, paper_in_out, paper_serial);
ALTER TABLE gl_paper_collection_detail ADD CONSTRAINT "FK_PAPER_COLLECTIO_HED_DET" FOREIGN KEY (com_code, bnk_code, pch_serial, pch_fiscal_year) REFERENCES gl_paper_collection_header (com_code, bnk_code, pch_serial, pch_fiscal_year);
ALTER TABLE emp_holiday_balance ADD CONSTRAINT "FK_EMPLOYEE_HOLIDAY_BALANCE" FOREIGN KEY (com_code, em_code) REFERENCES employee (com_code, em_code);
ALTER TABLE emp_holiday_ob ADD CONSTRAINT "FK_EMPLOYEE_HOLIDAY_OB" FOREIGN KEY (com_code, em_code) REFERENCES employee (com_code, em_code);
ALTER TABLE security_info ADD CONSTRAINT "FK_RELATION_34362" FOREIGN KEY (user_code, com_code) REFERENCES user_company (user_code, com_code);
ALTER TABLE system_parameter ADD CONSTRAINT "FK_COMPANY_PARAMETER" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE allowances_accumulation_header ADD CONSTRAINT "FK_EMPLOYEE_ALLOWANC" FOREIGN KEY (com_code, em_code) REFERENCES employee (com_code, em_code);
ALTER TABLE allowances_accumulation_header ADD CONSTRAINT "FK_RELATION_178373" FOREIGN KEY (org_code_l1, org_code_l2, org_code_l3, org_code_l4, org_code_l5, org_code_l6) REFERENCES organization_chart (org_code_l1, org_code_l2, org_code_l3, org_code_l4, org_code_l5, org_code_l6);
ALTER TABLE gifts_and_bonus ADD CONSTRAINT "FK_ALLOWAN_DEDUC_GIFTS" FOREIGN KEY (com_code, adg_code, ad_code) REFERENCES allowan_deduction (com_code, adg_code, ad_code);
ALTER TABLE gifts_and_bonus ADD CONSTRAINT "FK_ORGANIZATION_GIFTS" FOREIGN KEY (org_code_l1, org_code_l2, org_code_l3, org_code_l4, org_code_l5, org_code_l6) REFERENCES organization_chart (org_code_l1, org_code_l2, org_code_l3, org_code_l4, org_code_l5, org_code_l6);
ALTER TABLE time_sheet_transaction ADD CONSTRAINT "FK_EMPLOYEE_TIME_SHEET" FOREIGN KEY (com_code, em_code) REFERENCES employee (com_code, em_code);
ALTER TABLE time_sheet_transaction ADD CONSTRAINT "FK_COST_CENTERS_TIME_SHEET" FOREIGN KEY (coc_code_l1, coc_code_l2, coc_code_l3, coc_code_l4, coc_code_l5, coc_code_l6) REFERENCES cost_centers (coc_code_l1, coc_code_l2, coc_code_l3, coc_code_l4, coc_code_l5, coc_code_l6);
ALTER TABLE allowances_accumulation_detail ADD CONSTRAINT "FK_ALLOWAN_DEDUCTION_DET" FOREIGN KEY (com_code, adg_code, ad_code) REFERENCES allowan_deduction (com_code, adg_code, ad_code);
ALTER TABLE allowances_accumulation_detail ADD CONSTRAINT "FK_ALLOWANCES_ACCUM" FOREIGN KEY (aah_serial) REFERENCES allowances_accumulation_header (aah_serial);
ALTER TABLE emp_all_ded ADD CONSTRAINT "FK_ALLOWAN_DEDUCTION" FOREIGN KEY (com_code, adg_code, ad_code) REFERENCES allowan_deduction (com_code, adg_code, ad_code);
ALTER TABLE emp_all_ded ADD CONSTRAINT "FK_EMP_ALL_DED_EMP" FOREIGN KEY (com_code, em_code) REFERENCES employee (com_code, em_code);
ALTER TABLE repeated_transaction ADD CONSTRAINT fk_employee_repated_trans FOREIGN KEY (com_code, em_code) REFERENCES employee (com_code, em_code);
ALTER TABLE repeated_transaction ADD CONSTRAINT "FK_COMPANY_REPEATED_TRANS" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE repeated_transaction ADD CONSTRAINT fk_allowan_deduction_repated FOREIGN KEY (com_code, adg_code, ad_code) REFERENCES allowan_deduction (com_code, adg_code, ad_code);
ALTER TABLE emp_all_ded_edit_value ADD CONSTRAINT "FK_EMPLYEE_EMP_ALL_DED_EDIT" FOREIGN KEY (com_code, em_code) REFERENCES employee (com_code, em_code);
ALTER TABLE emp_banks ADD CONSTRAINT "FK_EMPLOYEE_BANKS" FOREIGN KEY (com_code, em_code) REFERENCES employee (com_code, em_code);
ALTER TABLE emp_banks ADD CONSTRAINT "FK_EMP_BANKS" FOREIGN KEY (bnk_code) REFERENCES banks (bnk_code);
ALTER TABLE emp_banks ADD CONSTRAINT "FK_CURRENCY_BANKS" FOREIGN KEY (cur_code) REFERENCES currency (cur_code);
ALTER TABLE emp_benefits ADD CONSTRAINT "FK_EMPLOYEE_BENEFITS" FOREIGN KEY (com_code, em_code) REFERENCES employee (com_code, em_code);
ALTER TABLE emp_benefits ADD CONSTRAINT "FK_BENEFIT_EMPLOYEE" FOREIGN KEY (b_code) REFERENCES benefit (b_code);
ALTER TABLE emp_temp_table2 ADD CONSTRAINT "FK_EMPLOYEE_TEMP2" FOREIGN KEY (com_code, em_code) REFERENCES employee (com_code, em_code);
ALTER TABLE emp_temp_table2 ADD CONSTRAINT "FK_CURRENCY_EMP_TEMP" FOREIGN KEY (cur_code) REFERENCES currency (cur_code);
ALTER TABLE payslip_calc_month ADD CONSTRAINT "FK_RELATION_188399" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE payslip_monthly ADD CONSTRAINT "FK_EMPLOYEE_PAYSLIP_MONTH" FOREIGN KEY (com_code, em_code) REFERENCES employee (com_code, em_code);
ALTER TABLE payslip_monthly ADD CONSTRAINT "FK_ALLOWAN_DEDUC_GROUP_PAYSLIP" FOREIGN KEY (adg_code) REFERENCES allowan_deduc_group (adg_code);
ALTER TABLE payslip_monthly_copy ADD CONSTRAINT "FK_EMPLOYEE_PAYSLIP_MONTH_COP" FOREIGN KEY (com_code, em_code) REFERENCES employee (com_code, em_code);
ALTER TABLE payslip_monthly_copy ADD CONSTRAINT "FK_ALLOWAN_DEDUC_GROUP_PAYSLIP" FOREIGN KEY (adg_code) REFERENCES allowan_deduc_group (adg_code);
ALTER TABLE payslip_report_temp_table ADD CONSTRAINT "FK_EMPLOYEE_REPORT_TEMP" FOREIGN KEY (com_code, em_code) REFERENCES employee (com_code, em_code);
ALTER TABLE payslip_sheet_setup ADD CONSTRAINT "FK_COMPANY_PAYSLIP_SHEET_SETUP" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE payslip_sheet_setup ADD CONSTRAINT "FK_ALLOWAN_DEDUC_GROUP_SHEET_S" FOREIGN KEY (adg_code) REFERENCES allowan_deduc_group (adg_code);
ALTER TABLE item_store_open_bal_detail ADD CONSTRAINT "FK_ITEM_STORE_OPEN_HED_DET" FOREIGN KEY (com_code, sto_code, itm_serial) REFERENCES item_store_open_bal (com_code, sto_code, itm_serial);
ALTER TABLE medical_ins_tree ADD CONSTRAINT "FK_PARENT_SELF_MEDICAL" FOREIGN KEY (mi_parent_code_l1, mi_parent_code_l2, mi_parent_code_l3, mi_parent_code_l4, mi_parent_code_l5, mi_parent_code_l6) REFERENCES medical_ins_tree (mi_code_l1, mi_code_l2, mi_code_l3, mi_code_l4, mi_code_l5, mi_code_l6);
ALTER TABLE com_medical_ins ADD CONSTRAINT "FK_COMPANY_MEDICAL_INS" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE com_medical_ins ADD CONSTRAINT "FK_COM_MEDICAL_TREE" FOREIGN KEY (mi_code_l1, mi_code_l2, mi_code_l3, mi_code_l4, mi_code_l5, mi_code_l6) REFERENCES medical_ins_tree (mi_code_l1, mi_code_l2, mi_code_l3, mi_code_l4, mi_code_l5, mi_code_l6);
ALTER TABLE emp_medical_ins ADD CONSTRAINT "FK_EMPLOYEE_MEDICAL_INS" FOREIGN KEY (com_code, em_code) REFERENCES employee (com_code, em_code);
ALTER TABLE emp_medical_ins ADD CONSTRAINT "FK_COM_MEDICAL_EMP" FOREIGN KEY (com_code, cmi_serial) REFERENCES com_medical_ins (com_code, cmi_serial);
ALTER TABLE user_company_store ADD CONSTRAINT "FK_USER_COMPANY_" FOREIGN KEY (com_code, user_code) REFERENCES user_company (com_code, user_code);
ALTER TABLE user_company_store ADD CONSTRAINT "FK_COMPANY_STORE_USER_COMP" FOREIGN KEY (com_code, sto_code) REFERENCES company_stores (com_code, sto_code);
ALTER TABLE payroll_jv_acc_header_setup ADD CONSTRAINT "FK_PAYROLL_JV_COMPANY" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE payroll_jv_acc_header_setup ADD CONSTRAINT "FK_PAYROLL_JV_COST_CENTER" FOREIGN KEY (com_code, ccc_cost_serial) REFERENCES company_cost_centers (com_code, ccc_cost_serial);
ALTER TABLE payroll_jv_acc_lines_setup ADD CONSTRAINT "FK_PAYROLL_JV_HEADER_LINES_" FOREIGN KEY (com_code, pjvhs_serial) REFERENCES payroll_jv_acc_header_setup (com_code, pjvhs_serial);
ALTER TABLE open_bal_item_company ADD CONSTRAINT "FK_OPEN_BAL_ITEM_COMPANY" FOREIGN KEY (com_code, itm_serial) REFERENCES item_company (com_code, itm_serial);
ALTER TABLE gl_budget ADD CONSTRAINT "FK_COMPANY_CHART_BUDGET" FOREIGN KEY (com_code, chrt_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE item_purchase_hist ADD CONSTRAINT "FK_ITEM_COMPANY_PURCHASE_HIST" FOREIGN KEY (com_code, itm_serial) REFERENCES item_company (com_code, itm_serial);
ALTER TABLE pay_slip_setup ADD CONSTRAINT "FK_COMPANY_PAY_SLIP_SETUP" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE yearly_increase_header ADD CONSTRAINT "FK_YEARLY_INCREASE_EMPLOYEE" FOREIGN KEY (com_code, em_code) REFERENCES employee (com_code, em_code);
ALTER TABLE yearly_increase_detail ADD CONSTRAINT "FK_YEARLY_INCREASE_HEADER_DETA" FOREIGN KEY (com_code, em_code, yih_year) REFERENCES yearly_increase_header (com_code, em_code, yih_year);
ALTER TABLE yearly_increase_detail ADD CONSTRAINT "FK_ALLOWAN_DEDUC_YEARLY_INCR" FOREIGN KEY (com_code, adg_code, ad_code) REFERENCES allowan_deduction (com_code, adg_code, ad_code);
ALTER TABLE pay_slip_calc ADD CONSTRAINT "FK_PAY_SLIP_SETUP_CALC" FOREIGN KEY (com_code, pss_serial, pss_type) REFERENCES pay_slip_setup (com_code, pss_serial, pss_type);
ALTER TABLE purchase_order_store_items ADD CONSTRAINT "FK_PURCHASE_ORDER_ITEM_STORE" FOREIGN KEY (com_code, po_serial, po_fiscal_year, poi_item_serial) REFERENCES purchase_order_items (com_code, po_serial, po_fiscal_year, poi_item_serial);
ALTER TABLE purchase_order_store_items ADD CONSTRAINT "FK_STORES_PO_STORE_ITEMS" FOREIGN KEY (sto_code) REFERENCES stores (sto_code);
ALTER TABLE purchase_order_store_items ADD CONSTRAINT "FK_ITEM_COMPANY_PO_STORE_ITEM" FOREIGN KEY (com_code, itm_serial) REFERENCES item_company (com_code, itm_serial);
ALTER TABLE purchase_order_store_items ADD CONSTRAINT "FK_RELATION_287503" FOREIGN KEY (isp_code) REFERENCES item_unit (itu_code);
ALTER TABLE cst_job_order_header ADD CONSTRAINT "FK_COMPANY_JOB_ORDER_HEADER" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE cst_job_order_header ADD CONSTRAINT "FK_ITEM_COMPANY_JOB_ORDER" FOREIGN KEY (com_code, itm_serial) REFERENCES item_company (com_code, itm_serial);
ALTER TABLE cst_job_order_header ADD CONSTRAINT "FK_ITEM_UNIT_JOB_ORDER_HEADER" FOREIGN KEY (isp_code) REFERENCES item_unit (itu_code);
ALTER TABLE cst_job_order_header ADD CONSTRAINT "FK_JOB_ORDER_HEADER_HEADER" FOREIGN KEY (com_code, joh_reorder_fiscal_year, joh_reorder_doc_serial) REFERENCES cst_job_order_header (com_code, joh_fiscal_year, joh_doc_serial);
ALTER TABLE cst_job_order_header ADD CONSTRAINT "FK_CUSTOMER_JOB_ORDER_HEADER" FOREIGN KEY (com_code, cus_serial) REFERENCES customer_comapny (com_code, cus_serial);
ALTER TABLE cst_job_order_header ADD CONSTRAINT "FK_COST_CENTER_JOB_ORDER" FOREIGN KEY (com_code, ccc_cost_serial) REFERENCES company_cost_centers (com_code, ccc_cost_serial);
ALTER TABLE cst_job_order_detail ADD CONSTRAINT "FK_JOB_ORDER_HEADER_DETAIL" FOREIGN KEY (com_code, joh_fiscal_year, joh_doc_serial) REFERENCES cst_job_order_header (com_code, joh_fiscal_year, joh_doc_serial);
ALTER TABLE cst_job_order_detail ADD CONSTRAINT "FK_ITEM_COMPANY_JOB_ORDER_DETA" FOREIGN KEY (com_code, itm_serial) REFERENCES item_company (com_code, itm_serial);
ALTER TABLE cst_job_order_detail ADD CONSTRAINT "FK_ITEM_UNIT_JOB_ORDER_DETAIL" FOREIGN KEY (isp_code) REFERENCES item_unit (itu_code);
ALTER TABLE store_date_serial ADD CONSTRAINT "FK_COMPANY_STORES_DATE" FOREIGN KEY (sto_code, com_code) REFERENCES company_stores (sto_code, com_code);
ALTER TABLE item_company_store_price ADD CONSTRAINT "FK_PRICE_TYPE_ITEM_STORE_PRICE" FOREIGN KEY (prt_code) REFERENCES price_type (prt_code);
ALTER TABLE item_company_store_price ADD CONSTRAINT "FK_ITEM_STORE_COMPAY_PRICE" FOREIGN KEY (com_code, sto_code, itm_serial) REFERENCES item_store_company (com_code, sto_code, itm_serial);
ALTER TABLE item_bouns_header ADD CONSTRAINT "FK_COMPANY_ITEM_BOUNS" FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE item_bouns_header ADD CONSTRAINT "FK_ITEM_COMPANY_BOUNS" FOREIGN KEY (com_code, itm_serial) REFERENCES item_company (com_code, itm_serial);
ALTER TABLE item_bouns_header ADD CONSTRAINT "FK_RELATION_HEAD" FOREIGN KEY (isp_code) REFERENCES item_unit (itu_code);
ALTER TABLE item_bouns_header ADD CONSTRAINT "FK_COMPANY_STORE_ITEM_BOUNS" FOREIGN KEY (com_code, sto_code) REFERENCES company_stores (com_code, sto_code);
ALTER TABLE item_bouns_detail ADD CONSTRAINT "FK_ITEM_BOUNS_HEADER_DETAIL" FOREIGN KEY (ibh_bouns_code, com_code) REFERENCES item_bouns_header (ibh_bouns_code, com_code);
ALTER TABLE item_bouns_detail ADD CONSTRAINT "FK_ITEM_COMPANY_BOUNS_DETAIL" FOREIGN KEY (com_code, itm_serial) REFERENCES item_company (com_code, itm_serial);
ALTER TABLE item_bouns_detail ADD CONSTRAINT "FK_ITEM_UNIT_BOUNS_DET" FOREIGN KEY (isp_code) REFERENCES item_unit (itu_code);
ALTER TABLE issue_trans_header_ext ADD CONSTRAINT "FK_ISSUE_DEFAULT_SALES" FOREIGN KEY (com_code, default_sal_serial) REFERENCES salesman (com_code, sal_serial);
ALTER TABLE issue_trans_header_ext ADD CONSTRAINT "FK_ISSUE_ACTUAL_DIST" FOREIGN KEY (com_code, actual_dist_serial) REFERENCES salesman (com_code, sal_serial);
ALTER TABLE issue_trans_header_ext ADD CONSTRAINT "FK_ISSUE_DEFAULT_DIST" FOREIGN KEY (com_code, default_dist_serial) REFERENCES salesman (com_code, sal_serial);
ALTER TABLE fa_asset_class ADD CONSTRAINT fk_fa_asset_class11 FOREIGN KEY (com_code, fa_glasac_chart_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE fa_asset_class ADD CONSTRAINT fk_fa_asset_class1 FOREIGN KEY (com_code, fa_glasac_tree_code_l1, fa_glasac_tree_code_l2, fa_glasac_tree_code_l3, fa_glasac_tree_code_l4, fa_glasac_tree_code_l5, fa_glasac_tree_code_l6) REFERENCES company_account_chart_tree (com_code, tree_code_l1, tree_code_l2, tree_code_l3, tree_code_l4, tree_code_l5, tree_code_l6);
ALTER TABLE fa_asset_class ADD CONSTRAINT fk_fa_asset_class2 FOREIGN KEY (com_code, fa_cumdep_tree_code_l1, fa_cumdep_tree_code_l2, fa_cumdep_tree_code_l3, fa_cumdep_tree_code_l4, fa_cumdep_tree_code_l5, fa_cumdep_tree_code_l6) REFERENCES company_account_chart_tree (com_code, tree_code_l1, tree_code_l2, tree_code_l3, tree_code_l4, tree_code_l5, tree_code_l6);
ALTER TABLE fa_asset_class ADD CONSTRAINT fk_fa_asset_class3 FOREIGN KEY (com_code, fa_expdep_tree_code_l1, fa_expdep_tree_code_l2, fa_expdep_tree_code_l3, fa_expdep_tree_code_l4, fa_expdep_tree_code_l5, fa_expdep_tree_code_l6) REFERENCES company_account_chart_tree (com_code, tree_code_l1, tree_code_l2, tree_code_l3, tree_code_l4, tree_code_l5, tree_code_l6);
ALTER TABLE fa_asset_class ADD CONSTRAINT fk_fa_asset_class4 FOREIGN KEY (com_code, fa_place_tree_code_l1, fa_place_tree_code_l2, fa_place_tree_code_l3, fa_place_tree_code_l4, fa_place_tree_code_l5, fa_place_tree_code_l6) REFERENCES company_account_chart_tree (com_code, tree_code_l1, tree_code_l2, tree_code_l3, tree_code_l4, tree_code_l5, tree_code_l6);
ALTER TABLE fa_asset_class ADD CONSTRAINT fk_fa_asset_class5 FOREIGN KEY (com_code, fa_asscont_tree_code_l1, fa_asscont_tree_code_l2, fa_asscont_tree_code_l3, fa_asscont_tree_code_l4, fa_asscont_tree_code_l5, fa_asscont_tree_code_l6) REFERENCES company_account_chart_tree (com_code, tree_code_l1, tree_code_l2, tree_code_l3, tree_code_l4, tree_code_l5, tree_code_l6);
ALTER TABLE fa_asset_class ADD CONSTRAINT fk_fa_asset_class22 FOREIGN KEY (com_code, fa_cumdep_chart_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE fa_asset_class ADD CONSTRAINT fk_fa_asset_class33 FOREIGN KEY (com_code, fa_expdep_chart_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE fa_asset_class ADD CONSTRAINT fk_fa_asset_class44 FOREIGN KEY (com_code, fa_place_chart_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE fa_asset_class ADD CONSTRAINT fk_fa_asset_class55 FOREIGN KEY (com_code, fa_asscont_chart_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE fa_asset_card ADD CONSTRAINT fk_company_chart_of_account1 FOREIGN KEY (com_code, fa_glasac_chart_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE fa_asset_card ADD CONSTRAINT fk_company_chart_of_account2 FOREIGN KEY (com_code, fa_cumdep_chart_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE fa_asset_card ADD CONSTRAINT fk_company_chart_of_account3 FOREIGN KEY (com_code, fa_expdep_chart_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE fa_asset_card ADD CONSTRAINT fk_company_chart_of_account4 FOREIGN KEY (com_code, fa_place_chart_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE fa_asset_card ADD CONSTRAINT fk_company_chart_of_account5 FOREIGN KEY (com_code, fa_asscont_chart_serial) REFERENCES company_chart_of_account (com_code, chrt_serial);
ALTER TABLE fa_asset_card ADD CONSTRAINT fk_currency FOREIGN KEY (cur_code) REFERENCES currency (cur_code);
ALTER TABLE fa_asset_card ADD CONSTRAINT fk_fa_asset_class FOREIGN KEY (com_code, fa_ascl_serial) REFERENCES fa_asset_class (com_code, fa_serial);
ALTER TABLE fa_asset_trans_detail ADD CONSTRAINT fk_company_cost_centers FOREIGN KEY (com_code, ccc_cost_serial) REFERENCES company_cost_centers (com_code, ccc_cost_serial);
ALTER TABLE fa_asset_trans_detail ADD CONSTRAINT fk_fa_asset_card1 FOREIGN KEY (com_code, fa_as_serial) REFERENCES fa_asset_card (com_code, fa_as_serial);
ALTER TABLE gl_balance_sheet_setup_detail ADD CONSTRAINT f1 FOREIGN KEY (com_code, bss_serial, bss_type) REFERENCES gl_balance_sheet_setup (com_code, bss_serial, bss_type);
ALTER TABLE ins_off_table ADD CONSTRAINT f1 FOREIGN KEY (cou_code_l1, cou_code_l2, cou_code_l3, cou_code_l4, cou_code_l5, cou_code_l6) REFERENCES country (cou_code_l1, cou_code_l2, cou_code_l3, cou_code_l4, cou_code_l5, cou_code_l6);
ALTER TABLE balance_adjustment ADD CONSTRAINT fk_item_store_adjustment FOREIGN KEY (com_code, sto_code, itm_serial) REFERENCES item_store_company (com_code, sto_code, itm_serial);
ALTER TABLE balance_issue_rm ADD CONSTRAINT fk_item_store_balance_issue_rm FOREIGN KEY (com_code, sto_code, itm_serial) REFERENCES item_store_company (com_code, sto_code, itm_serial);
ALTER TABLE balance_issue ADD CONSTRAINT fk_item_store_issue FOREIGN KEY (com_code, sto_code, itm_serial) REFERENCES item_store_company (com_code, sto_code, itm_serial);
ALTER TABLE balance_recieve ADD CONSTRAINT fk_item_store_recieve FOREIGN KEY (com_code, sto_code, itm_serial) REFERENCES item_store_company (com_code, sto_code, itm_serial);
ALTER TABLE balance_ret_issue ADD CONSTRAINT fk_item_store_ret_issue FOREIGN KEY (com_code, sto_code, itm_serial) REFERENCES item_store_company (com_code, sto_code, itm_serial);
ALTER TABLE balance_ret_rec ADD CONSTRAINT fk_item_store_ret_rec FOREIGN KEY (com_code, sto_code, itm_serial) REFERENCES item_store_company (com_code, sto_code, itm_serial);
ALTER TABLE balance_transf_in ADD CONSTRAINT fk_item_store_transf_in FOREIGN KEY (com_code, sto_code, itm_serial) REFERENCES item_store_company (com_code, sto_code, itm_serial);
ALTER TABLE balance_transf_out ADD CONSTRAINT fk_item_store_transf_out FOREIGN KEY (com_code, sto_code, itm_serial) REFERENCES item_store_company (com_code, sto_code, itm_serial);
ALTER TABLE system_balance ADD CONSTRAINT fk_relation_105720 FOREIGN KEY (com_code, sal_serial) REFERENCES salesman (com_code, sal_serial);
ALTER TABLE system_balance ADD CONSTRAINT fk_relation_41760 FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE system_balance ADD CONSTRAINT fk_relation_40620 FOREIGN KEY (com_code, ven_serial) REFERENCES company_vendors (com_code, ven_serial);
ALTER TABLE system_balance ADD CONSTRAINT fk_relation_40619 FOREIGN KEY (com_code, cus_serial) REFERENCES customer_comapny (com_code, cus_serial);
ALTER TABLE system_balance ADD CONSTRAINT fk_relation_49021 FOREIGN KEY (com_code, itm_serial, sto_code) REFERENCES item_store_company (com_code, itm_serial, sto_code);
ALTER TABLE system_balance ADD CONSTRAINT fk_relation_40575 FOREIGN KEY (mod_module_id, mtt_trans_type_1, mtt_trans_type_2) REFERENCES module_transactions (mod_module_id, mtt_trans_type_1, mtt_trans_type_2);
ALTER TABLE issue_trans_header ADD CONSTRAINT fk_relation_11529 FOREIGN KEY (com_code, sto_code, return_trans_type_code_level1, return_trans_type_code_level2, return_trans_no, return_fisical_year) REFERENCES issue_trans_header (com_code, sto_code, trans_type_code_level1, trans_type_code_level2, trans_no, fisical_year);
ALTER TABLE issue_trans_header ADD CONSTRAINT fk_relation_13547 FOREIGN KEY (sal_serial, com_code) REFERENCES salesman (sal_serial, com_code);
ALTER TABLE issue_trans_header ADD CONSTRAINT fk_relation_84983 FOREIGN KEY (com_code, ccc_cost_serial) REFERENCES company_cost_centers (com_code, ccc_cost_serial);
ALTER TABLE issue_trans_header ADD CONSTRAINT fk_relation_11448 FOREIGN KEY (com_code, sto_code) REFERENCES company_stores (com_code, sto_code);
ALTER TABLE issue_trans_header ADD CONSTRAINT fk_relation_104201 FOREIGN KEY (cur_code) REFERENCES currency (cur_code);
ALTER TABLE issue_trans_header ADD CONSTRAINT fk_relation_11447 FOREIGN KEY (cus_serial) REFERENCES customer (cus_serial);
ALTER TABLE issue_trans_header ADD CONSTRAINT fk_cus_com FOREIGN KEY (com_code, cus_serial) REFERENCES customer_comapny (com_code, cus_serial);
ALTER TABLE issue_transaction_items ADD CONSTRAINT fk_relation_11475 FOREIGN KEY (isp_code) REFERENCES item_unit (itu_code);
ALTER TABLE issue_transaction_items ADD CONSTRAINT fk_bonus_item_store_issue FOREIGN KEY (com_code, sto_code, bonus_itm_serial) REFERENCES item_store_company (com_code, sto_code, itm_serial);
ALTER TABLE issue_transaction_items ADD CONSTRAINT fk_relation_13546 FOREIGN KEY (com_code, sto_code, itm_serial) REFERENCES item_store_company (com_code, sto_code, itm_serial);
ALTER TABLE issue_transaction_items ADD CONSTRAINT fk_relation_48021 FOREIGN KEY (com_code, sal_serial) REFERENCES salesman (com_code, sal_serial);
ALTER TABLE issue_transaction_items ADD CONSTRAINT fk_relation_11474 FOREIGN KEY (com_code, sto_code, trans_type_code_level1, trans_type_code_level2, trans_no, fisical_year) REFERENCES issue_trans_header (com_code, sto_code, trans_type_code_level1, trans_type_code_level2, trans_no, fisical_year);
ALTER TABLE balance_issue1 ADD CONSTRAINT fk_item_store_issue FOREIGN KEY (com_code, sto_code, itm_serial) REFERENCES item_store_company (com_code, sto_code, itm_serial);
ALTER TABLE balance_recieve1 ADD CONSTRAINT fk_item_store_recieve FOREIGN KEY (com_code, sto_code, itm_serial) REFERENCES item_store_company (com_code, sto_code, itm_serial);
ALTER TABLE balance_ret_issue1 ADD CONSTRAINT fk_item_store_ret_issue FOREIGN KEY (com_code, sto_code, itm_serial) REFERENCES item_store_company (com_code, sto_code, itm_serial);
ALTER TABLE balance_ret_rec1 ADD CONSTRAINT fk_item_store_ret_rec FOREIGN KEY (com_code, sto_code, itm_serial) REFERENCES item_store_company (com_code, sto_code, itm_serial);
ALTER TABLE issue_trans_items_ext ADD CONSTRAINT one_to_one FOREIGN KEY (com_code, sto_code, trans_type_code_level1, trans_type_code_level2, trans_no, iss_item_serial, fisical_year) REFERENCES issue_transaction_items (com_code, sto_code, trans_type_code_level1, trans_type_code_level2, trans_no, iss_item_serial, fisical_year);
ALTER TABLE future_menus ADD CONSTRAINT fk_relation_301 FOREIGN KEY (fum_parent_code_l1, fum_parent_code_l2, fum_parent_code_l3, fum_parent_code_l4, fum_parent_code_l5, fum_parent_code_l6) REFERENCES future_menus (fum_code_l1, fum_code_l2, fum_code_l3, fum_code_l4, fum_code_l5, fum_code_l6);
ALTER TABLE characteristic_rep_form_i ADD CONSTRAINT characteristic_rep_form_h FOREIGN KEY (form_number, com_code) REFERENCES characteristic_rep_form_h (form_number, com_code);
ALTER TABLE characteristic_rep_form_i ADD CONSTRAINT item_master FOREIGN KEY (itm_serial) REFERENCES item_master (itm_serial);
ALTER TABLE customer_ext ADD CONSTRAINT fk_cus_ser FOREIGN KEY (cus_serial) REFERENCES customer (cus_serial);
ALTER TABLE customer_ext ADD CONSTRAINT fk_job_title FOREIGN KEY (jt_code) REFERENCES job_title (jt_code);
ALTER TABLE sales_order_header ADD CONSTRAINT fk_soh_customer_company FOREIGN KEY (com_code, cus_serial) REFERENCES customer_comapny (com_code, cus_serial);
ALTER TABLE sales_order_header ADD CONSTRAINT fk_soh_company_stores FOREIGN KEY (com_code, dlv_sto_code) REFERENCES company_stores (com_code, sto_code);
ALTER TABLE sales_order_items ADD CONSTRAINT fk_soi_actual_company_stores FOREIGN KEY (com_code, actual_sto_code) REFERENCES company_stores (com_code, sto_code);
ALTER TABLE sales_order_items ADD CONSTRAINT fk_soi_dlv_company_stores FOREIGN KEY (com_code, dlv_sto_code) REFERENCES company_stores (com_code, sto_code);
ALTER TABLE sales_order_items ADD CONSTRAINT fk_soi_customer_company FOREIGN KEY (com_code, item_cus_serial) REFERENCES customer_comapny (com_code, cus_serial);
ALTER TABLE sales_order_items ADD CONSTRAINT fk_soi_item_company FOREIGN KEY (com_code, itm_serial) REFERENCES item_company (com_code, itm_serial);
ALTER TABLE sales_order_items ADD CONSTRAINT fk_soi_sales_order_header FOREIGN KEY (com_code, so_serial, so_fiscal_year) REFERENCES sales_order_header (com_code, so_serial, so_fiscal_year);
ALTER TABLE customer_complain_inquire ADD CONSTRAINT fk_customer_company FOREIGN KEY (com_code, cus_serial) REFERENCES customer_comapny (com_code, cus_serial);
ALTER TABLE item_store_comp_ven_followup ADD CONSTRAINT fk_item_store_com_foll FOREIGN KEY (com_code, sto_code, itm_serial) REFERENCES item_store_company (com_code, sto_code, itm_serial);
ALTER TABLE item_store_comp_ven_followup ADD CONSTRAINT fk_item_ven_foll FOREIGN KEY (com_code, ven_serial, itm_serial) REFERENCES item_company_vendor (com_code, ven_serial, itm_serial);
ALTER TABLE sales_order_followup ADD CONSTRAINT fk_sales_order_header FOREIGN KEY (com_code, so_serial, so_fiscal_year) REFERENCES sales_order_header (com_code, so_serial, so_fiscal_year);
ALTER TABLE contract_master ADD CONSTRAINT fk_contract_master_tree FOREIGN KEY (mi_code_l1, mi_code_l2, mi_code_l3, mi_code_l4, mi_code_l5, mi_code_l6) REFERENCES medical_ins_tree (mi_code_l1, mi_code_l2, mi_code_l3, mi_code_l4, mi_code_l5, mi_code_l6);
ALTER TABLE contract_detail ADD CONSTRAINT fk_contract_master_detail FOREIGN KEY (cont_serial) REFERENCES contract_master (cont_serial);
ALTER TABLE contract_detail ADD CONSTRAINT fk_contract_detail_itg FOREIGN KEY (itg_code_l1, itg_code_l2, itg_code_l3, itg_code_l4, itg_code_l5, itg_code_l6) REFERENCES item_groups (itg_code_l1, itg_code_l2, itg_code_l3, itg_code_l4, itg_code_l5, itg_code_l6);
ALTER TABLE contract_detail ADD CONSTRAINT fk_contract_detail_itm_color FOREIGN KEY (itc_code) REFERENCES item_color (itc_code);
ALTER TABLE contract_detail ADD CONSTRAINT fk_contract_detail_itm_category FOREIGN KEY (ic_code) REFERENCES item_category (ic_code);
ALTER TABLE contract_detail ADD CONSTRAINT fk_contract_detail_itm_gender FOREIGN KEY (ig_code) REFERENCES item_gender (ig_code);
ALTER TABLE contract_detail ADD CONSTRAINT fk_contract_detail_itm_model FOREIGN KEY (imo_code) REFERENCES item_model (imo_code);
ALTER TABLE contract_detail ADD CONSTRAINT fk_contract_detail_itm_season FOREIGN KEY (is_code) REFERENCES item_season (is_code);
ALTER TABLE contract_detail ADD CONSTRAINT fk_contract_detail_itm_size FOREIGN KEY (its_code) REFERENCES item_size (its_code);
ALTER TABLE cus_contract ADD CONSTRAINT fk_cus_contract_company FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE cus_contract ADD CONSTRAINT fk_cus_contract_contract FOREIGN KEY (cont_serial) REFERENCES contract_master (cont_serial);
ALTER TABLE cus_contract ADD CONSTRAINT fk_cus_contract_customer FOREIGN KEY (com_code, cus_serial) REFERENCES customer_comapny (com_code, cus_serial);
ALTER TABLE salary_transaction_detail ADD CONSTRAINT fk_sal_tran_em_bank FOREIGN KEY (com_code, em_code, eb_serial) REFERENCES emp_banks (com_code, em_code, eb_serial);
ALTER TABLE com_job ADD CONSTRAINT fk_company_com_job FOREIGN KEY (com_code) REFERENCES company (com_code);
ALTER TABLE com_job ADD CONSTRAINT fk_com_job_customer FOREIGN KEY (com_code, cus_serial) REFERENCES customer_comapny (com_code, cus_serial);
ALTER TABLE com_job ADD CONSTRAINT fk_com_job_vendors FOREIGN KEY (com_code, ven_serial) REFERENCES company_vendors (com_code, ven_serial);

COMMIT;

-- Tables without a declared primary key (add a surrogate key or accept heap semantics):
--   alico
--   bal_trace
--   branch_items
--   branch_items_temp
--   credit_report
--   current_settings
--   item_vendor_dowload
--   item_vendor_dowload_temp
--   lupdate
--   newcodes
--   pbcatcol
--   pbcatedt
--   pbcatfmt
--   pbcatvld
--   quta
--   shift_report
--   sysuserperm
--   t_db
--   trans_details
