param(
  [string]$Root = 'D:\mam',
  [string]$Out  = 'D:\mam\migration\data'
)
$ErrorActionPreference = 'Stop'
$enc = [Text.Encoding]::GetEncoding(1252)
New-Item -ItemType Directory -Force -Path $Out | Out-Null

$files = Get-ChildItem -LiteralPath $Root -Recurse -File -Filter *.pbd
$byHash = @{}
foreach ($f in $files) {
  $h = (Get-FileHash -LiteralPath $f.FullName -Algorithm SHA256).Hash.ToLower()
  if (-not $byHash.ContainsKey($h)) { $byHash[$h] = New-Object System.Collections.ArrayList }
  [void]$byHash[$h].Add($f.FullName)
}

$objLibs  = @{}
$objCount = @{}
$events   = @{}
$sqls     = @{}

foreach ($h in ($byHash.Keys | Sort-Object)) {
  $p = $byHash[$h][0]
  $lib = Split-Path $p -Leaf
  $s = $enc.GetString([IO.File]::ReadAllBytes($p))

  $local = @{}
  foreach ($m in [regex]::Matches($s, '(?<![A-Za-z0-9_])((?:w|m|d|ds|uo|n)_[a-z0-9_]{2,60})(?![A-Za-z0-9_])')) {
    $o = $m.Groups[1].Value
    $local[$o] = 1 + [int]$local[$o]
  }
  foreach ($o in $local.Keys) {
    if (-not $objLibs.ContainsKey($o)) { $objLibs[$o] = [System.Collections.Generic.HashSet[string]]::new() }
    [void]$objLibs[$o].Add($lib)
    $objCount["$lib|$o"] = $local[$o]
  }

  foreach ($m in [regex]::Matches($s, '\+(ue_[a-z0-9_]{1,50})')) {
    $k = "$lib|$($m.Groups[1].Value)"
    $events[$k] = 1 + [int]$events[$k]
  }

  foreach ($m in [regex]::Matches($s, '(?i)\b(insert\s+into|update|delete\s+from)\s+[a-z_][a-z0-9_]*')) {
    $a = $m.Index
    $b = [Math]::Min($s.Length, $a + 240)
    $snip = ($s.Substring($a, $b - $a) -replace '[^\x20-\x7E]', ' ' -replace '\s{2,}', ' ').Trim()
    $k = "$lib|$a"
    if (-not $sqls.ContainsKey($k)) {
      $sqls[$k] = [pscustomobject]@{
        library = $lib; sha256 = $h; offset = $a
        kind    = (($m.Groups[1].Value -replace '\s+', ' ').ToLower())
        snippet = $snip
      }
    }
  }
}

# ---- library_objects ----
$rows = @()
foreach ($k in $objCount.Keys) {
  $parts = $k -split '\|', 2
  $o = $parts[1]
  $kind = switch -Regex ($o) {
    '^w_'  { 'window' } '^m_' { 'menu' } '^ds_' { 'datastore' }
    '^d_'  { 'datawindow' } '^uo_' { 'userobject' } '^n_' { 'nvo' } default { 'other' }
  }
  $rows += [pscustomobject]@{ library = $parts[0]; kind = $kind; object = $o; occurrences = $objCount[$k] }
}
$rows | Sort-Object library, kind, object | Export-Csv "$Out\library_objects.csv" -NoTypeInformation -Encoding UTF8

# ---- events ----
$evRows = @()
foreach ($k in $events.Keys) {
  $parts = $k -split '\|', 2
  $evRows += [pscustomobject]@{ library = $parts[0]; event = $parts[1]; occurrences = $events[$k] }
}
$evRows | Sort-Object library, event | Export-Csv "$Out\event_catalog.csv" -NoTypeInformation -Encoding UTF8

# ---- sql literals ----
$sqls.Values | Sort-Object library, offset | Export-Csv "$Out\sql_literals.csv" -NoTypeInformation -Encoding UTF8

# ---- screen / report catalog ----
function ModuleOf([string]$n) {
  $t = $n.ToLower()
  switch -Regex ($t) {
    'report|_rpt'            { return 'Reports' }
    'acc|gl_|journal|balance' { return 'Accounting' }
    'inv|issue|stock|store'  { return 'Inventory' }
    'sal'                    { return 'Sales' }
    'pur'                    { return 'Purchasing' }
    'fas|asset'              { return 'Fixed assets' }
    'pay|salary|payslip'     { return 'Payroll' }
    'cus'                    { return 'Customers' }
    'ven'                    { return 'Vendors' }
    'emp|hr_'                { return 'Employees' }
    'item'                   { return 'Items' }
    'print'                  { return 'Printing' }
    'sec|user|permission'    { return 'Security' }
    'choice|lookup'          { return 'Lookups' }
    'gen|setup|setting'      { return 'System setup' }
    default                  { return 'Unclassified' }
  }
}
function TypeOf([string]$n) {
  $t = $n.ToLower()
  if ($t -match 'report|_rpt')                         { return 'Report' }
  if ($t -match '^w_select_|_choice$|_selector')       { return 'Selection dialog' }
  if ($t -match 'master_detail|mcv_sheet|header_lines') { return 'Framework' }
  if ($t -match 'header|entry|trans')                  { return 'Transaction entry' }
  if ($t -match '^w_print|print_')                     { return 'Print' }
  return 'Form'
}

$wins = @($objLibs.Keys | Where-Object { $_ -match '^w_[a-z0-9_]{3,}$' } | Sort-Object)
$winRows = @()
foreach ($w in $wins) {
  $libs = @($objLibs[$w] | Sort-Object)
  $flags = @()
  if ($w -match '_arb$') { $flags += 'arabic' }
  if ($w -match '_eng$') { $flags += 'english' }
  if ($w -match 'old|RADY|rady') { $flags += 'variant-old' }
  if ($w -match 'temp|copy') { $flags += 'temp-copy' }
  $winRows += [pscustomobject]@{
    window = $w
    module_guess = (ModuleOf $w)
    type_guess = (TypeOf $w)
    flags = ($flags -join ';')
    library_count = $libs.Count
    libraries = ($libs -join '; ')
    classification = 'heuristic - confirm in Phase 1'
  }
}
$winRows | Export-Csv "$Out\screen_catalog.csv" -NoTypeInformation -Encoding UTF8

$repRows = @($winRows | Where-Object {
  $_.type_guess -in @('Report','Print') -or $_.libraries -match '(?i)cb_saveas|cb_savetoexcel|cb_save_to_ext_file'
})
$repRows | Export-Csv "$Out\report_catalog.csv" -NoTypeInformation -Encoding UTF8

$menuRows = @()
foreach ($mn in ($objLibs.Keys | Where-Object { $_ -match '^m_[a-z0-9_]{3,}$' } | Sort-Object)) {
  $libs = @($objLibs[$mn] | Sort-Object)
  $menuRows += [pscustomobject]@{
    menu = $mn
    module_guess = (ModuleOf $mn)
    arabic_variant = ($mn -match '_arb$')
    library_count = $libs.Count
    libraries = ($libs -join '; ')
  }
}
$menuRows | Export-Csv "$Out\menu_catalog.csv" -NoTypeInformation -Encoding UTF8

"windows: $($winRows.Count)"
"report candidates: $($repRows.Count)"
"menus: $($menuRows.Count)"
"library object rows: $($rows.Count)"
"event rows: $($evRows.Count)"
"sql literal rows: $($sqls.Count)"
