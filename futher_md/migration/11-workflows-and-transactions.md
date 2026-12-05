# 11 - Workflows and transaction lifecycles

**Purpose.** Turn the screen inventory into **process knowledge**: what a user does, in what order,
what the system checks, what gets written, and what must match in the ASP.NET Core replacement.

**Evidence status.** Workflows are **reconstructed**, not traced. The sources are:

- window/menu names (`data/screen_catalog.csv`, `data/menu_catalog.csv`);
- the event catalogue (`data/event_catalog.csv`: 1,006 library-event rows, 5,142 occurrences);
- table and column names, keys and flags (`data/schema/`);
- literal UI messages extracted from the libraries (`data/business_rule_candidates.csv`);
- the command dispatch table in `fmgances.pbd`.

The P-code bodies are not decoded, so the **order of internal statements, exact validation
expressions and posting side effects are inferred**. Every flow below is a hypothesis to confirm with
users and with parity tests. Do not present these flows as an executed trace.

Related: `02-architecture.md` (command bus, save), `06-mapping-matrix.md` (save-path mapping),
`10-ui-screens-and-navigation.md` (screens), `12-business-domain-model.md` (entities and rules).

---

## 1. The universal window lifecycle

Almost every business window follows the same loop. This is the strongest behavioural pattern in the
artifact because the same event names recur across dozens of libraries.

| Step | Event / command | Libraries | Occurrences | Meaning |
|---|---|---:|---:|---|
| Open | `ue_preopen` / `ue_postopen` | 8 / 4 | 62 / 8 | Load context and permissions |
| Retrieve | `ue_retrieve` | 49 | 319 | Query the master record/list |
| Mode | `ue_mode` | 47 | 341 | Switch View / Edit / New |
| New | `ue_new` / `ue_new_line` | 49 / 34 | 342 / 184 | New header or new line |
| Edit | `ue_edit` | 40 | 272 | Enter edit mode |
| Choose | `ue_choice` | 50 | 380 | Open a lookup / selection dialog |
| Validate | `ue_validate` / `ue_validate_lines_maint` | 31 / 33 | 161 / 174 | Header and line validation |
| Pre-save | `ue_presave` | 46 | 332 | Last chance to mutate before write |
| Save | `ue_save` | 30 | 126 | Persist header + lines |
| Post-save | `ue_postsave` | 39 | 175 | Post-save side effects |
| Print | `ue_preprint` / `ue_print` | 27 / 28 | 130 / 153 | Parameter screen then output |
| Delete | `ue_predelete` / `ue_delete` / `ue_delete_line` | 19 / 21 / 36 | 79 / 73 / 170 | Delete with guards |
| Close | `ue_close` | 5 | 18 | Exit with dirty check |

### 1.1 The command bus

Menus and toolbars pass a **string command** to `ue_action`; the window dispatches it:

```
NEW          -> ue_new
EDIT         -> ue_edit
DELETE       -> ue_delete
SAVE         -> ue_save
SAVESILENT   -> save without the normal post-save UI
QUERY        -> query/retrieve path
CLEARQUERY   -> clear the query
RETRIEVE     -> ue_refresh_master
CHOICE       -> ue_choice
PRINT        -> ue_print / ue_preprint
```

**Target design:** one `IWindowCommand` abstraction with a handler per command, and a document page
that owns mode, dirty state, validation and save orchestration. Do not put save logic in each page.

### 1.2 The save pipeline

Observed order (inference from event names and stored messages):

```
command SAVE
  -> security check            (n_security / of_checksecuritystatus / security_info)
  -> mode check                (view/edit/new; reject if not editable)
  -> ue_validate               (header)
  -> ue_validate_lines_maint   (lines)
  -> ue_presave                (recalculate totals, defaults, derived fields)
  -> write header + lines      (DataWindow update / embedded SQL)
  -> serial / audit columns    (serials, company_serials, sec_*)
  -> ue_postsave               (posting, balances, downstream documents, refresh)
  -> result message            (success / specific failure)
```

