param(
  [string]$LogPath = 'D:\mam\future Elshamy\future25\Data\fmgret.log',
  [string]$OutDir  = 'D:\mam\migration\data\schema'
)
$ErrorActionPreference = 'Stop'
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

$bytes = [IO.File]::ReadAllBytes($logPath)

# ============ 1. Record framing ============
# header: 00 01 00 00 | 4 bytes | "DBA" | len (0xFF => int32 LE, else 1 byte) | payload
$hdrs = New-Object System.Collections.ArrayList
for ($i = 0; $i -lt $bytes.Length - 12; $i++) {
  if ($bytes[$i] -eq 0 -and $bytes[$i+1] -eq 1 -and $bytes[$i+2] -eq 0 -and $bytes[$i+3] -eq 0 -and
      $bytes[$i+8] -eq 68 -and $bytes[$i+9] -eq 66 -and $bytes[$i+10] -eq 65) { [void]$hdrs.Add($i) }
}
$recs = New-Object System.Collections.ArrayList
for ($k = 0; $k -lt $hdrs.Count; $k++) {
  $h = $hdrs[$k]
  if ($bytes[$h+11] -eq 0xFF) { $len = [BitConverter]::ToInt32($bytes, $h+12); $ps = $h+16 }
  else { $len = [int]$bytes[$h+11]; $ps = $h+12 }
  if ($ps + $len -gt $bytes.Length) { continue }
  $payload = [Text.Encoding]::ASCII.GetString($bytes, $ps, $len)
  $gapStart = $ps + $len
  $nextHdr = if ($k + 1 -lt $hdrs.Count) { $hdrs[$k+1] } else { $bytes.Length }
  $gapLen = $nextHdr - $gapStart
  $gap = if ($gapLen -gt 0 -and $gapLen -le 64) { [Text.Encoding]::ASCII.GetString($bytes, $gapStart, $gapLen) } else { '' }
  $torn = ($payload -match '[\x00-\x08\x0B\x0C\x0E-\x1F]')
  $text = $payload
  if ($torn -and $gapLen -eq 20) { $text = $payload + $gap }
  [void]$recs.Add([pscustomobject]@{ offset=$h; payload=$payload; gap=$gap; gapLen=$gapLen; torn=$torn; text=$text })
}

# ============ 2. Targeted repairs for the 4 torn records ============
$repairLog = New-Object System.Collections.ArrayList
$repairs = @(
  @{ table='item_company_price'; pattern='ICP_REMARKS varcha[\s\S]{0,40}? null,'; repl='ICP_REMARKS varchar(60) null,'; what='ICP_REMARKS varchar(60) null'; how='column name/type prefix readable; length inferred from the 20-byte shift (sibling ICP_* text columns use varchar(60))' },
  @{ table='item_company';       pattern='ITC_AVR_CU[\s\S]{0,60}?,5\) null,';   repl='ITC_AVR_CUSTOM_PRICE numeric(15,5) null,'; what='ITC_AVR_CUSTOM_PRICE numeric(15,5) null'; how='column name confirmed by 496 DataWindow references (itc_avr_custom_price); numeric(15,5) survives intact after the hole' },
  @{ table='employee';           pattern='EM_ID_ISSUED_FROM varc[\s\S]{0,40}?\) null,'; repl='EM_ID_ISSUED_FROM varchar(20) null,'; what='EM_ID_ISSUED_FROM varchar(20) null'; how='column name confirmed by 80 DataWindow references; length inferred (sibling em_id_code_no is varchar(20))' },
  @{ table='issue_transaction_items'; pattern='previous_balance numeric\(15,5\) null defau[\s\S]{0,40}?,(\r?\n)'; repl="previous_balance numeric(15,5) null default 0.0,`$1"; what='previous_balance numeric(15,5) null default 0.0'; how='type/nullability intact; default inferred from sibling next_balance ... default 0' }
)
$repairedCols = @{}
$statements = New-Object System.Collections.ArrayList
foreach ($r in $recs) {
  $t = $r.text
  if ($t -notmatch '(?i)^\s*create\s+table') { [void]$statements.Add($t); continue }
  $tn = ([regex]::Match($t, '(?i)create\s+table\s+(?<n>[A-Za-z_][\w$#]*(?:\.[A-Za-z_][\w$#]*)?)')).Groups['n'].Value.Split('.')[-1].ToLower()
  $fix = $repairs | Where-Object { $_.table -eq $tn }
  if ($fix -and $t -match '[\x00-\x08\x0B\x0C\x0E-\x1F]') {
    $t2 = [regex]::Replace($t, $fix.pattern, $fix.repl)
    $ok = ($t2 -notmatch '[\x00-\x08\x0B\x0C\x0E-\x1F]')
    $newCol = ($fix.repl -split '\s+')[0].ToLower()
    $repairedCols["$tn|$newCol"] = $fix.how
    [void]$repairLog.Add([pscustomobject]@{
      table_name = $tn; record_offset = $r.offset; log_record_length = $r.payload.Length
      pushed_out_tail_bytes = $r.gapLen; repaired_text = $fix.what
      residual_control_bytes = if ($ok) { 'none' } else { 'YES' }
      method = $fix.how
    })
    $t = $t2
  }
  [void]$statements.Add($t)
}

