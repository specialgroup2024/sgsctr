# 12 - Business domain model

**Purpose.** Explain what the system *means*: the business concepts, the entities that carry them, how
they relate, and which rules the replacement must preserve. This is the bridge between the recovered
schema (`03-database-postgresql.md`) and the target ASP.NET Core design (`04-aspnet-core-target.md`).

**Evidence status.** The domain map is **inferred from names and structure**:

- 315 tables / 4,997 columns recovered from the transaction log (`data/schema/`);
- 1,172 window names and 738 menu names (`data/screen_catalog.csv`, `data/menu_catalog.csv`);
- 4,443 UI text candidates and 487 rule-like strings (`data/ui_text_candidates.csv`,
  `data/business_rule_candidates.csv`);
- object/event names from the compiled libraries.

The schema proves **what data exists**, not **what the business intended**. Where a meaning is inferred
it is labelled. Where the evidence is only a name, it is an Unknown. The authoritative confirmation
must come from the business owner and from running the legacy application.

Related: `10-ui-screens-and-navigation.md` (screens), `11-workflows-and-transactions.md` (processes),
`03-database-postgresql.md` (physical schema), `06-mapping-matrix.md` (module mapping).

---

## 1. What business the system supports

The shipped application is a **multi-company, multi-store, bilingual (Arabic/English) retail and
distribution ERP**, with modules for:

- item/product master data, pricing and promotions;
- inventory issues, receipts, returns, transfers and adjustments;
- purchasing (requisition, RFQ, quotation, purchase order, receipt, vendor return);
- sales orders and sales invoices (the `issue` transaction);
- general ledger, journal vouchers, balances, cost centres and period close;
- fixed assets and depreciation;
- payroll, attendance, benefits, deductions and payslips;
- customer claims, medical insurance, diseases and drug interactions;
- users, companies, stores and window/control permissions.

**Confidence:**

- **High** for the presence of these modules: each has libraries, screens, menus and tables.
- **Medium** for the sector label. The data model contains both **pharmacy/medical** signals
  (`itm_scientific_name_l1/l2`, `itm_din_num`, `diseases`, `drug_interaction_item`, `medical_ins_tree`)
  and **apparel/retail** signals (`item_color`, `item_size`, `item_season`, `item_model`,
  `item_gender`). The shipped folder `future Elshamy\future25` and the `fashion.exe` launcher suggest
  a fashion/retail installation, while menu strings contain `pharmacy`. Treat the sector as
  **installation-specific** and confirm it. Do not hard-code either vertical into the core model.

The product brand appears as `Future 2010` / `Future 25` and `B-CONNECT` in stored strings. `FMG` is
the vendor prefix (`fmg.ini`, `fmgances.pbd`, `fmgfuncs.pbd`).

---

## 2. Domain map (bounded contexts)

Table counts come from `data/domain_table_groups.csv`. Groups overlap in business meaning; the counts
are a navigation aid, not a partition of the schema.

| Context | Business responsibility | Tables (examples) | Count |
|---|---|---|---:|
| **Organisation** | Company, branch, store, module licensing, fiscal calendar | `company`, `branches`, `stores`, `company_stores`, `modules`, `company_modules`, `licenses_modules` | 11 |
| **Identity & access** | Application users, company/store assignment, window/control permissions | `security_users`, `security_info`, `security_template`, `security_groupings`, `user_company`, `user_company_store`, `sysuserperm` | 7 |
| **Product & pricing** | Item master, company/store overlays, groups, units, prices, discounts | `item_master`, `item_company`, `item_store_company`, `item_groups`, `item_unit`, `item_company_price`, `item_company_customer_price` | 39 |
| **Inventory** | Issues, receipts, returns, transfers, adjustments, balances, expiry | `issue_trans_*`, `balance_*`, `system_balance`, `item_store_company`, `item_store_company_expiry` | 23 |
| **Purchasing** | Requisition, RFQ, quotation, PO, goods receipt, vendor return, B2B | `requisition_*`, `request_for_quotation`, `vendor_quotation*`, `purchase_order_*`, `ratr_transaction_*`, `vendor_b2b` | 14 |
| **Sales** | Sales orders, issue/invoice, returns, promotions, customer pricing | `sales_order_*`, `promotion_*`, `claim_*`, `issue_trans_*` | 13 |
| **Finance** | Chart of accounts, company chart, cost centres, journals, balances, integration rules | `account_chart_tree`, `company_chart_of_account`, `gl_*`, `company_cost_centers`, `equation_setup*` | 28 |
| **Fixed assets** | Asset register, classes, transactions, depreciation | `fa_asset_card`, `fa_asset_class`, `fa_asset_setup`, `fa_asset_trans_*`, `fa_dep_journal_voucher_detail` | 7 |
| **Payroll / HR** | Employees, attendance, time, allowances/deductions, salary, payslips | `employee`, `emp_*`, `attendance_sheet`, `salary_transaction_*`, `payslip_*`, `shifts*` | 31 |
| **Reference data** | Currencies, characteristics, choices, industries, diseases, medical, drug data | `cur_*`, `characteristic_*`, `choice_*`, `diseases`, `medical_ins_tree`, `drug_interaction_item` | 18 |
| **Reporting** | Report windows and print framework, not a separate database context | `w_*_report*`, `w_print*`, `report_catalog.csv` | 230+ |

**107 of 315 tables** did not match a module keyword in the grouping script. That is expected in a
legacy ERP (helpers, temp tables, cross-cutting tables, vendor tables). It is also a warning: a
table-by-table migration will expose many one-off tables that need an owner.

---

## 3. Organisation and tenancy

### 3.1 Company is the tenant

`company` is the top-level business entity:

- `com_code` (PK, `char(3)`), names in two languages (`com_name_l1`, `com_name_l2`),
  trade name, chairman, address, phones, tax/commercial identifiers;
- `cur_code`, `cna_code` (nature), `cty_code` (type), `com_holding_code` (group);
- fiscal calendar: `com_fiscal_year_start`, `com_fiscal_start_1..12`, `com_fiscal_end_1..12`,
  `current_fiscal_year`, `current_month`, `last_closed_year`;
- `holding`, `matrix` flags.

`com_code` appears in **201 of 315 tables**. This is the strongest structural signal in the schema:
almost everything is company-scoped. The target must carry a company context through every request
and enforce isolation at the data layer.

### 3.2 Branch and store

- `branches` and `stores` (`sto_code` PK) describe physical locations.
- `company_stores` links company and store, with accounting links (`chrt_serial`, `ccc_cost_serial`,
  `safe_chrt_serial`) and purchasing flags (`cst_main_purchase`).
- `store_types` classifies stores.
- `company_stores_serials` and `store_date_serial` provide store-scoped numbering.
- `user_company_store` grants a user access to a store.

`sto_code` appears in **55 tables**. Inventory, issues, receipts and transfers are store-scoped.

### 3.3 Modules and licensing

- `modules` is the module catalogue: `mod_module_id`, names in two languages, `mod_code`.
- `company_modules` records `installed` and `integerated` per company.
- `licenses_modules` records licensed volume, station, activation.
- `module_transactions` maps module + transaction type 1/2 to a table/column (`ts_table_name`,
  `tcs_column_name`) — a metadata-driven transaction registry.
- `module_language`, `module_lang_tran_type_1/2` provide translated module and transaction names.

**Inference, high confidence.** The application is metadata-driven for modules and transaction types.
The target should keep a **module/transaction-type registry** rather than hard-coding every document
type in C#.

### 3.4 Cost centres and organisation hierarchy

- `company_cost_centers` (company, cost centre code, names, cash-in/out flags).
- `company_cost_centers_org` maps a 6-level cost-centre tree to a 6-level organisation tree.
- `employee` carries `org_code_l1..l6` and `ccc_cost_serial`.

Six-level hierarchies recur (`item_groups`, `account_chart_tree`, `company_cost_centers_org`,
`time_sheet_transaction`). The target should use a generic hierarchy table or a closure table, not six
columns per entity.

---

## 4. Product and pricing model

### 4.1 Three-layer item model

This is the central design pattern of the domain:

| Layer | Table | Key | Purpose |
|---|---|---|---|
| Global item | `item_master` | `itm_serial` | Identity, names, scientific name, group, type, nature, model, category, season, units, tax, limits, flags |
| Company item | `item_company` | `itm_serial`, `com_code` | Company-specific prices, costs, limits, tax, GL account, status |
| Store item | `item_store_company` | `sto_code`, `itm_serial`, `com_code` | Store balances, min/max, reorder, location, expiry, discounts, last issue/receipt |

`item_store_company_expiry` adds lot/expiry quantity per `(com_code, sto_code, itm_serial, exp_date)`.

**Target recommendation:** model `Product` (global), `ProductCompany` (company overlay) and
`ProductStore` (store overlay) explicitly. Do not flatten them into one table: the legacy allows the
same item to behave differently by company and store. Preserve `itm_serial` as the external product
ID.

### 4.2 Item attributes

`item_master` shows the domain breadth:

- identity: `itm_code`, `itm_code1..30` (legacy alternate codes), `itm_name_l1/l2`,
  `itm_scientific_name_l1/l2`, `itm_din_num`;
- classification: `itg_code_l1..l6` (6-level group), `itt_code` (type), `itn_code` (nature),
  `imo_code` (model), `itc_code` (category), `its_code` (season), `itu_*` (units);
- units: purchase, stored, small/medium/large issue, plus conversion factors
  (`item_units_conversion`);
- tax: purchase/sales/other/custom percentages and amounts;
- inventory policy: min/max, safety stock, reorder point, optimum purchase quantity, average
  consumption day/month/year, count cycle, lead times;
- commercial: last purchase price, last sales price, average cost, discounts 1/2/3, added profit,
  cash discount;
- flags: alternate, replacement, expiry, inspection, planning, cancel;
- `itm_password` and `chrt_serial` (GL link);
- `itm_pic` (picture?) and `menue_tab_code` (UI hint).

Some fields are clearly installation-specific or unused. Do not assume every column is live.

### 4.3 Units and conversion

- `item_unit` (`itu_code`, names, remarks).
- `item_units_conversion` (`itu_base_code`, `itu_conversion_code`, `iuc_factor`).
- `item_master` carries `itu_purchase_code`, `itu_stored_code`, `itu_small_issue_code`,
  `itu_medium_issue_code`, `itu_large_issue_code` and three issue factors
  (`itm_issue_factor_large_to_medium`, `itm_issue_factor_medium_to_small`,
  `itm_issue_factor_pur_to_small`).

Rules evidenced by messages:

- `"Large to Medium factor must be entered first"`
- `"Medium to Small factor must be entered first"`
- `"The transfer factor from purchase to small unit must equal the transfer factor from medium to small unit"`
- `"Units & factors can be modified only from maintenance"`

**Inference, high confidence.** Quantity is stored in a base unit and converted for purchase/issue.
The target needs a unit-conversion value object and must reject inconsistent factor chains.

### 4.4 Pricing and discounts

Price tables:

- `item_company_price`, `item_company_customer_price`, `item_company_vendor_price`,
  `item_store_company` (store price/discount), `group_customer_price`,
  `cur_facility_item_discount`, `cur_facility_group_discount`.

Promotion tables:

- `promotion_header` (`pro_serial`, `com_code`, `sto_code`, `prt_code`, start/end date and time,
  `type_flag`, `update_flag`);