Evidence for the gate and the hooks:

- `ue_presave` is far more common than `ue_save` (46 vs 30 libraries), so a lot of business logic runs
  before the write.
- `ue_postsave` appears in 39 libraries, so save has meaningful side effects beyond the row write.
- Stored messages: `"You are not allowed to save the data"`, `"You are not allowed to save the data
  without post"`, `"Cannot save changes, check dependencies"`, `"Saving has been done successfuly"`.
- Audit columns exist in 237 tables (`sec_insert_uid`, `sec_insert_date`) and 227 tables
  (`sec_update_uid`, `sec_update_date`).

### 1.3 Dirty state and concurrency

- `ue_check_changes` (3 libraries / 14 occurrences) and messages such as
  `"You must save first the current invoice before making a new one"`,
  `"You must save first the current invoice before retrieving another one"`.
- `"The data has been changed than the retrieved data"` indicates an optimistic concurrency check.
- `"The session is closed"` / `"The opened session must be closed first"` indicate a session or shift
  guard.

**Target:** explicit `IsDirty`, a navigation guard, and a row-version/`updated_at` concurrency check on
save. Return a conflict response, not a silent overwrite.

---

## 2. The document-entry pattern (header + lines)

`w_header_lines_*` is the core transaction pattern: **145 windows, 57 base documents**. The target can
implement one `DocumentPage<THeader,TLine>` and configure each document type.

### 2.1 Reconstructed sequence

1. **Context.** Choose company, store, fiscal year, currency and exchange rate.
   Evidence: `com_code` in 201 tables, `sto_code` in 55, `cur_code` in 22, `exchange_rate` in 4.
2. **Header.** Customer/vendor, document type, date, document number, remarks.
3. **Lines.** Add line (`ue_new_line`), choose item/account/asset (`ue_choice`), enter quantity, price,
   discount, tax, expiry, cost centre, remarks.
4. **Calculate.** Line and document totals, discounts, taxes, other costs.
5. **Validate.** Mandatory fields, duplicates, stock/credit/expiry/period rules.
6. **Save.** Header and lines in one unit; assign serial if new.
7. **Post.** Mark posted, write posting date, update balances/GL, lock the document.
8. **Print.** Parameter screen, preview, print/export.
9. **Follow-up.** Return, transfer, adjustment or downstream document.

### 2.2 Header/line data shape

The schema repeats the same shape:

| Document | Header table | Line table | Extra |
|---|---|---|---|
| Inventory issue / sales invoice | `issue_trans_header` | `issue_transaction_items` | `issue_trans_header_ext`, `issue_trans_items_ext` |
| Goods receipt / purchasing | `ratr_transaction_header` | `ratr_transaction_items` | `ratr_transaction_header_po`, `ratr_transaction_header_cost` |
| Purchase order | `purchase_order_header` | `purchase_order_items` | `purchase_order_store_items`, `purchase_order_send` |
| Sales order | `sales_order_header` | `sales_order_items` | `sales_order_followup` |
| Journal voucher | `gl_journal_voucher_header` | `gl_journal_voucher_detail` | - |
| Fixed asset transaction | `fa_asset_trans_header` | `fa_asset_trans_detail` | `fa_dep_journal_voucher_detail` |
| Salary transaction | `salary_transaction_header` | `salary_transaction_detail` | - |
| Claim | `claim_header` | `claim_detail` | `claim_print_followup` |

### 2.3 Numbering

Six tables carry serial state:

- `serials` (`table_name`, `last_serial`) — generic per-table counter.
- `company_serials` (`com_code`, `mod_module_id`, transaction type 1/2, `cos_fiscal_year`,
  `cos_serial`) — per company/module/type/year.
- `store_date_serial` and `store_date_serial_ext` — per store/date.
- `company_stores_serials`, `fa_asset_serials` — store and asset counters.

**Inference, high confidence.** New document numbers are allocated from a scoped counter
(company + module + transaction type + fiscal year, sometimes store/date). The target must allocate
numbers transactionally and preserve gaps/format expectations. Exact format is **Unknown** until
observed.

