param(
  [string]$OutDir = 'D:\mam\migration\data'
)
$ErrorActionPreference = 'Stop'
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

# ---------- cleaned object inventory ----------
$tokens = Get-Content "$OutDir\pb_tokens.txt"
$clean = @($tokens | Where-Object { $_.Length -ge 5 -and $_ -notmatch '_$' })
$cats = [ordered]@{
  window = '^w_'; menu = '^m_'; userobject = '^(uo_|n_)'; datawindow = '^(d_|dw_)';
  datastore = '^ds_'; control = '^(cb_|rb_|sle_|mle_|st_|lb_|ddlb_|tv_|pb_)';
  global_function = '^f_'; object_function = '^of_'; structure = '^s_'; event = '^ue_';
  external_function = '^uf_'
}
$rows = @()
foreach ($c in $cats.Keys) {
  $sel = @($clean | Where-Object { $_ -match $cats[$c] } | Sort-Object)
  $rows += [pscustomobject]@{ category=$c; distinct_names=$sel.Count; sample=(($sel | Select-Object -First 12) -join ', ') }
}
$rows | Export-Csv "$OutDir\pb_object_counts_clean.csv" -NoTypeInformation -Encoding UTF8
$rows | Format-Table -AutoSize

# ---------- library families ----------
$libs = Import-Csv "$OutDir\pb_libraries.csv"
$fam = @{}
foreach ($l in $libs) {
  $n = $l.library.ToLower() -replace '\.pbd$',''
  $key = ($n -split '_')[0]
  if ($key -match '^\d') { $key = ($n -split '')[0..1] -join '' }
  if (-not $fam.ContainsKey($key)) { $fam[$key] = [pscustomobject]@{ family=$key; libraries=0; files=0; bytes=0 } }
  $fam[$key].libraries++
  $fam[$key].files += [int]$l.copies
  $fam[$key].bytes += [int64]$l.bytes
}
$fam.Values | Sort-Object -Property libraries -Descending | Export-Csv "$OutDir\pb_library_families.csv" -NoTypeInformation -Encoding UTF8
"--- library families ---"
$fam.Values | Sort-Object -Property libraries -Descending | Select-Object -First 20 | Format-Table -AutoSize

# ---------- schema ----------
$schema = Import-Csv 'D:\mam\export\schema.csv'
$tables = Import-Csv 'D:\mam\export\schema_tables.csv'
$fks    = Import-Csv 'D:\mam\export\schema_foreign_keys.csv'

$schema | Group-Object data_type | Sort-Object Count -Descending |
  Select-Object @{n='data_type';e={$_.Name}}, Count,
    @{n='example_lengths';e={ ($_.Group | Group-Object length_precision | Sort-Object Count -Descending | Select-Object -First 4 | ForEach-Object { "$($_.Name)x$($_.Count)" }) -join ' ' }} |
  Export-Csv "$OutDir\schema_type_histogram.csv" -NoTypeInformation -Encoding UTF8
"--- type histogram ---"
$schema | Group-Object data_type | Sort-Object Count -Descending |
  Select-Object @{n='type';e={$_.Name}}, Count | Format-Table -AutoSize

$noPk = @($tables | Where-Object { [string]::IsNullOrWhiteSpace($_.primary_key) })
$noPk | Export-Csv "$OutDir\schema_tables_without_pk.csv" -NoTypeInformation -Encoding UTF8
"tables without PK: $($noPk.Count)"
$noPk | Select-Object -First 20 | ForEach-Object { "  " + $_.table_name + " (" + $_.column_count + " cols)" }

"--- most-referenced parents ---"
$fks | Group-Object parent_table | Sort-Object Count -Descending | Select-Object -First 15 |
  ForEach-Object { "{0,3}  {1}" -f $_.Count, $_.Name }
$fks | Group-Object parent_table | Sort-Object Count -Descending |
  Select-Object @{n='parent_table';e={$_.Name}}, Count | Export-Csv "$OutDir\schema_fk_parents.csv" -NoTypeInformation -Encoding UTF8
$fks | Group-Object child_table | Sort-Object Count -Descending | Select-Object -First 12 |
  ForEach-Object { "{0,3}  {1}" -f $_.Count, $_.Name }

# ---------- postgres compatibility checks ----------
$reserved = @('user','order','group','table','column','check','default','unique','primary','references',
  'constraint','index','select','from','where','join','limit','offset','returning','desc','asc','end','start',
  'case','when','then','else','null','true','false','current_date','current_time','current_user','session_user',
  'authorization','both','leading','trailing','window','over','partition','range','rows','groups','lateral',
  'fetch','for','using','cast','array','any','all','some','exists','in','is','not','and','or','as','on','to',
  'with','without','zone','value','values','type','text','name','time','timestamp','interval','numeric','decimal',
  'char','varchar','integer','smallint','real','double','precision','date','time','position','substring','trim')
$reservedHits = @($schema | Where-Object { $reserved -contains $_.column_name.ToLower() } |
  Select-Object table_name, column_name, data_type)
$reservedHits | Export-Csv "$OutDir\schema_postgres_reserved_columns.csv" -NoTypeInformation -Encoding UTF8
"PG reserved-word column names: $($reservedHits.Count) across $(@($reservedHits | Group-Object column_name).Count) distinct names"
$reservedHits | Group-Object column_name | Sort-Object Count -Descending | Select-Object -First 12 |
  ForEach-Object { "  {0,-16} {1}" -f $_.Name, $_.Count }

$maxLen = @($schema | Where-Object { $_.data_type -in @('char','varchar','long varchar') } |
  Select-Object table_name, column_name, data_type, @{n='len';e={[int]$_.length_precision}})
$big = @($maxLen | Where-Object { $_.len -gt 4000 })
"char/varchar columns > 4000 chars: $($big.Count)"
$big | Select-Object -First 10 | ForEach-Object { "  $($_.table_name).$($_.column_name) $($_.data_type)($($_.len))" }
"max char/varchar length: $(($maxLen | Measure-Object len -Maximum).Maximum)"

# identity / key naming hints
$keyish = @($schema | Where-Object { $_.column_name -match '(?i)(^|_)(serial|id|seq|no|num|cod|code)$' })
"key-ish columns (serial/id/seq/no/num/cod/code): $($keyish.Count)"
$schema | Where-Object { $_.column_name -match '(?i)serial$' } | Group-Object column_name | Sort-Object Count -Descending |
  Select-Object -First 10 | ForEach-Object { "  {0,-28} {1}" -f $_.Name, $_.Count }

# timestamp precision sample
$schema | Where-Object { $_.data_type -eq 'timestamp' } | Select-Object -First 3 |
  ForEach-Object { "timestamp sample: $($_.table_name).$($_.column_name) len=$($_.length_precision) null=$($_.nullable) def=$($_.default_value)" }
$schema | Where-Object { $_.data_type -eq 'numeric' } | Select-Object -First 3 |
  ForEach-Object { "numeric sample: $($_.table_name).$($_.column_name) prec=$($_.length_precision) def=$($_.default_value)" }
