<#
  gen_pg_extras.ps1 - generate the PostgreSQL side scripts that sit next to
  schema_postgres_draft.sql:

    data/schema_indexes_postgres.sql      30 explicit indexes (26 original names, 4 renamed to avoid collisions)
    data/schema_sequences_postgres.sql    3 AUTOINCREMENT columns as owned sequences
    data/schema_defaults_manual.sql       the 16 non-literal defaults the draft dropped
    data/schema_view_postgres.sql         placeholder for the one view (definition not recoverable)
    data/reconciliation_rowcounts_postgres.sql
    data/reconciliation_rowcounts_sqlanywhere.sql
    data/validate_schema_postgres.sql

  Inputs are the snapshots in data/schema/ so the folder is self-contained.
  Run:  powershell -NoProfile -ExecutionPolicy Bypass -File gen_pg_extras.ps1
#>
param(
  [string]$DataDir = (Join-Path $PSScriptRoot '..\data'),
  [string]$SchemaDir
)
$ErrorActionPreference = 'Stop'
if (-not $SchemaDir) { $SchemaDir = Join-Path $DataDir 'schema' }

function Q([string]$n) { '"' + ($n -replace '"', '""') + '"' }
function Sql([string]$s) { if ($null -eq $s) { '' } else { $s } }

function Write-Utf8([string]$path, [string[]]$lines) {
  $dir = Split-Path -Parent $path
  New-Item -ItemType Directory -Force -Path $dir | Out-Null
  [IO.File]::WriteAllText($path, (($lines -join "`r`n") + "`r`n"), (New-Object Text.UTF8Encoding($false)))
  Write-Host ("  {0,10:N0}  {1}" -f (Get-Item $path).Length, (Split-Path $path -Leaf))
}

$tables  = Import-Csv (Join-Path $SchemaDir 'schema_tables.csv')
$columns = Import-Csv (Join-Path $SchemaDir 'schema.csv')
$fks     = Import-Csv (Join-Path $SchemaDir 'schema_foreign_keys.csv')
$indexes = Import-Csv (Join-Path $SchemaDir 'schema_indexes.csv')

# ---------------------------------------------------------------- indexes ---
# PostgreSQL index names are unique per schema; SQL Anywhere allows per-table
# reuse. Rename the collisions as <table>_<index>.
$pkMap = @{}
foreach ($t in $tables) {
  $pkMap[$t.table_name] = ((($t.primary_key -split ',') | ForEach-Object { $_.Trim().ToLowerInvariant() }) -join ',')
}

$seen = @{}
$ixLines = New-Object System.Collections.ArrayList
[void]$ixLines.Add('-- PostgreSQL indexes generated from data/schema/schema_indexes.csv (30 entries).')
[void]$ixLines.Add('-- Primary-key indexes are created by the PRIMARY KEY constraints in schema_postgres_draft.sql.')
[void]$ixLines.Add('-- The 7 entries whose columns exactly duplicate a primary key are kept below as comments')
[void]$ixLines.Add('-- (they are redundant in PostgreSQL and may be enabled only if a measured need appears).')
[void]$ixLines.Add('-- AUTOINCREMENT was converted to a sequence default; see schema_sequences_postgres.sql.')
[void]$ixLines.Add('')
[void]$ixLines.Add('BEGIN;')
[void]$ixLines.Add('')
$renamed = New-Object System.Collections.ArrayList
$created = 0
$skipped = 0
foreach ($ix in $indexes) {
  $name = $ix.index_name
  if ($seen.ContainsKey($name)) {
    $new = ($ix.table_name + '_' + $name)
    [void]$renamed.Add("$name -> $new (on $($ix.table_name))")
    $name = $new
  }
  $seen[$name] = $true
  $cols = ($ix.columns -split ',') | ForEach-Object { Q $_.Trim() }
  $unique = if ($ix.is_unique -eq 'True') { 'UNIQUE ' } else { '' }
  $colsKey = ((($ix.columns -split ',') | ForEach-Object { $_.Trim().ToLowerInvariant() }) -join ',')
  if ($pkMap[$ix.table_name] -eq $colsKey) {
    [void]$ixLines.Add(("-- {0}INDEX {1} ON {2} ({3});   -- duplicates PRIMARY KEY" -f $unique, (Q $name), (Q $ix.table_name), ($cols -join ', ')))
    $skipped++
  } else {
    [void]$ixLines.Add(("CREATE {0}INDEX {1} ON {2} ({3});" -f $unique, (Q $name), (Q $ix.table_name), ($cols -join ', ')))
    $created++
  }
}
[void]$ixLines.Add('')
[void]$ixLines.Add('COMMIT;')
Write-Utf8 (Join-Path $DataDir 'schema_indexes_postgres.sql') $ixLines
if ($renamed.Count) { Write-Host "  renamed: $($renamed -join '; ')" }
Write-Host "  indexes created: $created, redundant (commented): $skipped"