# ============ 3. Helpers ============
function Clean-Name([string]$n) { return ($n -replace '[\[\]"]', '').Trim() }
function Unqualify([string]$n) { $p = (Clean-Name $n).Split('.'); return $p[$p.Count - 1].ToLower() }

$typeWords = 'char|varchar|numeric|decimal|integer|smallint|double|timestamp|datetime|date|time|bit|bigint|tinyint|real|float|binary|long|unsigned|text|money'

function Split-TopLevel([string]$body) {
  $items = New-Object System.Collections.ArrayList
  $depth = 0; $inQ = $false; $cur = New-Object System.Text.StringBuilder
  for ($i = 0; $i -lt $body.Length; $i++) {
    $c = $body[$i]
    if ($c -eq "'") { $inQ = -not $inQ; [void]$cur.Append($c); continue }
    if (-not $inQ) {
      if ($c -eq '(') { $depth++ }
      elseif ($c -eq ')') { $depth-- }
      elseif ($c -eq ',' -and $depth -eq 0) { [void]$items.Add($cur.ToString().Trim()); [void]$cur.Clear(); continue }
    }
    [void]$cur.Append($c)
  }
  if ($cur.Length -gt 0) { [void]$items.Add($cur.ToString().Trim()) }
  return $items
}
function Read-Balanced([string]$s, [int]$openIdx) {
  $depth = 0; $inQ = $false
  for ($i = $openIdx; $i -lt $s.Length; $i++) {
    $c = $s[$i]
    if ($c -eq "'") { $inQ = -not $inQ; continue }
    if ($inQ) { continue }
    if ($c -eq '(') { $depth++ }
    elseif ($c -eq ')') { $depth--; if ($depth -eq 0) { return @{ body = $s.Substring($openIdx + 1, $i - $openIdx - 1); end = $i } } }
  }
  return $null
}

$tables = @{}
$fks    = New-Object System.Collections.ArrayList
$idx    = New-Object System.Collections.ArrayList
$views  = New-Object System.Collections.ArrayList

function Get-OrAddTable([string]$name) {
  if (-not $script:tables.ContainsKey($name)) {
    $script:tables[$name] = @{ columns = (New-Object System.Collections.ArrayList); pk = (New-Object System.Collections.ArrayList); torn = $false }
  }
  return $script:tables[$name]
}