- `promotion_items_detail` (`itm_serial`, `discount_value`, `discount_percent`,
  `qty_discount_limit`, `value_discount_limit`);
- `promotion_groub_detail` [sic] for group-level promotions.

**Inference, medium confidence.** Promotions are time-boxed, store-scoped, and can apply to items or
groups with quantity/value limits. The exact stacking order (item discount, group discount, document
discount, promotion) is **Unknown** and must be tested.

---

## 5. Inventory model

### 5.1 Movement documents

| Concept | Table | Key fields |
|---|---|---|
| Issue / sales invoice | `issue_trans_header`, `issue_transaction_items` | company, store, trans type 1/2, `trans_no`, customer, invoice no, totals, `iss_post_flag` |
| Issue return | `issue_trans_header` return columns, `balance_ret_issue` | return type/number, fiscal year |
| Goods receipt | `ratr_transaction_header`, `ratr_transaction_items` | vendor, PO link, received/returned qty, expiry, `ratr_post_flag` |
| Transfer | `balance_transf_out`, `balance_transf_in`, `reference_for_transfer_between_branches` | source/destination store, received flag |
| Adjustment | `balance_adjustment` | item, store, qty/value adjustment |
| Opening balance | `item_store_open_bal`, `item_store_open_bal_detail`, `open_bal_item_company` | posted flag |
| Stock count / shortage | `item_chek_qty`, `item_lacks`, `item_lacks_local` | received flag |

### 5.2 Balance layers

The legacy keeps three layers:

1. **Current store balance** — `item_store_company.isc_current_balance`,
   `isc_open_balance`, `isc_allocated_from_balance`, `isc_allocated_out_balance`,
   `isc_balance_0..12`, `isc_po`, `isc_recived`.
2. **Monthly buckets** — `balance_issue`, `balance_recieve`, `balance_ret_issue`,
   `balance_ret_rec`, `balance_transf_in`, `balance_transf_out`, `balance_adjustment`.
3. **Aggregate** — `system_balance` keyed by module, transaction type 1/2, company, fiscal year,
   store, month, item/customer/vendor, with `st_qty`, `st_sales_value`, `st_cost_value`,
   `st_open_balance`, `st_balance_1..10`, debit/credit cash and notes.

**Domain warning:** three mutable balance layers can drift. The target should use an immutable
**StockMovement** ledger as the source of truth and derive balances (or maintain one rebuildable
read model). If the migration copies all three layers as independent truth, reconciliation will be
permanently fragile.

### 5.3 Expiry and lots

- `item_store_company_expiry` (`com_code`, `sto_code`, `itm_serial`, `exp_date`, `exp_qty`).
- `issue_transaction_items.expiry_date`, `ratr_transaction_items.expiration_date`.
- `item_master.itm_expiry_date_flag`, `itc_expiry_date_flag`.

Rules: `"Expiry date must be entered."`, `"Expiry Date must be greater than today."`,
`"This expiry date has been entered before"`, `"All expiry dates have been expired."`,
`"The day of the expiry must be 1, chnage the middle part of the date"`.

### 5.4 Stock policy

- min/max, safety stock, reorder point, optimum purchase quantity on item/company/store;
- `item_type.stockable_item` distinguishes stockable from service items;
- messages: `"Item can not be changed from stockable to non stockable in case it has a balance"`,
  `"This service is not allowed to purchase"`, `"This service is not allowed to transfere"`.

**Unknown:** costing method. The schema has `item_master.itm_avr_cost`,
`item_company.itc_avr_cost`, `issue_transaction_items.average_cost`,
`itm_last_purchage_unit_price`, `ratr_last_pur_price` and purchase history. This
suggests moving average or last-cost, but the actual valuation method is not proven.

---

## 6. Purchasing model

### 6.1 Document chain

| Stage | Table | Notes |
|---|---|---|
| Requisition | `requisition_header`, `requisition_items` | Internal request, received quantity/date |
| RFQ | `request_for_quotation`, `item_rfq` | Vendor request; answer date after RFQ date |
| Quotation | `vendor_quotation`, `vendor_quotation_items` | Vendor prices |
| Purchase order | `purchase_order_header`, `purchase_order_items`, `purchase_order_store_items` | Totals, transport, tax, expenses, payment type, delivery, B2B flags |
| PO send | `purchase_order_send` | Export/send tracking |
| Receipt | `ratr_transaction_header`, `ratr_transaction_items`, `ratr_transaction_header_po` | Vendor, PO link, received qty, expiry, invoice |
| Vendor return | `w_header_lines_ven_return*` (no dedicated `vendor_return` table found) | Return quantity |
| Vendor B2B | `vendor_b2b`, `b2b_settings` | Vendor-specific B2B settings |

### 6.2 PO status

`purchase_order_header` carries `po_document_type`, `po_received_flag`, `po_posting_date`,
`b2b_flag`, `po_web_flag`, `po_items_have_stok`, `po_new_items`, `po_quota_flag`, `po_prom_flag`.
`purchase_order_items` carries `poi_status`, `poi_recived`, `poi_recived_qty`,
`poi_b2b_sent`, `poi_bonus_flag`, `poi_other_bouns`.

**Inference, medium confidence.** PO status progresses through new/partial/received/closed/cancelled.
Stored messages confirm status transitions exist:

- `"You can not change The status from any status to New"`
- `"You can not change The status to Cancel"`
- `"You can not change The status to Partial"`
- `"You can not change The status to Manual closing"`
- `"You can not change The status to Automatic closing"`

Exact state machine is **Unknown**.

---

## 7. Sales model

### 7.1 Sales order

