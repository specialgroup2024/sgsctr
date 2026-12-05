<#
  make_ui_workflow_catalogs.ps1 - build the UI / workflow / domain support tables
  used by documents 10, 11 and 12.

  Inputs are frozen evidence already in this folder:
    data/screen_catalog.csv
    data/menu_catalog.csv
    data/schema/schema_tables.csv
    data/schema/schema.csv
    data/business_rule_candidates.csv   (optional; produced by extract_ui_text.ps1)

  Outputs:
    data/ui_module_summary.csv          screens per module x type
    data/ui_screen_families.csv         naming-family counts and examples
    data/workflow_document_screens.csv  w_header_lines_* screens with inferred document kind
    data/domain_table_groups.csv        tables grouped by business domain
    data/domain_key_columns.csv         recurring key / audit / money columns

  Run:
    powershell -NoProfile -ExecutionPolicy Bypass -File make_ui_workflow_catalogs.ps1
#>
param(
  [string]$DataDir = (Join-Path $PSScriptRoot '..\data')
)

$ErrorActionPreference = 'Stop'
$DataDir = [IO.Path]::GetFullPath($DataDir)

function Read-Csv([string]$name) {
  $p = Join-Path $DataDir $name
  if (-not (Test-Path $p)) { throw "missing input: $p" }
  Import-Csv -LiteralPath $p
}

$screens = Read-Csv 'screen_catalog.csv'
$menus   = Read-Csv 'menu_catalog.csv'
$tables  = Read-Csv 'schema\schema_tables.csv'
$columns = Read-Csv 'schema\schema.csv'

# ---------------------------------------------------------------- module summary
$screens |
  Group-Object module_guess |
  ForEach-Object {
    $g = $_.Group
    [pscustomobject]@{
      module          = $_.Name
      screens         = $g.Count
      forms           = @($g | Where-Object type_guess -eq 'Form').Count
      reports         = @($g | Where-Object type_guess -eq 'Report').Count
      framework       = @($g | Where-Object type_guess -eq 'Framework').Count
      transaction     = @($g | Where-Object type_guess -eq 'Transaction entry').Count
      selection       = @($g | Where-Object type_guess -eq 'Selection dialog').Count
      print           = @($g | Where-Object type_guess -eq 'Print').Count
      arabic_variants = @($g | Where-Object flags -like '*arabic*').Count
      english_variants= @($g | Where-Object flags -like '*english*').Count
    }
  } |
  Sort-Object screens -Descending |
  Export-Csv (Join-Path $DataDir 'ui_module_summary.csv') -NoTypeInformation -Encoding UTF8

# ---------------------------------------------------------------- screen families
$families = @(
  @{ name='document entry (header + lines)'; pattern='w_header_lines_*' },
  @{ name='reference maintenance';           pattern='w_maint_*' },
  @{ name='master-detail maintenance';       pattern='w_mdt_*' },
  @{ name='selection / lookup dialog';       pattern='w_choice_*' },
  @{ name='printing / preview';              pattern='w_print*' },
  @{ name='report window';                   pattern='w_*_report*' },
  @{ name='report window (short suffix)';    pattern='w_*_rep*' },
  @{ name='accounting';                      pattern='w_acc_*' },
  @{ name='fixed assets';                    pattern='w_fas_*' },
  @{ name='employee / HR';                   pattern='w_emp_*' },
  @{ name='item';                            pattern='w_item*' },
  @{ name='customer';                        pattern='w_cus*' },
  @{ name='vendor';                          pattern='w_ven*' },
  @{ name='purchasing';                      pattern='w_pur*' },
  @{ name='sales';                           pattern='w_sal*' },
  @{ name='store / stock';                   pattern='w_sto*' }
)
$familyRows = foreach ($f in $families) {
  $g = $screens | Where-Object { $_.window -like $f.pattern }
  $base = $g | Where-Object { $_.window -notlike '*_arb' -and $_.window -notlike '*_eng' }
  [pscustomobject]@{
    family       = $f.name
    pattern      = $f.pattern
    windows      = @($g).Count
    base_windows = @($base).Count
    arabic       = @($g | Where-Object { $_.window -like '*_arb' }).Count
    english      = @($g | Where-Object { $_.window -like '*_eng' }).Count
    examples     = (($base | Select-Object -First 8 -ExpandProperty window) -join '; ')
  }
}
$familyRows | Export-Csv (Join-Path $DataDir 'ui_screen_families.csv') -NoTypeInformation -Encoding UTF8

# ---------------------------------------------------------------- document screens
$allNames = @{}
foreach ($s in $screens) { $allNames[$s.window] = $true }

