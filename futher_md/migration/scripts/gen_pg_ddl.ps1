param(
  [string]$SchemaCsv = 'D:\mam\migration\data\schema\schema.csv',
  [string]$TablesCsv = 'D:\mam\migration\data\schema\schema_tables.csv',
  [string]$FkCsv     = 'D:\mam\migration\data\schema\schema_foreign_keys.csv',
  [string]$OutFile   = 'D:\mam\migration\data\schema_postgres_draft.sql'
)
$ErrorActionPreference = 'Stop'

$schema = Import-Csv $SchemaCsv
$tables = Import-Csv $TablesCsv
$fks    = Import-Csv $FkCsv

# --- identifier quoting: PostgreSQL folds unquoted to lower case, so only quote
#     names that would not survive folding or that collide with reserved words.
$reserved = [System.Collections.Generic.HashSet[string]]::new([string[]]@(
  'all','analyse','analyze','and','any','array','as','asc','asymmetric','authorization','binary','both',
  'case','cast','check','collate','collation','column','concurrently','constraint','create','cross',
  'current_catalog','current_date','current_role','current_schema','current_time','current_timestamp',
  'current_user','default','deferrable','desc','distinct','do','else','end','except','false','fetch','for',
  'foreign','freeze','from','full','grant','group','having','ilike','in','initially','inner','intersect',
  'into','is','isnull','join','lateral','leading','left','like','limit','localtime','localtimestamp',
  'natural','not','notnull','null','offset','on','only','or','order','outer','overlaps','placing','primary',
  'references','returning','right','select','session_user','similar','some','symmetric','table','tablesample',
  'then','to','trailing','true','union','unique','user','using','variadic','verbose','when','where','window',
  'with','time','type','name','value','values','text','timestamp','date','interval','numeric','decimal'
))

function Q([string]$name) {
  if ($name -cmatch '^[a-z_][a-z0-9_]*$' -and -not $reserved.Contains($name)) { return $name }
  return '"' + ($name -replace '"','""') + '"'
}

function PgType($row) {
  $t = [string]$row.data_type
  $len = [string]$row.length_precision
  switch ($t) {
    'char'         { if ($len) { return "char($len)" } else { return 'char(1)' } }
    'varchar'      { if ($len) { return "varchar($len)" } else { return 'varchar' } }
    'long varchar' { return 'text' }
    'numeric'      { if ($len) { return "numeric($len)" } else { return 'numeric' } }
    'decimal'      { if ($len) { return "decimal($len)" } else { return 'decimal' } }
    'double'       { return 'double precision' }
    'real'         { return 'real' }
    'integer'      { return 'integer' }
    'smallint'     { return 'smallint' }
    'date'         { return 'date' }
    'time'         { return 'time' }
    'timestamp'    { return 'timestamp' }
    'datetime'     { return 'timestamp' }
    default        { return $t }
  }
}

# defaults: only admit literals we can reason about; everything else is reported.
function PgDefault([string]$v) {
  if ([string]::IsNullOrWhiteSpace($v)) { return $null }
  $s = $v.Trim()
  if ($s -match '(?i)autoincrement|identity|newid|uuid|timestamp|getdate|now\(|current_') { return @{ kind='skip'; reason='expression' } }
  if ($s -match '^-?\d+(\.\d+)?$') { return @{ kind='sql'; value=$s } }
  if ($s -match "^'(?:[^']|'')*'$") { return @{ kind='sql'; value=$s } }
  return @{ kind='skip'; reason='unparsed' }
}

$byTable = @{}
foreach ($r in $schema) {
  if (-not $byTable.ContainsKey($r.table_name)) { $byTable[$r.table_name] = New-Object System.Collections.ArrayList }
  [void]$byTable[$r.table_name].Add($r)
}

$sb = New-Object System.Text.StringBuilder
$stats = [ordered]@{ tables=0; columns=0; pk=0; noPk=0; fk=0; defaultsIncluded=0; defaultsSkipped=0; identityDefaults=0 }