`sales_order_header` (`so_serial`, `so_fiscal_year`, customer, type, date, document no, delivery
store, total, `so_items_status`, `so_web_status`, `so_total_issue`, `so_total_return`) and
`sales_order_items` (`so_item_serial`, item, qty, price, delivery/actual store, `waiting_flag`,
`so_received_qty`, `so_return_qty`, `item_status`).

`sales_order_followup` tracks follow-up. `orders_header_tabel` [sic], `orders_quantity_table`,
`cst_job_order_header/detail` suggest additional order/job-order routes.

### 7.2 Issue/invoice

`issue_trans_header` is the sales invoice and stock issue:

- customer `cus_serial`, salesman `sal_serial`, store `sto_code`, currency/rate;
- invoice no, dates, delivery date, job order;
- totals: document value, discount, sales tax, other cost, net/gross, returns, contract discount,
  coupon values, paid amount;
- payment: credit card no/expiry, `amount_paied`, cash/coupon;
- posting: `iss_post_flag`, `iss_posting_date`;
- links: return type/number, fiscal year, original issue/return numbers.

The same table also supports returns and contract sales (`iss_contract_flag`,
`total_replace_*`, `ih_cont_total_cus`).

### 7.3 Promotions, discounts and customer pricing

See §4.4. Additional sales-specific tables:

- `cur_facility_table`, `cur_facility_group_discount`, `cur_facility_item_discount` —
  customer facilities/limits and discounts;
- `customer_item_group_discount`, `group_customer_price` — group/customer price agreements;
- `sales_tax_transaction` — tax detail;
- `item_purchase_hist` — purchase history used for pricing/analysis.

**Domain warning:** "facility" in this schema is not only a credit facility; it also carries discount
limits (`cur_facility_*_discount`). Confirm the business meaning before renaming it.

---

## 8. Finance and accounting model

### 8.1 Chart of accounts

- `chart_of_accounts` — account catalogue.
- `account_chart_tree` — 6-level tree (`tree_code_l1..l6`, parent codes, names, `used_flag`).
- `company_chart_of_account` — company-specific account (`chrt_serial`), type, nature, cash/bank/
  overdraft flags, financial statement line 1/2, cost centre link, currency, `used_flag`.
- `company_cost_centers`, `company_cost_centers_org` — cost centre and organisation mapping.
- `account_autogenerator_case` — rules for automatic account generation
  (`com_code`, module, transaction type 1/2, `gia_serial`).

### 8.2 Journal

- `gl_journal_voucher_header` — company, fiscal year, transaction type 1/2, document serial,
  previous/next links, currency/rate, dates, portfolio, totals, posting date, source module/trans,
  vendor/customer.
- `gl_journal_voucher_detail` — line serial, debit/credit account, flags, amounts, cost centre,
  paper details (type, in/out, serial, number, issue/due date), notes.
- `gl_balance_sheet_calc`, `gl_balance_sheet_setup`, `gl_balance_sheet_setup_detail`,
  `gl_cost_center_detail`, `gl_cost_center_summery`, `gl_budget`, `gl_bank_detail_summary`.

### 8.3 Integration rules

`equation_setup` and `equation_setup_journal` define, per company/module/transaction type, an
`equation_type`, `equation_expression` (up to 1000 chars), display name and calculation type, linked
to `gl_integeration_accounts` (`gia_serial`). `module_transactions_gl_account` maps module
transactions to GL accounts.

**Inference, high confidence.** Accounting postings are **rule-driven**, not hard-coded per screen.
The target should implement a posting-rule engine with versioned rules and an audit of which rule
produced which journal line. This is one of the highest-risk areas for parity.

### 8.4 Period close

`company.current_fiscal_year`, `current_month`, `last_closed_year`, plus 12 fiscal start/end columns.
`system_balance` has month/year. Messages confirm hard period locks. The target needs an explicit
**accounting period** aggregate with open/closed states and a close checklist.

---

## 9. Fixed assets

- `fa_asset_class` — class, depreciation setup.
- `fa_asset_card` — asset identity, class, vendor, cost, dates, serial, location, GL accounts.
- `fa_asset_setup` — depreciation setup, `dep_post_flag`.
- `fa_asset_trans_header/detail` — acquisition, addition, adjustment, expense, return, disposal.
- `fa_asset_serials` — asset serials.
- `fa_dep_journal_voucher_detail` — depreciation journal lines.

**Inference, medium confidence.** Asset lifecycle: class -> card -> acquisition/addition -> expense/
adjustment -> depreciation -> disposal/return. Depreciation is posted to GL and becomes immutable.
Formulas are Unknown.

---

## 10. Payroll and HR

- `employee` — company, employee code, names, cost centre, social/national/job codes, insurance,
  birth/hire/resignation dates, 6-level organisation, currency, salary, contract, address, education.
- `emp_all_ded`, `emp_all_ded_edit_value`, `allowan_deduction`, `allowan_deduc_group` — allowances
  and deductions.
- `emp_benefits`, `emp_banks`, `emp_holiday_balance`, `emp_holiday_ob`, `emp_working_calender`.
- `attendance_sheet`, `time_sheet_transaction`, `shifts`, `shifts_money`, `shift_report`.
- `salary_transaction_header/detail` — monthly salary transaction.
- `payslip_monthly`, `pay_slip_calc`, `payslip_sheet_setup`, `payslip_report_temp_table`.
- `payroll_jv_acc_header_setup`, `payroll_jv_acc_lines_setup` — payroll-to-GL mapping.

**Inference, medium confidence.** Payroll is a monthly batch: employee setup -> attendance/time ->
salary transaction -> payslip calculation -> payslip print/payment -> GL journal -> month close.
Formulas, tax/insurance rules and rounding are Unknown.

---

## 11. Claims and medical

### 11.1 Customer claims