### 2.4 Posting and period locks

There are **30 posting/receipt/close columns across 22 tables**, including:

| Column | Table | Meaning |
|---|---|---|
| `iss_post_flag`, `iss_posting_date` | `issue_trans_header` | Sales/issue document posted |
| `post_flag` | `issue_transaction_items` | Line posted |
| `ratr_post_flag`, `ratr_posting_date` | `ratr_transaction_header` | Receipt posted |
| `po_received_flag` | `purchase_order_header` | PO has receipts |
| `poi_recived`, `poi_recived_qty` | `purchase_order_items` | Line receipt progress |
| `jvh_posting_date` | `gl_journal_voucher_header` | Journal posted |
| `cob_posted_flag` | `chart_open_bal`, `customer_open_bal`, `vendor_open_bal` | Opening balance posted |
| `closed_flag` | `issue_trans_header_ext`, `ratr_transaction_header` | Document closed |
| `dep_post_flag` | `fa_asset_setup` | Depreciation posted |

Rules evidenced by stored messages:

- `"The posting date must be within an opend fisical year"` (`acc_t1.pbd`).
- `"After the closing of the year you can not be able to make any trans. in it"` (`acc_r1.pbd`).
- `"This Month Has Been Closed"` (`pay_t1.pbd`).
- `"Can not modify, because you have posted before"` (`sal_s3.pbd`).
- `"You can not modify anything , Accounts has been posted"` (`inv_t5.pbd`).

**Target:** posting must be a separate, auditable operation with an idempotency key; posted documents
become read-only; period locks are enforced in the domain layer, not only in the UI.

---

## 3. Inventory workflows

### 3.1 Issue / sales invoice

**Screens:** `w_header_lines_issue`, `w_header_lines_issue_cont_*`, `w_header_lines_issue_print`.
**Tables:** `issue_trans_header`, `issue_transaction_items`, `issue_trans_header_ext`,
`issue_trans_items_ext`, `balance_issue`, `item_store_company`.

**Reconstructed flow:**

1. Select customer, store, currency, salesman (header fields: `cus_serial`, `sto_code`, `cur_code`,
   `sal_serial`).
2. Add items, quantity, unit, price, discount, tax, expiry (`issue_transaction_items`).
3. Apply document discount and sales tax; compute net/gross (`issue_net_amount`,
   `issue_gross_amount`, `total_document_value`, `total_sales_tax_value`).
4. Validate stock, expiry, credit limit, price vs cost, discount limits.
5. Save; allocate `trans_no` and `invoice_no`.
6. Post: set `iss_post_flag`, `iss_posting_date`; update `item_store_company` balances and
   `balance_issue` monthly buckets.
7. Print invoice/return documents.
8. Return via `w_header_lines_issue_return` -> `balance_ret_issue`, `balance_ret_issue1`.

**Rules evidenced by messages:**

- `"This item is expired"`, `"Expiry date must be entered."`, `"All expiry dates have been expired."`
- `"You can not exceed Credit limit."`
- `"Not allowed to save with Item price is less than item cost"`
- `"Discount on document must not be exceed document value."`
- `"This Item is not allowed to be issued"` / `"This service is not allowed to quantity adjustment."`
- `"Working on this store is only allowed in its location"`

### 3.2 Return, transfer and adjustment

| Flow | Screens | Tables | Evidence |
|---|---|---|---|
| Issue return | `w_header_lines_issue_return`, `_gen1` | `issue_trans_header` return columns, `balance_ret_issue` | Return type/number columns on header |
| Store transfer | `w_header_lines_issue_transfere`, `w_header_lines_adding_transfere` | `balance_transf_out`, `balance_transf_in`, `reference_for_transfer_between_branches` | "receiving store must not equal sending store" |
| Quantity adjustment | `w_header_lines_adjustment` | `balance_adjustment` | Adjustment screens and messages |
| Price adjustment | `w_header_lines_adjustment_price` | `item_company_price`, `item_store_company` | Price update screens |
| Stock count / not-stocktaking | `w_items_not_stocktaking` | `item_chek_qty`, `item_lacks`, `item_lacks_local` | Count and shortage tables |
| Branch transfer follow-up | `w_follow_up_transfer_between_branch_*` | `reference_for_transfer_between_branches` | `received_flag` |