# -------------------------------------------------------------- sequences ---
$auto = $columns | Where-Object { $_.default_value -eq 'autoincrement' }
$seqLines = New-Object System.Collections.ArrayList
[void]$seqLines.Add('-- SQL Anywhere AUTOINCREMENT -> PostgreSQL sequence default.')
[void]$seqLines.Add('-- The draft keeps the original double precision type; only the value source changes.')
[void]$seqLines.Add('-- Load order matters: load the rows, then set each sequence to max(column)+1.')
[void]$seqLines.Add('--   SELECT setval(''seq_<table>_<column>'', COALESCE((SELECT max("<column>") FROM "<table>"), 0) + 1, false);')
[void]$seqLines.Add('-- (3 columns found in the recovered schema.)')
[void]$seqLines.Add('')
[void]$seqLines.Add('BEGIN;')
[void]$seqLines.Add('')
foreach ($c in $auto) {
  $seq = ('seq_{0}_{1}' -f $c.table_name, $c.column_name)
  [void]$seqLines.Add(("CREATE SEQUENCE {0};" -f (Q $seq)))
  [void]$seqLines.Add(("ALTER TABLE {0} ALTER COLUMN {1} SET DEFAULT nextval('{2}');" -f (Q $c.table_name), (Q $c.column_name), $seq))
  [void]$seqLines.Add(("ALTER SEQUENCE {0} OWNED BY {1}.{2};" -f (Q $seq), (Q $c.table_name), (Q $c.column_name)))
  [void]$seqLines.Add('')
}
[void]$seqLines.Add('COMMIT;')
Write-Utf8 (Join-Path $DataDir 'schema_sequences_postgres.sql') $seqLines

# --------------------------------------------------------- manual defaults ---
# The draft deliberately dropped every default that is not a plain literal.
$special = $columns | Where-Object { $_.default_value -in @('current timestamp', 'timestamp', 'today(*)') }
$defLines = New-Object System.Collections.ArrayList
[void]$defLines.Add('-- Non-literal defaults that schema_postgres_draft.sql intentionally dropped.')
[void]$defLines.Add('-- Mapping is INFERRED from SQL Anywhere 9 semantics; confirm against the live catalogue.')
[void]$defLines.Add('--   current timestamp -> CURRENT_TIMESTAMP')
[void]$defLines.Add('--   timestamp         -> CURRENT_TIMESTAMP   (SQL Anywhere DEFAULT timestamp = current date/time)')
[void]$defLines.Add('--   today(*)          -> CURRENT_DATE')
[void]$defLines.Add('')
[void]$defLines.Add('BEGIN;')
[void]$defLines.Add('')
foreach ($c in $special) {
  $expr = switch ($c.default_value) {
    'today(*)' { 'CURRENT_DATE' }
    default    { 'CURRENT_TIMESTAMP' }
  }
  [void]$defLines.Add(("ALTER TABLE {0} ALTER COLUMN {1} SET DEFAULT {2};   -- source: {3}" -f (Q $c.table_name), (Q $c.column_name), $expr, $c.default_value))
}
[void]$defLines.Add('')
[void]$defLines.Add('COMMIT;')
Write-Utf8 (Join-Path $DataDir 'schema_defaults_manual.sql') $defLines

# ------------------------------------------------------------------- view ---
$viewLines = @(
  '-- The recovered schema contains exactly one view: promotion_view.',
  '-- Its SELECT definition is NOT present in the recovered DDL, so no CREATE VIEW',
  '-- statement can be generated. This is a recorded Unknown, not an omission.',
  '--',
  '-- To close it: on the live database run',
  '--   select view_def from sys.sysview where view_name = ''promotion_view'';',
  '-- then replace this file with the real definition and translate it to PostgreSQL.',
  '--',
  '-- Consumers: search the screen/report catalogues and DataWindow SQL for',
  '--   SELECT * FROM promotion_view  /  "promotion_view"',
  '-- and confirm whether the application still uses it before migrating it.',
  ''
)
Write-Utf8 (Join-Path $DataDir 'schema_view_postgres.sql') $viewLines

# ---------------------------------------------------------- reconciliation ---
$pg = New-Object System.Collections.ArrayList
[void]$pg.Add('-- Baseline row counts for reconciliation. Run on the PostgreSQL target after load.')
[void]$pg.Add('-- Compare with reconciliation_rowcounts_sqlanywhere.sql (run on the source).')
[void]$pg.Add('-- Expected: identical table_name and rows for every table.')
[void]$pg.Add('')
[void]$pg.Add('SELECT table_name, rows FROM (')
$pgBody = New-Object System.Collections.ArrayList
foreach ($t in $tables) {
  [void]$pgBody.Add(("  SELECT '{0}' AS table_name, count(*) AS rows FROM {1}" -f $t.table_name, (Q $t.table_name)))
}
[void]$pg.Add(($pgBody -join "`r`n  UNION ALL`r`n"))
[void]$pg.Add(') t ORDER BY table_name;')
Write-Utf8 (Join-Path $DataDir 'reconciliation_rowcounts_postgres.sql') $pg