- `claim_header` (`com_code`, `ch_year`, `ch_serial`, `ch_month`, customer, facility, invoice/return
  counts, total/paid/returns, `ch_method_percent`).
- `claim_detail` (`com_code`, `ch_year`, `ch_serial`, store, transaction type 1/2, `trans_no`,
  fiscal year, date, item count, return link, net amount, `cd_total amount paid` [sic]).
- `claim_print_followup`, `prepare_claim`, `organize_prepare_claim`, `financial_claim_setup`.

The structure suggests a **monthly customer claim/rebate** calculated from posted invoices and
returns, with a percentage method. The exact business purpose is **Unknown**; confirm whether it is a
rebate, damage claim, or insurer claim.

### 11.2 Medical / pharmacy

- `diseases`, `cus_diseases`, `medical_ins_tree`, `emp_medical_ins`, `com_medical_ins`.
- `drug_interaction_item`, `food_drug_interaction`.
- `item_master.itm_scientific_name_l1/l2`, `itm_din_num`.

These support pharmacy checks (drug/food interaction, medical insurance, customer disease history).
The check points are **Unknown**; do not assume prescription validation without evidence.

---

## 12. Identity and access

- `security_users`: `user_code` (PK, `char(8)`), `user_name`, `user_status`, `user_type`,
  `pass_word char(15)`, `lang`.
- `security_info`: `(user_code, com_code, window, control, status)` — page/control permission.
- `security_template`: `(window, control, object_type, description1/2)` — permission catalogue.
- `security_groupings`: `(user_code, sec_user_code)` — user grouping.
- `user_company`, `user_company_store`: company/store access.
- `sysuserperm`: additional permission table.

**Critical evidence:** the application password is `security_users.pass_word`, a 15-character column.
This is consistent with the earlier finding that `sp5` with the supplied password is rejected by SQL Anywhere: it is an
**application** login, not a database login. The target must migrate application users and password
hashes/values carefully (and should re-hash, not carry plaintext).

---

## 13. Cross-cutting semantics

| Concern | Observed pattern | Target consequence |
|---|---|---|
| Tenant | `com_code` in 201/315 tables | Company ID on every aggregate and query filter |
| Store | `sto_code` in 55 tables | Store ID on inventory/sales/purchasing |
| Fiscal year | `fisical_year` [sic] 7, `fiscal_year` 6, company current/last closed | Period aggregate, not a string column |
| Money | 555 columns matching amount/value/price/cost/total/balance/discount/tax; `numeric(15,5)`, `numeric(20,5)` | `decimal(19,5)` or `numeric(15,5)`; never `float` |
| Currency | 22 `cur_code`; `exchange_rate` in 4 tables | Currency + rate snapshot on documents |
| Audit | `sec_insert_*` 237 tables, `sec_update_*` 227 | Interceptor/temporal audit |
| Soft state | `used_flag` 11, `satus_flag` 4, `status_flag` 3, `*_cancel`, `*_closed` | Explicit status enums, not ad-hoc chars |
| Keys | 296 tables with PK, 19 without; 73 single-column, 49 two-column, 59 three-column, 34 four, 18 five, 26 six, 23 seven, 9 eight, 4 nine, 1 thirteen | Surrogate PK + unique business key; preserve composite uniqueness |
| Serials | 6 serial tables | Transactional sequence per scope |
| Audit trail of posting | 30 flags/date columns in 22 tables | Immutable posting records and status history |
| Language | `_arb`/`_eng` names, `module_language`, `system_messages` | Resource-based localization |

### 13.1 Composite keys are business keys

The widest keys are real:

- `company_cost_centers_org`: company + 6 cost-centre levels + 6 organisation levels (13 columns).
- `system_balance`: module + trans type 1/2 + company + fiscal year + code serial + month + store.
- `claim_detail`: company + claim year + claim serial + store + trans type 1/2 + trans no + fiscal year.
- `gl_journal_voucher_header`: company + fiscal year + trans type 1/2 + document serial.

The target should keep these as **unique constraints** but use a single surrogate `id` for references.
Do not carry 13-column foreign keys into the application model.

### 13.2 Generic and variant tables

Many tables are variants of the same concept:

- `balance_issue`, `balance_issue1`, `balance_issue_rm`;
- `purchase_order_header`, `..._temp`;
- `item_lacks`, `item_lacks_local`;
- `issue_trans_header`, `issue_trans_header_ext`;
- `payslip_monthly`, `payslip_monthly_copy`, `payslip_report_temp_table`;
- `mtacc 2`, `mtaccold`, `future_25 old`.

Some are legacy copies, some are staging/temp, some are real variants. **Do not migrate them all as
separate domain concepts.** Classify each as: live entity, read model, staging, obsolete. This needs
SME and runtime evidence.

---

## 14. Business rules evidenced by stored messages

These are literal strings recovered from the libraries. They are the best available substitute for
the missing P-code and should become acceptance tests. Wording is preserved, including spelling
errors.

### 14.1 Period, posting and immutability

| Rule | Evidence (library) |
|---|---|
| Posting date must be in an open fiscal year | `"The posting date must be within an opend fisical year"` (`acc_t1.pbd`) |
| Closed year rejects transactions | `"After the closing of the year you can not be able to make any trans. in it"` (`acc_r1.pbd`) |
| Previous year must be closed first | `"You must close the Previous year"` (`acc_r1.pbd`) |
| Month cannot be reopened | `"The Month Can Not Be Reopened"` (`pay_t2.pbd`) |
| Posted records cannot be modified | `"Can not modify, because you have posted before"` (`sal_s3.pbd`) |
| Posted accounts cannot be modified | `"You can not modify anything , Accounts has been posted"` (`inv_t5.pbd`) |
| Line cannot be deleted after recording | `"This line can not be deleted becasue it is already recorded in the system"` (`fmgances.pbd`) |