### 3.3 Balance model

Three layers are visible:

1. **Item/store current balance:** `item_store_company.isc_current_balance`,
   `isc_open_balance`, `isc_allocated_*`, `isc_balance_0..12`.
2. **Monthly transaction buckets:** `balance_issue`, `balance_recieve`, `balance_ret_issue`,
   `balance_ret_rec`, `balance_transf_in`, `balance_transf_out`, `balance_adjustment`.
3. **Aggregate system balance:** `system_balance` with module, transaction type 1/2, company, fiscal
   year, store, month, item/customer/vendor and `st_qty`, `st_sales_value`, `st_cost_value`,
   `st_open_balance`, `st_balance_1..10`.

**Inference, high confidence.** The legacy design keeps both current balances and pre-aggregated
monthly/system balances. The target should keep one authoritative ledger (stock movements) and
derive balances, or keep the aggregate as a performance read model. Reproducing three mutable balance
layers would import reconciliation risk.

---

## 4. Purchasing workflows

### 4.1 Requisition -> RFQ -> quotation -> PO -> receipt -> return

**Screens:** `w_header_lines_requisition`, `w_header_lines_rfq`, `w_header_lines_ven_quotation`,
`w_header_lines_po`, `w_header_lines_receive*`, `w_header_lines_ven_return*`.
**Tables:** `requisition_header/items`, `request_for_quotation`, `item_rfq`, `vendor_quotation`,
`vendor_quotation_items`, `purchase_order_header/items`, `purchase_order_send`,
`ratr_transaction_header/items`, `vendor_b2b`, `b2b_settings`.

**Reconstructed flow:**

1. **Requisition** — internal request, quantity, store, required date.
2. **RFQ** — send request to vendors; answer date must be after RFQ date.
3. **Quotation** — record vendor prices and lead times.
4. **Purchase order** — select vendor, store, items, quantities, prices, taxes, transport, expenses;
   save; send/export to vendor (B2B).
5. **Receipt** — `ratr_transaction_*` records received quantity, expiry, invoice, PO link; updates
   `poi_recived_qty` and `po_received_flag`.
6. **Vendor return** — `w_header_lines_ven_return*` screens; no dedicated `vendor_return` table was
   found in the recovered schema.
7. **Payment / accounting** — vendor open balance (`vendor_open_bal`), papers, GL integration.

**Rules evidenced by messages:**

- `"Vendor must be selected first"`, `"Store must be selected first"`
- `"Purchase Order Serial must have data."`, `"Document code is duplicate."`,
  `"Purchase Requisition is duplicate."`, `"RFQ is duplicate."`
- `"Quantity must be greater than 0"`, `"Ordered quantity exceeds maximum level - previous orders"`,
  `"Ordered quantity exceeds The Quta Qty."`
- `"Not Allowed To Enter Non Integer Qty's In B2B P.O's"`,
  `"P.O's can be exported ONLY in PREVIEW mode"`, `"Only Credit Bills can be Exported"`
- `"This vendor is not allowed to work with B2B"`, `"This Customer has been choosen before for vendor"`
- `"Note that received quantity is larger than required quantity."`

### 4.2 Direct purchase and two-step purchase

Menu names `m_directpurchaseorder`, `m_purcahsingtwosteps`, `m_purchasingfromven`,
`m_purchasingfromven2` indicate more than one purchasing route. The exact difference is **Unknown**;
capture it in the SME walkthrough before designing the purchase module.

---

## 5. Sales-order workflow

**Screens:** `w_header_lines_sales_order`, `w_header_lines_orders`, `w_header_lines_bonus`,
`w_header_lines_promotion`.
**Tables:** `sales_order_header`, `sales_order_items`, `sales_order_followup`, `orders_header_tabel`,
`orders_quantity_table`, `promotion_*`.

