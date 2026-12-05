<#
  probe_live.ps1 - READ-ONLY inventory of a live SQL Anywhere 9 database.

  The SQL Anywhere 9 ODBC driver is 32-bit, so run this with 32-bit PowerShell:
    C:\Windows\SysWOW64\WindowsPowerShell\v1.0\powershell.exe -File probe_live.ps1 ...

  It only issues SELECT statements. It never writes to the database.

  Output (one set per server) in data/live/:
    <server>_summary.csv        version, db, user, object counts, collation
    <server>_rowcounts.csv      row count per base table
    <server>_sys_systable.csv   catalogue: tables
    <server>_sys_syscolumn.csv  catalogue: columns
    <server>_sys_sysview.csv    catalogue: views (includes promotion_view DDL if present)
    <server>_sys_sysuser.csv    catalogue: users
    <server>_sys_sysuserperm.csv catalogue: user permissions (if the view exists)
    <server>_notes.txt          per-query errors (missing system views differ by build)
#>
param(
  [Parameter(Mandatory = $true)][string]$Server,
  [Parameter(Mandatory = $true)][string]$HostIp,
  [string]$Database = 'fmgret',
  [Parameter(Mandatory = $true)][string]$User,
  [Parameter(Mandatory = $true)][string]$Password,
  [int]$Port = 2638,
  [string]$OutDir
)

$ErrorActionPreference = 'Stop'
if (-not $OutDir) { $OutDir = Join-Path $PSScriptRoot '..\data\live' }
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

Add-Type -AssemblyName System.Data
$cs = "Driver={Adaptive Server Anywhere 9.0};UID=$User;PWD=$Password;ENG=$Server;DBN=$Database;LINKS=tcpip(Host=$HostIp;Port=$Port);DisableBind=1"
$cn = New-Object System.Data.Odbc.OdbcConnection $cs
$cn.Open()
Write-Host "connected to $Server/$Database as $User"

$notes = New-Object System.Collections.ArrayList

function Get-Data([string]$sql) {
  $cmd = $cn.CreateCommand()
  $cmd.CommandText = $sql
  $cmd.CommandTimeout = 300
  $dt = New-Object System.Data.DataTable
  $da = New-Object System.Data.Odbc.OdbcDataAdapter $cmd
  [void]$da.Fill($dt)
  return $dt
}

function Save-Data([string]$sql, [string]$file) {
  try {
    $dt = Get-Data $sql
    $dt | Export-Csv (Join-Path $OutDir $file) -NoTypeInformation -Encoding UTF8
    Write-Host ("  {0,-32} {1} rows" -f $file, $dt.Rows.Count)
    return $dt
  } catch {
    [void]$notes.Add("$file :: $($_.Exception.Message)")
    Write-Host ("  {0,-32} FAILED: {1}" -f $file, $_.Exception.Message)
    return $null
  }
}

# ---- summary -------------------------------------------------------------
$version = ''; $dbname = ''; $username = ''
try {
  $dt = Get-Data "select @@version as version, db_name() as db, user_name() as usr"
  if ($dt.Rows.Count) {
    $version = [string]$dt.Rows[0]['version']
    $dbname  = [string]$dt.Rows[0]['db']
    $username = [string]$dt.Rows[0]['usr']
  }
} catch { [void]$notes.Add("summary :: $($_.Exception.Message)") }

$collation = ''
foreach ($q in @("select connection_property('collation') as c", "select db_property('Collation') as c", "select db_property('collation') as c")) {
  try {
    $dt = Get-Data $q
    if ($dt.Rows.Count -and $dt.Rows[0]['c'] -ne $null -and [string]$dt.Rows[0]['c'] -ne '') {
      $collation = [string]$dt.Rows[0]['c']; break
    }
  } catch { }
}

$tableCount = ''; $viewCount = ''; $userCount = ''
try { $tableCount = [string](Get-Data "select count(*) as n from sys.systable where table_type = 'BASE'").Rows[0]['n'] } catch {}
try { $viewCount  = [string](Get-Data "select count(*) as n from sys.systable where table_type = 'VIEW'").Rows[0]['n'] } catch {}
try { $userCount  = [string](Get-Data "select count(*) as n from sys.sysuser").Rows[0]['n'] } catch {}

[pscustomobject]@{
  server       = $Server
  host         = $HostIp
  port         = $Port
  database     = $Database
  version      = $version
  db_name      = $dbname
  login        = $username
  collation    = $collation
  table_count  = $tableCount
  view_count   = $viewCount
  user_count   = $userCount
  captured_at  = (Get-Date).ToString('s')
} | Export-Csv (Join-Path $OutDir "${Server}_summary.csv") -NoTypeInformation -Encoding UTF8

# ---- catalogues (dumped as-is; column sets differ between 9.x builds) ----
foreach ($sys in 'systable', 'syscolumn', 'sysview', 'sysuser', 'sysuserperm', 'sysindex', 'sysforeignkey') {
  [void](Save-Data "select * from sys.$sys" "${Server}_sys_$sys.csv")
}

# ---- row counts ----------------------------------------------------------
$tables = $null
try {
  $tables = Get-Data @"
select u.user_name as creator, t.table_name
  from sys.systable t
  join sys.sysuser u on u.user_id = t.creator
 where t.table_type = 'BASE'
   and t.creator <> 0
 order by 1, 2
"@
} catch {
  [void]$notes.Add("table list :: $($_.Exception.Message)")
}

$rows = @()
if ($tables) {
  $i = 0
  foreach ($r in $tables.Rows) {
    $i++
    $creator = [string]$r['creator']
    $table   = [string]$r['table_name']
    $q = 'select count(*) as n from "' + ($creator -replace '"', '""') + '"."' + ($table -replace '"', '""') + '"'
    try {
      $n = [string](Get-Data $q).Rows[0]['n']
      $rows += [pscustomobject]@{ creator = $creator; table_name = $table; rows = $n }
    } catch {
      $rows += [pscustomobject]@{ creator = $creator; table_name = $table; rows = 'ERROR: ' + $_.Exception.Message }
    }
    if (($i % 25) -eq 0) { Write-Host "  counted $i / $($tables.Rows.Count)" }
  }
}
$rows | Export-Csv (Join-Path $OutDir "${Server}_rowcounts.csv") -NoTypeInformation -Encoding UTF8
Write-Host "  row counts: $($rows.Count) tables"

$notes | Set-Content (Join-Path $OutDir "${Server}_notes.txt") -Encoding UTF8
$cn.Close()
Write-Host "done: $OutDir"