### 14.2 Accounting

| Rule | Evidence |
|---|---|
| Debit and credit must balance | `"Both Debit & Credit sides must be equal"` (`acc_s2.pbd`) |
| Debit and credit accounts must differ | `"The debit and credit accounts can not be the same"` (`acc_t1.pbd`) |
| Line debit = line credit | `"The debit and credit amounts must be the same in the same line"` (`acc_t1.pbd`) |
| Document amount = line total | `"The document amount must equal to the total lines amount"` (`acc_t1.pbd`) |
| Account currency = document currency | `"The currency of the account must be the currency of the document"` (`acc_t1.pbd`) |
| Cost centre required | `"You must choose a cost center"` (`acc_s1.pbd`) |
| Integration accounts required | `"The system cannot retrieve the integeration accounts required for validation"` (`acc_t3.pbd`) |
| Account must belong to chart parent | `"This Chart account dos not belong to the required chart tree parent"` (`acc_t1.pbd`) |

### 14.3 Inventory

| Rule | Evidence |
|---|---|
| Expiry required / valid | `"Expiry date must be entered."` (`inv_t5.pbd`), `"Expiry Date must be greater than today."` (`inv_t1.pbd`) |
| Expired item rejected | `"This item is expired"` (`inv_t2.pbd`) |
| Price cannot be below cost | `"Not allowed to save with Item price is less than item cost"` (`inv_t2.pbd`) |
| Discount cannot exceed value | `"Discount on document must not be exceed document value."` (`inv_t1.pbd`) |
| Store/location restriction | `"Working on this store is only allowed in its location"` (`inv_t1.pbd`) |
| Stockable change blocked with balance | `"Item can not be changed from stockable to non stockable in case it has a balance"` (`inv_s2.pbd`) |
| Duplicate item in line | `"This Item already exist before in line No."` (`inv_t1.pbd`) |
| Unit factors consistent | `"The transfer factor from purchase to small unit must equal the transfer factor from medium to small unit"` (`inv_s2.pbd`) |

### 14.4 Sales and customers

| Rule | Evidence |
|---|---|
| Credit limit | `"You can not exceed Credit limit"` (`inv_t2.pbd`) |
| Promotion period valid | `"Invalid promotion period"` (`sal_s2.pbd`) |
| Discount limit required | `"Discount Limit must be entered for Quantity or Value for this item"` (`sal_s2.pbd`) |
| Duplicate order | `"The order is duplicate"` (`sal_t1.pbd`) |
| Customer/vendor conflict | `"This Customer has been choosen before for vendor"` (`pur_s1.pbd`), `"This Vendor has been choosen before for customer"` (`sal_s3.pbd`) |
| Customer must have GL account | `"First you must put G.L. account number  for all Customers"` (`sal_s3.pbd`) |

### 14.5 Purchasing

| Rule | Evidence |
|---|---|
| Vendor required | `"Vendor must be selected first"` (`pur_t1.pbd`) |
| Store required | `"Store must be selected first"` (`pur_t1.pbd`) |
| Duplicate PO/requisition/RFQ | `"Document code is duplicate"` (`pur_t1.pbd`), `"Purchase Requisition is duplicate"` (`pur_t1.pbd`), `"RFQ is duplicate"` (`pur_t1.pbd`) |
| Quantity > 0 | `"Quantity must be greater than 0"` (`pur_t1.pbd`) |
| Quantity limits | `"Ordered quantity exceeds maximum level - previous orders"`, `"Ordered quantity exceeds The Quta Qty."` (`pur_t1.pbd`) |
| B2B integer qty | `"Not Allowed To Enter Non Integer Qty's In B2B P.O's"` (`pur_t1.pbd`) |
| B2B preview only | `"P.O's can be exported ONLY in PREVIEW mode"` (`inv_t2.pbd`) |
| Only credit bills exported | `"Only Credit Bills can be Exported"` (`inv_t2.pbd`) |
| Vendor B2B permission | `"This vendor is not allowed to work with B2B"` (`pur_t1.pbd`) |
| RFQ answer date | `"Answer date must be after RFQ Date"` (`pur_t1.pbd`) |

### 14.6 Fixed assets

| Rule | Evidence |
|---|---|
| Class required | `"Asset Class must be selected First"` (`fas_s1.pbd`) |
| Open-balance asset restrictions | `"Asset is in Open Balance Mode , Not allowed to Purchase"` (`fas_t1.pbd`) |
| Depreciation percentage > 0 | `"Depression % must be greater than 0"` (`fas_s1.pbd`) |
| Posted depreciation immutable | `"Depression Already Posted , Edit Not Allowed"` (`fas_s1.pbd`) |
| Asset in use cannot be deleted/updated | `"This Asset is already used , Can't deleted"` / `"This Asset is already used , Can't updated"` (`fas_s1.pbd`) |

### 14.7 Payroll

| Rule | Evidence |
|---|---|
| Month closed | `"This Month Has Been Closed"` (`pay_t1.pbd`) |
| Vacation balance | `"Emp. Exceeding Vacation Balance"` (`pay_r1.pbd`) |
| Date order | `"Date from must be smaller than date to"` (`pay_g1.pbd`) |
| Payslip order | `"The Payslip Calculation Must Be After"` (`pay_t2.pbd`, truncated) |

### 14.8 Security

| Rule | Evidence |
|---|---|
| Company access | `"This user is not allowed to logon to the current company"` (`mtsal.pbd`) |
| Window access | `"This user is not allowed to use this window"` (`mtsal.pbd`) |
| Save/print/post denied | `"You are not allowed to save the data"` (`fas_g3.pbd`), `"You are not allowed to print the data"` (`fas_s1.pbd`), `"You are not allowed to post the data"` (`fas_s1.pbd`) |