**Reconstructed flow:**

1. Create a sales order for a customer, delivery store, date, type.
2. Add items, quantities, prices, expiry, delivery store.
3. Track fulfillment: `so_items_status`, `so_web_status`, `so_received_qty`, `so_return_qty`,
   `waiting_flag`, `item_status`.
4. Convert to issue/invoice (`issue_trans_header` has `job_order_no`, `job_order_fiscal_year`).
5. Record returns and follow-up (`sales_order_followup`).
6. Apply promotions/discounts (`promotion_header`, `promotion_items_detail`,
   `promotion_groub_detail`, `cur_facility_*`, `group_customer_price`).

**Rules evidenced by messages:**

- `"The order is duplicate."`, `"This order has been selected in the details of this invoice."`
- `"Invalid promotion period."`, `"There is already a discount/limit value."`
- `"Discount Limit must be entered for Quantity or Value for this item/group."`
- `"You can not exceed Credit limit."`

**Unknown:** whether sales orders are mandatory or optional in front of an issue/invoice. The schema
and menus support both; only users can confirm the operating model.

---

## 6. Accounting workflows

### 6.1 Chart, cost centres and integration accounts

**Screens:** `w_mdt_chart_of_accounts`, `w_mdt_company_chart_of_accounts`,
`w_mdt_comp_cost_center`, `w_maint_ml_account_chart_tree`, `w_maint_ml_cost_centers`,
`w_maint_module_trans_gl_acc`, `w_equation_setup_*`.
**Tables:** `chart_of_accounts`, `account_chart_tree` (6 levels), `company_chart_of_account`,
`company_cost_centers`, `company_cost_centers_org`, `gl_integeration_accounts`,
`equation_setup`, `equation_setup_journal`, `account_autogenerator_case`.

**Reconstructed flow:**

1. Define the group chart of accounts (6-level tree).
2. Map accounts into each company (`company_chart_of_account`), including account type, nature,
   cash/bank/overdraft flags, financial-statement lines, cost centre.
3. Define cost centres and organisation mapping.
4. Define integration accounts (`gl_integeration_accounts`) for inventory, sales, COGS, tax, discount,
   payroll, assets.
5. Define automatic posting equations (`equation_setup`) per module and transaction type.

**Rules evidenced by messages:**

- `"The currency of the account must be the currency of the document."`
- `"This ChartAccount does not found"`, `"This Acc. has been used ... it can not be edit"`
- `"You must choose a GL account for this store"`, `"You must choose a cost center"`
- `"You must choose an account for purchasing expences in the G.L. integration accounts"`
- `"All Automatic Generator Accounts has ZERO value"`

### 6.2 Journal voucher and posting

**Screens:** `w_header_lines_jv_setup`, `w_header_lines_all_accum`, `w_header_lines_gen_adjust`,
`w_header_lines_cash_rec`, `w_header_lines_cash_out`, `w_header_lines_cash_adjust`.
**Tables:** `gl_journal_voucher_header`, `gl_journal_voucher_detail`, `gl_balance_sheet_*`,
`gl_cost_center_*`, `chart_open_bal`, `customer_open_bal`, `vendor_open_bal`.

**Reconstructed flow:**

1. Select company, fiscal year, transaction type, currency and rate.
2. Enter header: date, portfolio number, reference, remarks.
3. Enter debit/credit lines with account, cost centre, amount, paper details.
4. Validate: debit = credit, accounts differ, document amount = line totals, posting date in open
   period.
5. Save; allocate document serial.
6. Post; update balances; mark posting date; lock the voucher.
7. Close the period/year; prevent further postings.

**Rules evidenced by messages:**

- `"Both Debit & Credit sides must be equal"`, `"The debit and credit accounts can not be the same"`
- `"The debit and credit amounts must be the same in the same line"`
- `"The document amount must equal to the total lines amount"`
- `"The posting date must be within an opend fisical year"`
- `"After the closing of the year you can not be able to make any trans. in it"`
- `"You must close the Previous year"`