function Get-DocumentKind([string]$w) {
  $n = $w -replace '^w_header_lines_',''
  switch -Regex ($n) {
    'issue_return|return'        { 'inventory return' ; break }
    'issue_transfere|transfere'  { 'inventory transfer'; break }
    'issue_cont'                 { 'inventory issue (contract)'; break }
    'issue'                      { 'inventory issue / sales invoice'; break }
    'adding_transfere'           { 'inventory transfer'; break }
    'adjustment_price'           { 'price adjustment'; break }
    'adjustment'                 { 'quantity adjustment'; break }
    'cash_adjust'                { 'cash adjustment'; break }
    'cash_out'                   { 'cash payment'; break }
    'cash_rec'                   { 'cash receipt'; break }
    'asset'                      { 'fixed-asset transaction'; break }
    'jv'                         { 'journal voucher'; break }
    'gen_adjust'                 { 'general adjustment'; break }
    'receive_issue|receive_po|receive_price|receive_qty|receive' { 'goods receipt'; break }
    'ven_quotation'              { 'vendor quotation'; break }
    'ven_return'                 { 'vendor return'; break }
    'requisition'                { 'purchase requisition'; break }
    'rfq'                        { 'request for quotation'; break }
    '\bpo\b|_po$'                { 'purchase order'; break }
    'sales_order'                { 'sales order'; break }
    'salary'                     { 'salary transaction'; break }
    'payslip'                    { 'payslip setup'; break }
    'promotion'                  { 'promotion'; break }
    'store_op'                   { 'store operation'; break }
    'users'                      { 'user setup'; break }
    'workstation'                { 'workstation setup'; break }
    'paper_collec'               { 'paper collection'; break }
    'paper_dep'                  { 'paper deposit'; break }
    'paper_out'                  { 'paper issue'; break }
    'paper_rec'                  { 'paper receipt'; break }
    'paper_adjust'               { 'paper adjustment'; break }
    'cus_facility'               { 'customer facility'; break }
    'cust_diseases'              { 'customer disease record'; break }
    'emp_all_ded_value'          { 'employee deduction values'; break }
    'emp_all_ded'                { 'employee deductions'; break }
    'emp_banks|emp_benefits'     { 'employee benefits / banks'; break }
    'holiday_rule'               { 'holiday rule'; break }
    'sheets_setup'               { 'sheet setup'; break }
    'orders'                     { 'orders'; break }
    'bonus'                      { 'bonus'; break }
    'all_accum'                  { 'accumulated adjustments'; break }
    default                      { 'unclassified document entry' }
  }
}

$docRows = $screens |
  Where-Object { $_.window -like 'w_header_lines_*' -and $_.window -notlike '*_arb' -and $_.window -notlike '*_eng' } |
  Sort-Object window |
  ForEach-Object {
    [pscustomobject]@{
      window        = $_.window
      module_guess  = $_.module_guess
      document_kind = (Get-DocumentKind $_.window)
      has_arabic    = if ($allNames.ContainsKey($_.window + '_arb')) { 'yes' } else { 'no' }
      has_english   = if ($allNames.ContainsKey($_.window + '_eng')) { 'yes' } else { 'no' }
      libraries     = $_.libraries
    }
  }
$docRows | Export-Csv (Join-Path $DataDir 'workflow_document_screens.csv') -NoTypeInformation -Encoding UTF8

# ---------------------------------------------------------------- domain groups
$groups = @(
  @{ name='Item / product';          pattern='^item' },
  @{ name='Inventory transactions';  pattern='^(issue|balance|store|company_store)' },
  @{ name='Purchasing / goods receipt'; pattern='^(purchase|requisition|order_lines|reference_for_transfer|ratr)' },
  @{ name='Sales / promotion';       pattern='^(sales|promotion|claim)' },
  @{ name='Accounting';              pattern='^(gl_|account_|company_chart|company_cost|equation|chart_)' },
  @{ name='Fixed assets';            pattern='^fa_' },
  @{ name='Payroll / HR';            pattern='^(emp|salary|payslip|pay_|att|shift|holiday|time_|work|job)' },
  @{ name='Organisation / modules';  pattern='^(company$|company_modules|company_stores|stores$|store_types|branch|modules$|module_)' },
  @{ name='Parties';                 pattern='^(customer|vendor|salesman|company_vendors|customer_comapny)' },
  @{ name='Security / access';       pattern='^(security|user_|sysuserperm)' },
  @{ name='System / configuration';  pattern='^(system_|current_settings|licenses)' },
  @{ name='Reference data';          pattern='^(cur_|characteristic|choice|industry|diseases|medical|insurance|food_|drug_)' }
)

$assigned = @{}
$groupRows = foreach ($g in $groups) {
  $hit = $tables | Where-Object { $_.table_name -match $g.pattern -and -not $assigned.ContainsKey($_.table_name) }
  foreach ($h in $hit) { $assigned[$h.table_name] = $true }
  [pscustomobject]@{
    group       = $g.name
    pattern     = $g.pattern
    table_count = @($hit).Count
    examples    = (($hit | Select-Object -First 10 -ExpandProperty table_name) -join '; ')
  }
}
$other = $tables | Where-Object { -not $assigned.ContainsKey($_.table_name) }
$groupRows += [pscustomobject]@{
  group       = 'Other / unclassified'
  pattern     = '(no match)'
  table_count = $other.Count
  examples    = (($other | Select-Object -First 10 -ExpandProperty table_name) -join '; ')
}
$groupRows | Export-Csv (Join-Path $DataDir 'domain_table_groups.csv') -NoTypeInformation -Encoding UTF8

# ---------------------------------------------------------------- key columns
$keyNames = @(
  'com_code','sto_code','fisical_year','fiscal_year','cur_code','exchange_rate',
  'sec_insert_uid','sec_insert_date','sec_update_uid','sec_update_date',
  'used_flag','satus_flag','status_flag','post_flag','iss_post_flag','ratr_post_flag',
  'po_received_flag','closed_flag','itm_serial','cus_serial','ven_serial','em_code'
)
$colRows = foreach ($k in $keyNames) {
  [pscustomobject]@{
    column_name    = $k
    tables_with_it = @($columns | Where-Object { $_.column_name -eq $k }).Count
  }
}
$colRows | Sort-Object tables_with_it -Descending |
  Export-Csv (Join-Path $DataDir 'domain_key_columns.csv') -NoTypeInformation -Encoding UTF8

"wrote:"
"  ui_module_summary.csv"
"  ui_screen_families.csv"
"  workflow_document_screens.csv"
"  domain_table_groups.csv"
"  domain_key_columns.csv"
