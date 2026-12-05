<#
  gen_load_order.ps1 - derive a foreign-key-safe load order for the 315 tables.

  Output:
    data/etl_load_order.csv   position, table, parent_count, child_count, note
    data/etl_load_order.sql   the same order as commented steps, plus a truncate order

  Algorithm: Kahn topological sort over parent -> child edges. Self-references are
  ignored (a row can reference another row in the same table; load the table, then
  re-check the self-FK). Any remaining cycle is reported, not silently dropped.

  Run: powershell -NoProfile -ExecutionPolicy Bypass -File gen_load_order.ps1
#>
param(
  [string]$DataDir = (Join-Path $PSScriptRoot '..\data'),
  [string]$SchemaDir
)
$ErrorActionPreference = 'Stop'
if (-not $SchemaDir) { $SchemaDir = Join-Path $DataDir 'schema' }

$tables = Import-Csv (Join-Path $SchemaDir 'schema_tables.csv')
$fks    = Import-Csv (Join-Path $SchemaDir 'schema_foreign_keys.csv')

$names = @{}
foreach ($t in $tables) { $names[$t.table_name] = $true }

$children = @{}   # parent -> set of children
$indegree = @{}   # child -> number of distinct parents
$parentCount = @{}
$childCount = @{}
foreach ($t in $tables) {
  $children[$t.table_name] = New-Object System.Collections.Generic.HashSet[string]
  $indegree[$t.table_name] = 0
  $parentCount[$t.table_name] = 0
  $childCount[$t.table_name] = 0
}

$edges = New-Object System.Collections.Generic.HashSet[string]
foreach ($fk in $fks) {
  $p = $fk.parent_table
  $c = $fk.child_table
  if ($p -eq $c) { continue }                     # self-reference: handled after load
  if (-not $names.ContainsKey($p) -or -not $names.ContainsKey($c)) {
    Write-Warning "FK $($fk.constraint_name) references an unknown table: $p -> $c"
    continue
  }
  $key = "$p|$c"
  if ($edges.Add($key)) {
    [void]$children[$p].Add($c)
    $indegree[$c] = $indegree[$c] + 1
    $parentCount[$c] = $parentCount[$c] + 1
    $childCount[$p] = $childCount[$p] + 1
  }
}

# Kahn, with deterministic alphabetical order inside each wave.
$ready = New-Object System.Collections.Generic.SortedSet[string]
foreach ($t in $tables) {
  if ($indegree[$t.table_name] -eq 0) { [void]$ready.Add($t.table_name) }
}

$order = New-Object System.Collections.ArrayList
while ($ready.Count -gt 0) {
  $t = $ready.Min
  [void]$ready.Remove($t)
  [void]$order.Add($t)
  foreach ($c in ($children[$t] | Sort-Object)) {
    $indegree[$c] = $indegree[$c] - 1
    if ($indegree[$c] -eq 0) { [void]$ready.Add($c) }
  }
}

$cycles = @($tables | Where-Object { $indegree[$_.table_name] -gt 0 } | ForEach-Object { $_.table_name })

# Find a few concrete cycle paths among the remaining nodes (for the report).
$adj = @{}
foreach ($t in $tables) { $adj[$t.table_name] = New-Object System.Collections.Generic.List[string] }
foreach ($e in $edges) {
  $parts = $e -split '\|'
  if ($adj.ContainsKey($parts[0])) { [void]$adj[$parts[0]].Add($parts[1]) }
}
$cyclePaths = New-Object System.Collections.ArrayList
$color = @{}   # 0 unvisited, 1 in-stack, 2 done
foreach ($t in $tables) { $color[$t.table_name] = 0 }
$stack = New-Object System.Collections.Generic.List[string]
function Find-Cycle([string]$node) {
  if ($cyclePaths.Count -ge 3) { return }
  $color[$node] = 1
  [void]$stack.Add($node)
  foreach ($nxt in $adj[$node]) {
    if ($cyclePaths.Count -ge 3) { break }
    if ($color[$nxt] -eq 1) {
      $idx = $stack.IndexOf($nxt)
      if ($idx -ge 0) {
        $path = @($stack.GetRange($idx, $stack.Count - $idx)) + $nxt
        [void]$cyclePaths.Add(($path -join ' -> '))
      }
    } elseif ($color[$nxt] -eq 0) {
      Find-Cycle $nxt
    }
  }
  [void]$stack.RemoveAt($stack.Count - 1)
  $color[$node] = 2
}
foreach ($t in $tables) {
  if ($cyclePaths.Count -ge 3) { break }
  if ($color[$t.table_name] -eq 0) { Find-Cycle $t.table_name }
}

$rows = New-Object System.Collections.ArrayList
$i = 0
foreach ($t in $order) {
  $i++
  $note = if ($parentCount[$t] -eq 0) { 'root (no FK parents)' } else { '' }
  [void]$rows.Add([pscustomobject]@{
    position     = $i
    table_name   = $t
    parent_count = $parentCount[$t]
    child_count  = $childCount[$t]
    note         = $note
  })
}
foreach ($t in $cycles) {
  $i++
  [void]$rows.Add([pscustomobject]@{
    position     = $i
    table_name   = $t
    parent_count = $parentCount[$t]
    child_count  = $childCount[$t]
    note         = 'in FK cycle: load with FK checks deferred'
  })
}
$rows | Export-Csv (Join-Path $DataDir 'etl_load_order.csv') -NoTypeInformation -Encoding UTF8

$sql = New-Object System.Collections.ArrayList
[void]$sql.Add('-- FK-safe load order derived from data/schema/schema_foreign_keys.csv.')
[void]$sql.Add('-- Load tables in ascending position; self-referencing FKs are checked after the table load.')
[void]$sql.Add("-- Acyclic tables first: $($order.Count) / $($tables.Count).")
if ($cycles.Count) {
  [void]$sql.Add("-- WARNING: $($cycles.Count) tables form FK cycles. A strict topological order does not exist.")
  [void]$sql.Add('-- Load those with FK checks deferred, or insert then update the cyclic columns:')
  [void]$sql.Add('--   SET session_replication_role = replica;   -- PostgreSQL, superuser only')
  [void]$sql.Add('--   ... load ...')
  [void]$sql.Add('--   SET session_replication_role = origin;')
  [void]$sql.Add('-- Example cycles:')
  foreach ($p in $cyclePaths) { [void]$sql.Add("--   $p") }
}
[void]$sql.Add('')
$n = 0
foreach ($t in $order) {
  $n++
  [void]$sql.Add(("-- {0,3}. {1}" -f $n, $t))
}
if ($cycles.Count) {
  [void]$sql.Add('')
  [void]$sql.Add('-- Cyclic group (load with constraints deferred, or insert then update the cyclic columns):')
  foreach ($t in $cycles) { [void]$sql.Add("--   $t") }
}
[void]$sql.Add('')
[void]$sql.Add('-- Truncate in reverse load order (children first):')
$rev = $order.ToArray()
[array]::Reverse($rev)
foreach ($t in $rev) { [void]$sql.Add("--   TRUNCATE TABLE ""$t"";") }

[IO.File]::WriteAllText((Join-Path $DataDir 'etl_load_order.sql'), (($sql -join "`r`n") + "`r`n"), (New-Object Text.UTF8Encoding($false)))

Write-Host "tables: $($tables.Count); ordered: $($order.Count); cycles: $($cycles.Count)"
if ($cycles.Count) { Write-Host "cyclic: $($cycles -join ', ')" }
Write-Host "written: etl_load_order.csv, etl_load_order.sql"