---

## 15. Domain glossary

| Term | Meaning in this system | Evidence |
|---|---|---|
| **Company** | Top-level tenant and legal entity | `company`, `com_code` in 201 tables |
| **Store** | Stock location under a company | `stores`, `company_stores`, `sto_code` |
| **Branch** | Organisational location above/alongside stores | `branches`, `br_serial` |
| **Item** | Product/service master | `item_master`, `itm_serial` |
| **Item company** | Company-specific item overrides | `item_company` |
| **Item store** | Store-specific item balance/policy | `item_store_company` |
| **Issue** | Stock issue and sales invoice transaction | `issue_trans_header`, `issue_transaction_items` |
| **Receive (ratr)** | Goods receipt, usually against a PO | `ratr_transaction_header/items` |
| **Balance** | Monthly/current stock or value aggregate | `balance_*`, `system_balance` |
| **Serial** | Document/asset number counter | `serials`, `company_serials` |
| **Posting** | Making a document final and accounting-effective | `*_post_flag`, `*_posting_date` |
| **Paper** | Cheque/note/bill instrument | `paper_type`, `paper_in_out`, `paper_serial` |
| **Facility** | Customer limit/discount arrangement | `cur_facility_*` |
| **Claim** | Monthly customer claim/rebate | `claim_header/detail` |
| **Promotion** | Time-boxed item/group discount | `promotion_header/items_detail` |
| **Allowance / deduction** | Payroll earning/deduction component | `allowan_deduction`, `emp_all_ded` |
| **Equation** | Accounting integration rule | `equation_setup` |
| **Chart** | Chart of accounts | `chart_of_accounts`, `account_chart_tree` |
| **Cost centre** | Accounting/analytics dimension | `company_cost_centers` |
| **Fiscal year** | Accounting period year, often `char(11)` | `fisical_year`, `fiscal_year` |
| **Shift** | Cashier/cash session | `shifts`, `shifts_money` |
| **B2B** | Vendor purchase-order exchange | `vendor_b2b`, `b2b_settings`, `*_b2b_flag` |

---

## 16. Legacy naming and data-quality hazards

These are observed in the schema and must be handled by an explicit mapping layer. Do not let them
leak into the target domain model.

| Hazard | Examples | Consequence |
|---|---|---|
| Misspellings | `fisical_year`, `recieve`, `satus_flag`, `depriciation`, `comapny`, `purchage`, `choosen`, `penality`, `sikness`, `allown`, `groub`, `tabel` | Auto-generated classes would be ugly and error-prone |
| Spaces in identifiers | `claim_detail."cd_total amount paid"` | Quoting required in SQL; invalid C# identifier |
| Duplicate/legacy tables | `_1`, `_2`, `_old`, `_temp`, `_copy`, `_ext`, `_rm` | Need live/obsolete classification |
| Generic columns | `issue_types.x1..x5`, `st_balance_1..10`, `itm_code1..30` | Meaning is not self-describing |
| Mixed key styles | `char(3)` company, `double` serials, `numeric` years, composite PKs | Type and key normalization needed |
| No primary key | 19 tables, including `pbcatcol`, `pbcatedt`, `current_settings`, `trans_details` | Deduplication/identity strategy needed |
| Advisory relationships | 473 FKs but values/flags often act as soft links | Application-level integrity still required |
| Denormalized balances | `item_store_company`, `balance_*`, `system_balance` | Rebuild/verify strategy needed |
| Stored credentials | `security_users.pass_word char(15)` | Re-hash on migration; never log |
| Mixed date types | `date`, `timestamp`, `char(11)` fiscal year | Normalize to `date` + `Period` |

**Counts:** 315 tables, 4,997 columns, 296 with PK, 19 without, 473 FKs, 104 tables in FK cycles,
1,641 `char`, 1,028 `varchar`, 993 `numeric`, 604 `timestamp`, 418 `double`, 151 `integer`.

---

## 17. Recommended target domain model

Do **not** mirror 315 tables as 315 entities. Use bounded contexts and aggregates:

| Bounded context | Aggregate roots | Key value objects / children |
|---|---|---|
| Organisation | `Company`, `Store`, `Branch` | `FiscalCalendar`, `Address`, `ModuleSubscription` |
| Identity | `User`, `Role`, `Permission` | `CompanyAccess`, `StoreAccess`, `WindowPermission` |
| Product | `Product` | `ProductCompany`, `ProductStore`, `Unit`, `UnitConversion`, `TaxProfile`, `ProductGroup` |
| Pricing | `PriceList`, `Promotion` | `CustomerPrice`, `GroupDiscount`, `PromotionRule` |
| Inventory | `StockMovement` (ledger), `StockBalance` (read model) | `Lot`, `Expiry`, `Transfer`, `Adjustment` |
| Purchasing | `PurchaseOrder`, `GoodsReceipt`, `VendorReturn` | `PurchaseOrderLine`, `ReceiptLine`, `Vendor` |
| Sales | `SalesOrder`, `Invoice` (issue), `SalesReturn` | `InvoiceLine`, `Payment`, `Customer`, `Salesman` |
| Finance | `JournalVoucher`, `Account`, `Period` | `JournalLine`, `CostCentre`, `PostingRule` |
| Fixed assets | `Asset`, `DepreciationRun` | `AssetClass`, `AssetTransaction` |
| Payroll | `Employee`, `PayrollRun`, `Payslip` | `Attendance`, `Allowance`, `Deduction`, `Shift` |
| Claims | `Claim` | `ClaimLine`, `ClaimMethod` |
| Reporting | Read models / report definitions | Parameters, golden outputs |

### 17.1 Modelling rules