[void]$sb.AppendLine('-- PostgreSQL draft DDL generated from recovered SQL Anywhere schema')
[void]$sb.AppendLine('-- Source : D:\mam\export\schema.csv (4,997 columns), schema_foreign_keys.csv (473 FKs)')
[void]$sb.AppendLine('-- Status : DRAFT. Review defaults, nullability and key generation before production use.')
[void]$sb.AppendLine('-- Notes  : defaults are emitted only when they are plain literals; other defaults were dropped.')
[void]$sb.AppendLine('--          CHAR(n) is kept for padding-compatible behaviour; review after app testing.')
[void]$sb.AppendLine('')
[void]$sb.AppendLine('BEGIN;')
[void]$sb.AppendLine('')

foreach ($t in ($byTable.Keys | Sort-Object)) {
  $cols = @($byTable[$t] | Sort-Object { [int]$_.ordinal })
  $pk = @($cols | Where-Object { $_.is_primary_key -eq 'YES' } | Sort-Object { [int]$_.ordinal })
  $stats.tables++
  [void]$sb.AppendLine("-- $t ($($cols.Count) columns)")
  [void]$sb.AppendLine("CREATE TABLE $(Q $t) (")
  $lines = @()
  foreach ($c in $cols) {
    $stats.columns++
    $def = ''
    $d = PgDefault $c.default_value
    if ($d) {
      if ($d.kind -eq 'sql') { $def = " DEFAULT $($d.value)"; $stats.defaultsIncluded++ }
      else {
        $stats.defaultsSkipped++
        if ($d.reason -eq 'expression') { $stats.identityDefaults++ }
        $def = " /* default dropped: $($c.default_value) */"
      }
    }
    $null_ = if ($c.nullable -eq 'NO') { ' NOT NULL' } else { '' }
    $lines += "    $(Q $c.column_name) $(PgType $c)$null_$def"
  }
  if ($pk.Count) {
    $stats.pk++
    $lines += "    CONSTRAINT $(Q ('pk_' + $t)) PRIMARY KEY ($((@($pk | ForEach-Object { Q $_.column_name })) -join ', '))"
  } else {
    $stats.noPk++
  }
  [void]$sb.AppendLine(($lines -join ",`n"))
  [void]$sb.AppendLine(');')
  [void]$sb.AppendLine('')
}

[void]$sb.AppendLine('-- Foreign keys are added after every table exists (dependency-safe order).')
foreach ($fk in $fks) {
  $cc = @($fk.child_columns -split '\s*,\s*' | Where-Object { $_ } | ForEach-Object { Q $_ })
  $pc = @($fk.parent_columns -split '\s*,\s*' | Where-Object { $_ } | ForEach-Object { Q $_ })
  if (-not $cc.Count -or -not $pc.Count) { continue }
  $stats.fk++
  [void]$sb.AppendLine("ALTER TABLE $(Q $fk.child_table) ADD CONSTRAINT $(Q $fk.constraint_name) FOREIGN KEY ($($cc -join ', ')) REFERENCES $(Q $fk.parent_table) ($($pc -join ', '));")
}
[void]$sb.AppendLine('')
[void]$sb.AppendLine('COMMIT;')
[void]$sb.AppendLine('')
[void]$sb.AppendLine('-- Tables without a declared primary key (add a surrogate key or accept heap semantics):')
foreach ($t in ($byTable.Keys | Sort-Object)) {
  $cols = @($byTable[$t])
  if (-not (@($cols | Where-Object { $_.is_primary_key -eq 'YES' }).Count)) { [void]$sb.AppendLine("--   $t") }
}

$dir = Split-Path $OutFile -Parent
New-Item -ItemType Directory -Force -Path $dir | Out-Null
[IO.File]::WriteAllText($OutFile, $sb.ToString(), (New-Object Text.UTF8Encoding($false)))
$stats | ConvertTo-Json | Set-Content "$dir\schema_postgres_draft_stats.json" -Encoding UTF8
$stats.GetEnumerator() | ForEach-Object { "{0,-18} {1}" -f $_.Key, $_.Value }
"written: $OutFile ($([IO.File]::ReadAllBytes($OutFile).Length) bytes)"