$sa = New-Object System.Collections.ArrayList
[void]$sa.Add('-- Baseline row counts for reconciliation. Run on the SQL Anywhere 9 source.')
[void]$sa.Add('-- Unquoted upper-case identifiers match the default SQL Anywhere name case.')
[void]$sa.Add('-- Compare with reconciliation_rowcounts_postgres.sql (run on the target).')
[void]$sa.Add('')
[void]$sa.Add('SELECT table_name, rows FROM (')
$saBody = New-Object System.Collections.ArrayList
foreach ($t in $tables) {
  $n = $t.table_name.ToUpperInvariant()
  [void]$saBody.Add(("  SELECT '{0}' AS table_name, count(*) AS rows FROM {1}" -f $t.table_name, $n))
}
[void]$sa.Add(($saBody -join "`r`n  UNION ALL`r`n"))
[void]$sa.Add(') t ORDER BY table_name;')
Write-Utf8 (Join-Path $DataDir 'reconciliation_rowcounts_sqlanywhere.sql') $sa

# -------------------------------------------------------------- validation ---
$expTables = $tables.Count
$expCols   = $columns.Count
$expPk     = ($tables | Where-Object { $_.primary_key -ne '' }).Count
$expFk     = $fks.Count
$expIx     = $created
$expNoPk   = ($tables | Where-Object { $_.primary_key -eq '' }).Count

$val = @(
  '-- Structural validation for the PostgreSQL target. Every row prints expected vs actual.',
  '-- Run after schema_postgres_draft.sql, schema_indexes_postgres.sql and schema_sequences_postgres.sql.',
  '-- "ok" = true means the loaded schema matches the recovered source schema.',
  '',
  'WITH expected(name, value) AS (',
  "  VALUES ('tables',               $expTables),",
  "         ('columns',              $expCols),",
  "         ('primary_keys',         $expPk),",
  "         ('foreign_keys',         $expFk),",
  "         ('explicit_indexes',     $expIx),",
  "         ('tables_without_pk',    $expNoPk)",
  '),',
  'actual(name, value) AS (',
  "  SELECT 'tables',            count(*) FROM information_schema.tables",
  "   WHERE table_schema = 'public' AND table_type = 'BASE TABLE'",
  '  UNION ALL',
  "  SELECT 'columns',           count(*) FROM information_schema.columns WHERE table_schema = 'public'",
  '  UNION ALL',
  "  SELECT 'primary_keys',      count(*) FROM pg_constraint c JOIN pg_class r ON r.oid = c.conrelid",
  "                                JOIN pg_namespace n ON n.oid = r.relnamespace",
  "   WHERE c.contype = 'p' AND n.nspname = 'public'",
  '  UNION ALL',
  "  SELECT 'foreign_keys',      count(*) FROM pg_constraint c JOIN pg_class r ON r.oid = c.conrelid",
  "                                JOIN pg_namespace n ON n.oid = r.relnamespace",
  "   WHERE c.contype = 'f' AND n.nspname = 'public'",
  '  UNION ALL',
  "  SELECT 'explicit_indexes',  count(*) FROM pg_indexes i",
  "   WHERE i.schemaname = 'public' AND i.indexname NOT LIKE 'pk_%'",
  '  UNION ALL',
  "  SELECT 'tables_without_pk', count(*) FROM information_schema.tables t",
  "   WHERE t.table_schema = 'public' AND t.table_type = 'BASE TABLE'",
  '     AND NOT EXISTS (SELECT 1 FROM pg_constraint c',
  '                      JOIN pg_class r ON r.oid = c.conrelid',
  "                      JOIN pg_namespace n ON n.oid = r.relnamespace",
  "                     WHERE c.contype = 'p' AND n.nspname = 'public'",
  '                       AND r.relname = t.table_name)',
  ')',
  'SELECT e.name, e.value AS expected, a.value AS actual, (e.value = a.value) AS ok',
  '  FROM expected e LEFT JOIN actual a USING (name)',
  ' ORDER BY e.name;',
  '',
  '-- Table-level spot checks: these must all return zero rows.',
  '-- 1) columns the source marks NOT NULL but the target allows NULL',
  '--    (compare information_schema against data/schema/schema.csv; see 03-database-postgresql.md)',
  '-- 2) foreign keys present in the source but missing in the target',
  '--    (compare data/schema/schema_foreign_keys.csv with pg_constraint)',
  '-- 3) row counts that differ from reconciliation_rowcounts_sqlanywhere.sql.',
  ''
)
Write-Utf8 (Join-Path $DataDir 'validate_schema_postgres.sql') $val

Write-Host 'done.'