1. **Surrogate keys + business keys.** Add `id` (UUID/identity) and keep legacy codes as
   `legacy_*` unique columns.
2. **Company and store are explicit.** Put `company_id` and `store_id` on every scoped aggregate.
3. **Money is `numeric(19,5)`** (or `numeric(15,5)` where the legacy uses it) with an explicit
   currency and rate snapshot.
4. **Period is an aggregate.** Replace `fisical_year char(11)` with `Period`/`FiscalYear` and enforce
   open/closed in the domain.
5. **Posting is an operation, not a flag.** Emit an immutable posting record/event; derive status.
6. **Stock is a ledger.** Keep `StockMovement` append-only; derive `StockBalance`.
7. **Accounting is rule-driven.** Version `PostingRule` and record which rule generated each journal
   line.
8. **Localization is resources.** One page, `IStringLocalizer`, RTL support; no `_arb` pages.
9. **Legacy compatibility layer.** Keep a mapping table for legacy codes and a read-only legacy view
   during parallel run.

### 17.2 Suggested migration order

1. Organisation + identity + reference data (company, store, user, currency, units, groups).
2. Product + company/store overlays + opening balances.
3. Inventory ledger + issue/receive/transfer/adjustment.
4. Purchasing (requisition/PO/receipt/return).
5. Sales (order/invoice/return/promotion).
6. Finance (chart, journal, posting rules, period close).
7. Fixed assets.
8. Payroll.
9. Claims/medical.
10. Reporting and B2B integrations.

This order follows data dependency, not menu order.

---

## 18. Questions for the business owner (SME)

These cannot be answered from the artifacts. They determine the target model.

1. **Sector and scope:** Is this installation retail, wholesale, pharmacy, fashion, or a mix? Which
   modules are actually licensed and used?
2. **Build:** Which folder/build is deployed: `future_25`, `future_25 old`, `future_25-Special`, or
   `future Elshamy\future25`?
3. **Sales model:** Is a sales order mandatory before an invoice, or optional?
4. **Costing:** Average, FIFO, standard, or last purchase price? What is the legal valuation method?
5. **Negative stock:** Is it allowed? If yes, under which roles/stores?
6. **Pricing:** What is the order of discounts (item, group, customer, document, promotion)? Do they
   stack or replace?
7. **Tax:** Which taxes apply (sales tax, VAT, withholding)? Are prices tax-inclusive or exclusive?
8. **Multi-currency:** Which currencies, rate source, revaluation, and reporting currency?
9. **Period close:** Who closes, what is the checklist, are reopenings allowed?
10. **Approval:** Are purchase orders, payments, or journals approved? By whom?
11. **Numbering:** What formats are legally required? Are gaps allowed?
12. **Claims:** What is a claim: rebate, damage, insurer, or something else? How is it settled?
13. **Medical:** Are drug/food interaction checks and medical insurance actually used?
14. **B2B:** Which vendors, file format, schedule, and failure handling?
15. **Reports:** Which reports are legal/statutory, and which are operational? Which need byte-exact
    output?
16. **Localization:** Is Arabic mandatory at go-live? Any RTL/font requirements?
17. **Data retention:** How many years of history must be migrated and queryable?
18. **Users/roles:** What are the real roles and permission boundaries?
19. **Integrations:** Any POS, e-commerce, bank, insurer, or accounting integrations outside this app?
20. **Cutover:** Is a parallel run required? For how long?

---

## 19. Unknowns

| Unknown | Why it matters | Evidence gap |
|---|---|---|
| Exact sector/vertical per installation | Drives optional modules and terminology | Only names; confirm with owner |
| Costing and valuation method | Inventory and COGS parity | Fields exist, formula unknown |
| Tax calculation and rounding | Financial parity | Fields exist, rules unknown |
| Discount/promotion stacking | Price parity | Tables exist, order unknown |
| Posting rule expressions | GL parity | `equation_expression` values not extracted |
| Status code meanings | Workflow parity | Flags exist, values unknown |
| Approval workflow | Process completeness | No approval tables/names found |
| Claim business purpose and settlement | Billing parity | Structure only |
| Medical check points | Pharmacy parity | Tables only |
| Which modules are licensed/used | Scope | `company_modules` / `licenses_modules` data not available |
| Which tables are live vs obsolete | Migration scope | No row counts / usage data |
| Data volumes and growth | Performance and cutover | Requires DB credential |
| Report layouts | Report parity | Requires golden outputs |
| Arabic RTL details | UX parity | Requires screen captures |
| User roles in practice | Security parity | Requires `security_info` data and interviews |

---

## 20. Generated artifacts for this document

| File | Content |
|---|---|
| `data/domain_table_groups.csv` | Tables grouped by business context |
| `data/domain_key_columns.csv` | Recurring tenant/key/audit columns |
| `data/schema/schema.csv` | Full column catalogue |
| `data/schema/schema_tables.csv` | Table/PK/FK/index summary |
| `data/schema/schema_foreign_keys.csv` | 473 FK relationships |
| `data/business_rule_candidates.csv` | 487 rule-like strings with source library |
| `data/ui_text_candidates.csv` | 4,443 UI text candidates |
| `data/workflow_document_screens.csv` | Document-entry screens and inferred kind |
| `scripts/make_ui_workflow_catalogs.ps1` | Regenerates the grouping/key-column tables |
| `scripts/extract_ui_text.ps1` | Regenerates the text/rule candidates |

**Bottom line:** the domain *shape* is clear and coherent: company/store tenancy, a three-layer item
model, a header/lines transaction model, a rule-driven ledger, and strong posting/period controls.
The domain *semantics* — valuation, tax, discount stacking, posting formulas, status transitions and
the actual business purpose of claims/medical — remain Unknown and must be confirmed with the
business before the target model is frozen.