function Add-Column($t, [string]$line, [bool]$torn) {
  $line = ($line -replace '\r?\n[ \t]*', ' ').Trim().TrimEnd(',').Trim()
  if ($line -eq '') { return }
  if ($line -match '[\x00-\x08\x0B\x0C\x0E-\x1F]') { return }
  $cm = [regex]::Match($line, '^([A-Za-z_][\w$#]*|"[^"]+")\s+(.+)$')
  if (-not $cm.Success) { return }
  $cname = (Clean-Name $cm.Groups[1].Value).ToLower()
  $rest  = $cm.Groups[2].Value.Trim()
  if ($cname -in @('primary','constraint','foreign','unique','check')) { return }
  if ($rest -notmatch "(?i)^(?:long\s+)?(?:$typeWords)\b") { return }
  if (@($t.columns | Where-Object { $_.name -eq $cname }).Count -gt 0) { return }
  $isNull = -not ($rest -match '(?i)\bnot\s+null\b')
  $dflt = ''
  $dm = [regex]::Match($rest, '(?i)\bdefault\s+(.+)$')
  if ($dm.Success) {
    $dflt = $dm.Groups[1].Value.Trim()
    $dflt = [regex]::Replace($dflt, '(?i)\s+not\s+null\s*$', '').Trim()
  }
  $restNoDef = [regex]::Replace($rest, '(?i)\bdefault\s+.+$', '').Trim()
  $tm = [regex]::Match($restNoDef, '^(?<type>(?:long\s+)?[A-Za-z]+)\s*(?:\(\s*(?<len>[^)]*?)\s*\))?')
  [void]$t.columns.Add([pscustomobject]@{
    name     = $cname
    type     = if ($tm.Success) { ($tm.Groups['type'].Value -replace '\s+', ' ').Trim().ToLower() } else { '' }
    length   = if ($tm.Success) { $tm.Groups['len'].Value.Trim() } else { '' }
    nullable = $isNull
    default  = $dflt
    note     = if ($torn) { 'parsed from repaired (torn) log record' } else { '' }
  })
}

# ============ 4. CREATE TABLE ============
function Add-CreateBody($t, [string]$body) {
  foreach ($item in (Split-TopLevel $body)) {
    $it = $item.Trim()
    if ($it -eq '') { continue }
    if ($it -match '(?is)^(?:constraint\s+\S+\s+)?primary\s+key\s*\(([\s\S]*)\)\s*$') {
      foreach ($c in $Matches[1].Split(',')) {
        $cn = (Clean-Name $c).ToLower()
        if ($cn -ne '' -and $t.pk -notcontains $cn) { [void]$t.pk.Add($cn) }
      }
      continue
    }
    if ($it -match '(?i)^(constraint|unique|foreign|check)\b') { continue }
    Add-Column $t $it $t.torn
  }
}

foreach ($st in $statements) {
  $m = [regex]::Match($st, '(?i)^\s*create\s+table\s+(?<n>[A-Za-z_][\w$#]*(?:\.[A-Za-z_][\w$#]*)?)\s*\(')
  if (-not $m.Success) { continue }
  $tname = Unqualify $m.Groups['n'].Value
  $open = $m.Index + $m.Length - 1
  $bal = Read-Balanced $st $open
  if ($null -eq $bal) { Write-Warning "unbalanced: $tname"; continue }
  $t = Get-OrAddTable $tname
  if ($st -match '[\x00-\x08\x0B\x0C\x0E-\x1F]') { $t.torn = $true }
  Add-CreateBody $t $bal.body
}

# ============ 5. Text-level scan for ALTER / INDEX / VIEW ============
$sb = New-Object System.Text.StringBuilder ($bytes.Length + 1024)
foreach ($b in $bytes) { if ($b -lt 0x20 -or $b -gt 0x7E) { [void]$sb.Append([char]10) } else { [void]$sb.Append([char]$b) } }
$txt = $sb.ToString() -replace "`r", ''
$txt = [regex]::Replace($txt, '[ \t]+', ' ')