### 6.3 Opening balances

`chart_open_bal`, `customer_open_bal`, `vendor_open_bal`, `item_store_open_bal`,
`open_bal_item_company` each carry a `*_posted_flag`. The flow is: enter opening balances -> validate
-> post -> lock. The target should treat opening balances as a special, auditable posting batch, not
as editable master data.

---

## 7. Fixed-asset workflow

**Screens:** `w_fas_asset_card`, `w_fas_asset_class`, `w_fas_dep`, `w_fas_dep_calc`,
`w_fas_dep_setup`, `w_fas_open_posting`, `w_header_lines_asset_trans`.
**Tables:** `fa_asset_card`, `fa_asset_class`, `fa_asset_setup`, `fa_asset_trans_header`,
`fa_asset_trans_detail`, `fa_asset_serials`, `fa_dep_journal_voucher_detail`.

**Reconstructed flow:**

1. Define asset class and depreciation setup.
2. Create asset card: code, class, vendor, cost, dates, serial, location, GL accounts.
3. Record acquisition/addition, expenses, adjustment, return or disposal
   (`fa_asset_trans_*`).
4. Run depreciation calculation (`w_fas_dep_calc`); post depreciation
   (`fa_dep_journal_voucher_detail`).
5. Print asset card / barcode.
6. Report financial status and book value.

**Rules evidenced by messages:**

- `"Asset Class must be selected First"`, `"Asset is in Open Balance Mode , Not allowed to Purchase"`
- `"Depression % must be greater than 0"` [sic], `"Depression Already Posted , Edit Not Allowed"`
- `"This Asset is already used , Can't deleted/updated"`
- `"Approximate value after zero book value"` / `"zero book value"`

**Unknown:** depreciation methods and proration rules. The screens and fields exist; the formulas do
not.

---

## 8. Payroll and HR workflow

**Screens:** `w_maint_employee`, `w_header_lines_emp_all_ded`, `w_header_lines_emp_benefits`,
`w_header_lines_emp_banks`, `w_header_lines_salary_transaction`,
`w_header_lines_payslip_setup`, `w_maint_att_sheet`, `w_maint_time_sheet`.
**Tables:** `employee`, `emp_all_ded`, `emp_benefits`, `emp_banks`, `emp_holiday_balance`,
`emp_working_calender`, `attendance_sheet`, `time_sheet_transaction`, `salary_transaction_header`,
`salary_transaction_detail`, `payslip_monthly`, `pay_slip_calc`, `payslip_sheet_setup`,
`payroll_jv_acc_header_setup`, `payroll_jv_acc_lines_setup`, `shifts`, `shifts_money`.

**Reconstructed flow:**

1. Employee master: personal data, job, cost centre, salary, contract, insurance, bank.
2. Allowances/deductions: groups and values (`emp_all_ded`, `allowan_deduction`,
   `allowan_deduc_group`).
3. Benefits, medical insurance, vacation balance.
4. Attendance and time sheet (`attendance_sheet`, `time_sheet_transaction`, shifts).
5. Salary transaction (`salary_transaction_header/detail`).
6. Payslip calculation (`pay_slip_calc`, `payslip_monthly`, `payslip_sheet_setup`).
7. Payslip print and payment.
8. Payroll journal to GL (`payroll_jv_acc_*`).
9. Month close; prevent reopening.

**Rules evidenced by messages:**

- `"The Month Can Not Be Reopened"`, `"This Month Has Been Closed"`
- `"The Payslip Calculation Must Be After"` (truncated; exact dependency Unknown)
- `"Emp. Exceeding Vacation Balance"`
- `"Date from must be smaller than date to"`, `"The Year Must Not Be Greater Than The Next Year..."`
- `"The current session will be closed and a new session will opend for the new user"`

**Unknown:** salary calculation formulas, tax/insurance rules, overtime rates, rounding, payslip
layout.

