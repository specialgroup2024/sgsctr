-- PostgreSQL indexes generated from data/schema/schema_indexes.csv (30 entries).
-- Primary-key indexes are created by the PRIMARY KEY constraints in schema_postgres_draft.sql.
-- The 7 entries whose columns exactly duplicate a primary key are kept below as comments
-- (they are redundant in PostgreSQL and may be enabled only if a measured need appears).
-- AUTOINCREMENT was converted to a sequence default; see schema_sequences_postgres.sql.

BEGIN;

CREATE UNIQUE INDEX "pbcatc_x" ON "pbcatcol" ("pbc_tnam", "pbc_ownr", "pbc_cnam");
CREATE UNIQUE INDEX "pbcatf_x" ON "pbcatfmt" ("pbf_name");
CREATE UNIQUE INDEX "pbcatv_x" ON "pbcatvld" ("pbv_name");
CREATE UNIQUE INDEX "pbcate_x" ON "pbcatedt" ("pbe_name", "pbe_seqn");
-- UNIQUE INDEX "dw_specs_pk" ON "dw_specs" ("ds_dwo_name");   -- duplicates PRIMARY KEY
-- UNIQUE INDEX "choice_types_pk" ON "choice_types" ("cht_type_name");   -- duplicates PRIMARY KEY
-- UNIQUE INDEX "choice_specs_pk" ON "choice_specs" ("ds_dwo_name", "chs_choice_code");   -- duplicates PRIMARY KEY
CREATE INDEX "relation_69_fk" ON "choice_specs" ("cht_type_name");
-- UNIQUE INDEX "dw_column_specs_pk" ON "dw_column_specs" ("ds_dwo_name", "dcs_column_name");   -- duplicates PRIMARY KEY
CREATE INDEX "relation_43_fk" ON "dw_column_specs" ("cho_ds_dwo_name", "chs_choice_code");
-- UNIQUE INDEX "choice_dwo_pk" ON "choice_dwo" ("ds_dwo_name", "chs_choice_code", "cdw_dwo_name");   -- duplicates PRIMARY KEY
-- UNIQUE INDEX "choice_modified_columns_pk" ON "choice_modified_columns" ("cmc_column_name");   -- duplicates PRIMARY KEY
CREATE INDEX "relation_58_fk" ON "choice_modified_columns" ("ds_dwo_name", "chs_choice_code");
CREATE INDEX "relation_63_fk" ON "choice_modified_columns" ("cho_ds_dwo_name", "cho_chs_choice_code", "cdw_dwo_name");
-- UNIQUE INDEX "column_dependencies_pk" ON "column_dependencies" ("dw__ds_dwo_name", "dw__dcs_column_name", "ds_dwo_name", "dcs_column_name");   -- duplicates PRIMARY KEY
CREATE UNIQUE INDEX "indx_ven_code" ON "vendor" ("ven_code");
CREATE UNIQUE INDEX "indx_item_code" ON "item_master" ("itm_code");
CREATE INDEX "idx_b2b_key" ON "item_master" ("itm_scientific_name_l2");
CREATE UNIQUE INDEX "indx_cus_code" ON "customer" ("cus_code");
CREATE INDEX "index_1" ON "ratr_transaction_items" ("com_code", "itm_serial", "transaction_type_code_level1", "transaction_type_code_level2", "sec_update_date");
CREATE INDEX "doc_id_777" ON "gl_journal_voucher_header" ("com_code", "jvh_trans_type1", "jvh_trans_type2", "jvh_document_no");
CREATE UNIQUE INDEX "idx_fa_asset_trans_header_1" ON "fa_asset_trans_header" ("com_code", "store_code", "fah_doc_fiscal_year", "fah_trans_type1", "fah_trans_type2", "fah_trans_doc_no");
CREATE INDEX "idx_fa_trans_detail1" ON "fa_asset_trans_detail" ("com_code", "fa_as_serial", "fa_as_subserial", "fah_trans_type1");
CREATE UNIQUE INDEX "system_balance_index_1" ON "system_balance" ("mod_module_id", "mtt_trans_type_1", "mtt_trans_type_2", "com_code", "st_store_code", "code_serial", "calendar_year", "calendar_month");
CREATE INDEX "doc_no_post_date" ON "issue_trans_header" ("trans_user_no", "iss_posting_date");
CREATE INDEX "idx_trans_userno" ON "issue_trans_header" ("trans_user_no");
CREATE INDEX "isc_from_transaction_index_1" ON "isc_from_transaction" ("com_code", "sto_code", "itm_serial");
CREATE INDEX "index_2" ON "isc_from_transaction" ("com_code", "sto_code", "itm_serial", "calendar_year", "calendar_month");
CREATE INDEX "isc_exp_from_transaction_index_1" ON "isc_exp_from_transaction" ("com_code", "sto_code", "itm_serial", "expiry_date");
CREATE INDEX "isc_exp_from_transaction_index_2" ON "isc_exp_from_transaction" ("com_code", "sto_code", "itm_serial", "calendar_year", "calendar_month");

COMMIT;