$rxAlter = [regex]'alter\s+table\s+(?<name>[A-Za-z_][\w$#]*(?:\.[A-Za-z_][\w$#]*)?)\s+add\b'
foreach ($m in $rxAlter.Matches($txt)) {
  $tname = Unqualify $m.Groups['name'].Value
  $start = $m.Index + $m.Length
  $tail  = $txt.Substring($start, [Math]::Min(1200, $txt.Length - $start))
  $stop  = [regex]::Match($tail, '(?i)\b(alter\s+table|create\s+(unique\s+)?index|create\s+table|create\s+view|grant\s+|set\s+option|drop\s+|load\s+into)\b')
  $clause = if ($stop.Success) { $tail.Substring(0, $stop.Index) } else { $tail }
  $clause = (($clause -split "`n") -join ' ') -replace '\s+', ' '
  $clause = $clause.Trim().TrimEnd(',').Trim()
  if ($clause -eq '') { continue }
  $t = Get-OrAddTable $tname
  $fk = [regex]::Match($clause, '(?i)(?:constraint\s+\S+\s+)?(?<cname>[A-Za-z_][\w$#]*)?\s*foreign\s+key\s*\((?<cc>[^)]*)\)\s*references\s+(?<pt>[A-Za-z_][\w$#]*(?:\.[A-Za-z_][\w$#]*)?)\s*\((?<pc>[^)]*)\)')
  if ($fk.Success) {
    [void]$fks.Add([pscustomobject]@{
      constraint_name = if ($fk.Groups['cname'].Success) { $fk.Groups['cname'].Value } else { '' }
      child_table     = $tname
      child_columns   = (($fk.Groups['cc'].Value.Split(',') | ForEach-Object { (Clean-Name $_).ToLower() }) -join ',')
      parent_table    = Unqualify $fk.Groups['pt'].Value
      parent_columns  = (($fk.Groups['pc'].Value.Split(',') | ForEach-Object { (Clean-Name $_).ToLower() }) -join ',')
    })
    continue
  }
  $pk = [regex]::Match($clause, '(?i)primary\s+key\s*\((?<c>[^)]*)\)')
  if ($pk.Success) {
    foreach ($c in $pk.Groups['c'].Value.Split(',')) {
      $cn = (Clean-Name $c).ToLower()
      if ($cn -ne '' -and $t.pk -notcontains $cn) { [void]$t.pk.Add($cn) }
    }
    continue
  }
  Add-Column $t $clause $false
}

$rxIdx = [regex]'create\s+(?<u>unique\s+)?index\s+(?<in>[A-Za-z_][\w$#]*)\s+on\s+(?<t>[A-Za-z_][\w$#]*(?:\.[A-Za-z_][\w$#]*)?)\s*\((?<c>[^)]*)\)'
foreach ($m in $rxIdx.Matches($txt)) {
  $tname = Unqualify $m.Groups['t'].Value
  $cols = (($m.Groups['c'].Value.Split(',') | ForEach-Object {
    (Clean-Name (($_ -replace '(?i)\s+(asc|desc)\s*$', '').Trim())).ToLower()
  }) -join ',')
  $isUnique = $m.Groups['u'].Success
  [void]$idx.Add([pscustomobject]@{
    table_name = $tname
    index_name = $m.Groups['in'].Value.ToLower()
    is_unique  = $isUnique
    columns    = $cols
  })
  if ($isUnique -and $m.Groups['in'].Value -match '(?i)_PK$' -and $tables.ContainsKey($tname) -and $tables[$tname].pk.Count -eq 0) {
    foreach ($c in $cols.Split(',')) { if ($c -ne '') { [void]$tables[$tname].pk.Add($c) } }
  }
}

foreach ($m in [regex]::Matches($txt, '(?i)create\s+view\s+(?<n>[A-Za-z_][\w$#]*(?:\.[A-Za-z_][\w$#]*)?)')) {
  [void]$views.Add([pscustomobject]@{ view_name = Unqualify $m.Groups['n'].Value })
}

# ============ 5b. Fallback: create tables whose log record is unreadable ============
$rxCT = [regex]'(?i)create\s+table\s+DBA\.(?<n>[A-Za-z_][\w$#]*)\s*\('
$mCT = $rxCT.Matches($txt)
$fallbackAdded = New-Object System.Collections.ArrayList
for ($i = 0; $i -lt $mCT.Count; $i++) {
  $tn = $mCT[$i].Groups['n'].Value.ToLower()
  if ($tables.ContainsKey($tn) -and $tables[$tn].columns.Count -gt 0) { continue }
  $start = $mCT[$i].Index + $mCT[$i].Length
  $end = if ($i + 1 -lt $mCT.Count) { $mCT[$i+1].Index } else { [Math]::Min($start + 20000, $txt.Length) }
  $seg = $txt.Substring($start, $end - $start)
  $last = $seg.LastIndexOf(')')
  if ($last -ge 0) { $seg = $seg.Substring(0, $last) }
  if ($seg -match '[\x00-\x08\x0B\x0C\x0E-\x1F]') { continue }
  $t = Get-OrAddTable $tn
  Add-CreateBody $t $seg
  [void]$fallbackAdded.Add($tn)
}