---

## 9. Claims and medical workflows

**Screens:** `w_header_lines_claim_print_arb` (only the Arabic variant is present in the catalogue),
`w_maint_diseases`, `w_maint_ml_medical_ins`, `w_mdt_comp_medical_ins`, `w_mdt_cust_complain`,
`w_header_lines_cust_diseases`.
**Tables:** `claim_header`, `claim_detail`, `claim_print_followup`, `prepare_claim`,
`organize_prepare_claim`, `financial_claim_setup`, `medical_ins_tree`, `emp_medical_ins`,
`com_medical_ins`, `cus_diseases`, `diseases`, `drug_interaction_item`, `food_drug_interaction`.

**Reconstructed flow (lower confidence):**

1. Prepare a monthly claim for a customer/store from posted transactions
   (`claim_header.ch_month`, `ch_no_of_invoices`, `ch_no_of_returns`, totals).
2. Link transaction lines (`claim_detail` has transaction type/number/fiscal year and net amount).
3. Apply the claim method/percentage (`ch_method_percent`, `financial_claim_setup`).
4. Print/follow up (`claim_print_followup`).
5. Post/settle (settlement path not evidenced).

**Medical:** customer diseases, medical-insurance trees, drug interactions and food/drug interactions
are present. They support pharmacy/medical checks, but the exact check points are **Unknown**.

---

## 10. Security and administration workflow

**Screens:** `w_header_lines_users`, `w_sec`, `w_getuser`,
`w_select_user_security_info`, `w_mdt_sectors`, `w_user_message`.
**Tables:** `security_users` (`user_code`, `user_name`, `user_status`, `user_type`,
`pass_word char(15)`, `lang`), `security_info` (`user_code`, `com_code`, `window`, `control`,
`status`), `security_groupings`, `security_template`, `user_company`, `user_company_store`,
`sysuserperm`.

**Reconstructed flow:**

1. Create application user (code, name, password, language, type, status).
2. Assign companies (`user_company`) and stores (`user_company_store`).
3. Assign window/control permissions (`security_info`, `security_template`, `security_groupings`).
4. Login; load company/store context; build the permitted menu.
5. Every action checks permission; denial messages are shown.

**Important evidence:** the application password lives in `security_users.pass_word`, **not** in the
database login. This is consistent with the earlier finding that the `sp5` login is rejected by SQL
Anywhere: it is an application user, not a DB user.

**Rules evidenced by messages:**

- `"This user is not allowed to logon to the current company"`
- `"This user is not allowed to use this window"`
- `"You are not allowed to save/print/post the data"`
- `"You are not allowed to use this Option"`

---

## 11. Cross-cutting workflows

| Concern | Observed evidence | Target consequence |
|---|---|---|
| Multi-company | `com_code` in 201/315 tables | Company context on every request; row-level isolation |
| Multi-store | `sto_code` in 55 tables; `company_stores`, `user_company_store` | Store context and store-level permissions |
| Fiscal year | 13 `fisical_year` / `fiscal_year` columns; `company.current_fiscal_year`, `last_closed_year` | Period-aware posting and reporting |
| Currency | 22 `cur_code`; `exchange_rate` columns | Money type + rate snapshot on documents |
| Audit | `sec_insert_*` in 237 tables, `sec_update_*` in 227 | Interceptors or temporal audit |
| Serials | 6 serial tables | Transactional number allocation |
| Posting locks | 30 flag/date columns in 22 tables | Posted = immutable; period lock |
| Shifts/cashier | `shifts`, `shifts_money`, `m_closecashiersession` | Cash session open/close and reconciliation |
| B2B | `vendor_b2b`, `b2b_settings`, `purchase_order_send`, `*_b2b_flag` | Outbound integration with preview/export rules |
| Printing/export | `ue_print`/`ue_preprint`, `w_print*`, `SaveAs` controls | Report service + export, not UI printing |