# ============ 6. Write ============
$colRows = New-Object System.Collections.ArrayList
$tabRows = New-Object System.Collections.ArrayList
foreach ($tn in ($tables.Keys | Sort-Object)) {
  $t = $tables[$tn]
  if ($t.columns.Count -eq 0) { continue }
  $ord = 0
  foreach ($c in $t.columns) {
    $ord++
    $colNote = ''
    if ($repairedCols.ContainsKey("$tn|$($c.name)")) { $colNote = 'reconstructed - torn log record: ' + $repairedCols["$tn|$($c.name)"] }
    elseif ($c.note -ne '') { $colNote = $c.note }
    if ($c.name -match ' ') { $colNote = (($colNote + '; ').TrimStart(';',' ')) + 'quoted identifier in DDL (name contains a space)' }
    [void]$colRows.Add([pscustomobject]@{
      table_name       = $tn
      ordinal          = $ord
      column_name      = $c.name
      data_type        = $c.type
      length_precision = $c.length
      nullable         = if ($c.nullable) { 'YES' } else { 'NO' }
      default_value    = $c.default
      is_primary_key   = if ($t.pk -contains $c.name) { 'YES' } else { 'NO' }
      notes            = $colNote
    })
  }
  $wasRepaired = @($repairLog | Where-Object { $_.table_name -eq $tn }).Count -gt 0
  [void]$tabRows.Add([pscustomobject]@{
    table_name        = $tn
    column_count      = $t.columns.Count
    primary_key       = ($t.pk -join ',')
    foreign_key_count = @($fks | Where-Object { $_.child_table -eq $tn }).Count
    index_count       = @($idx | Where-Object { $_.table_name -eq $tn }).Count
    log_integrity     = if ($wasRepaired) { 'repaired' } elseif ($t.torn) { 'torn' } else { 'ok' }
  })
}

$colRows | Export-Csv -LiteralPath (Join-Path $outDir 'schema.csv')              -NoTypeInformation -Encoding UTF8
$tabRows | Export-Csv -LiteralPath (Join-Path $outDir 'schema_tables.csv')       -NoTypeInformation -Encoding UTF8
$fks     | Export-Csv -LiteralPath (Join-Path $outDir 'schema_foreign_keys.csv') -NoTypeInformation -Encoding UTF8
$idx     | Export-Csv -LiteralPath (Join-Path $outDir 'schema_indexes.csv')      -NoTypeInformation -Encoding UTF8
$repairLog | Export-Csv -LiteralPath (Join-Path $outDir 'schema_log_repairs.csv') -NoTypeInformation -Encoding UTF8
$views   | Export-Csv -LiteralPath (Join-Path $outDir 'schema_views.csv')        -NoTypeInformation -Encoding UTF8

# product-focused subset
$prodTables = @('item_master','item_company','item_store_company','item_groups','item_unit','item_units_conversion',
                'item_company_price','item_company_store_price','item_company_customer_price','item_company_vendor_price',
                'price_type','item_type','item_nature','item_category','item_color','item_size','item_season',
                'item_model','item_gender','manufactures','item_store_open_bal','item_store_company_expiry','alternate_item')
$prodRows = $colRows | Where-Object { $_.table_name -in $prodTables }
$prodRows | Export-Csv -LiteralPath (Join-Path $outDir 'products_schema.csv') -NoTypeInformation -Encoding UTF8

"records: $($recs.Count)  torn: $(@($recs | Where-Object { $_.torn }).Count)"
"tables: $($tabRows.Count)  columns: $($colRows.Count)  fks: $($fks.Count)  indexes: $($idx.Count)  views: $($views.Count)"
"tables with pk: " + @($tabRows | Where-Object { $_.primary_key -ne '' }).Count
"columns without type: " + @($colRows | Where-Object { $_.data_type -eq '' }).Count
"repaired tables: " + (($tabRows | Where-Object { $_.log_integrity -eq 'repaired' } | ForEach-Object { $_.table_name }) -join ', ')