**No explicit approval workflow** (submit/approve/reject) was found in the object or table names.
Purchase status changes exist (`poi_status` on `purchase_order_items`) but their semantics are
**Unknown**. Do not invent an approval chain; confirm with users.

---

## 12. Workflow parity scenarios

These are the minimum end-to-end scenarios to build as automated tests. Status: **defined, not
executed** (data and database access are still blocked).

| # | Scenario | Preconditions | Steps | Must verify |
|---|---|---|---|---|
| W1 | Issue invoice with discount and tax | Company, store, customer, item with stock | Add header/lines, discount, tax, save, post | Header/line totals, stock balance, GL posting, invoice number |
| W2 | Issue return against invoice | Posted invoice | Return selected lines | Stock restored, return totals, link to original |
| W3 | Store-to-store transfer | Two stores, stock in source | Send, receive | Source/destination balances, in-transit state |
| W4 | Quantity adjustment | Item with stock | Adjust up/down with reason | Balance and adjustment record |
| W5 | Price adjustment | Item with price history | Change price | New price, history, no retroactive change |
| W6 | Requisition -> PO -> receipt | Vendor, item, store | Requisition, approve/send, receive | PO status, received quantity, stock/GL |
| W7 | Vendor return | Posted receipt | Return quantity | Stock/vendor balance, PO remaining |
| W8 | Sales order -> issue | Customer, item | Order, follow-up, issue | Order status, delivered quantity, invoice link |
| W9 | Balanced journal voucher | Open period, chart | Debit/credit lines, post | Trial balance, document number, lock |
| W10 | Posting into closed period | Closed year/month | Attempt post | Rejection with exact message |
| W11 | Asset acquisition -> depreciation | Asset class/setup | Add asset, calculate, post depreciation | Book value, accumulated depreciation, GL |
| W12 | Payroll run -> payslip | Employee, salary, deductions | Attendance, salary transaction, calculate, print | Net pay, deductions, GL, month lock |
| W13 | Credit-limit rejection | Customer over limit | Issue invoice | Rejection, no partial write |
| W14 | Expiry rejection | Expired item/lot | Issue | Rejection, no stock movement |
| W15 | Unauthorized save | User without save right | Edit + save | 403/denial, no write |
| W16 | Concurrent edit | Two sessions on same document | Save both | Conflict detected, no lost update |
| W17 | B2B PO export | Vendor with B2B | Export PO | Preview-only rule, file/content, no duplicate send |
| W18 | Report output | Posted transactions | Run report | Totals match ledger, layout matches golden file |

Each scenario needs a fixture data set, expected database state, expected messages and a golden
report/export where applicable.

---

## 13. Unknowns

| Unknown | Impact | How to close |
|---|---|---|
| Exact validation order and expressions | Parity failures | P-code/source export, or black-box testing of the legacy app |
| Posting side effects per transaction type | Ledger mismatch | Run a document in a copy, diff all affected tables |
| Numbering format and gap policy | Document identity | Observe generated numbers over time |
| Status code meanings (`po_status`, `so_items_status`, `*_flag`) | Workflow correctness | SME interview + data distribution |
| Approval/authorization steps | Missing or invented workflow | SME interview; no evidence found |
| Costing method (average, FIFO, standard) | Inventory valuation | SME + compare `itm_avr_cost`, `average_cost`, purchase history |
| Negative-stock policy | Sales behaviour | Test legacy with a zero/negative balance |
| Rounding and currency rules | Financial mismatch | Golden documents in both currencies |
| Report layouts and totals | Report parity | Golden PDF/Excel output |
| Shift/cashier reconciliation | Retail operations | Observe `m_closecashiersession` |
| B2B file format and schedule | Integration | Vendor/business owner |
| Claims settlement and medical rules | Billing/pharmacy | SME interview |

**Bottom line:** the workflow *shape* is well evidenced and reusable: command bus, header/lines,
pre-save/validate/save/post-save, posting locks, serials, audit columns, multi-company/store/fiscal
year. The workflow *semantics* — exact rules, state machines and side effects — still need the legacy
application runnable and a SME to confirm.
