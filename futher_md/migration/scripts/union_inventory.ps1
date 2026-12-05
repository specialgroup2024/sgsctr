<#
  union_inventory.ps1 - the functional union of every build folder under D:\mam.

  Why: unify_builds.ps1 makes a *deployable* set by taking the newest copy of each
  module. That is not the same as the *functional* set: a name that only exists in an
  older copy of a module is not carried over. This script lists every window, menu and
  event name seen anywhere, and marks whether the unified set contains it.

  Use it as the scope register for the upgrade: nothing in the union should be dropped
  from the target application without an explicit decision.

  HEURISTIC: token presence in the compiled libraries, not a proven object definition.

  Outputs (to -OutDir):
    screens_union.csv   window, in_unified, modules, folders, newest_date
    menus_union.csv     menu,   in_unified, modules, folders, newest_date
    events_union.csv    event,  in_unified, libraries, folders
    union_inventory.json

  Run:
    powershell -NoProfile -ExecutionPolicy Bypass -File union_inventory.ps1
#>
param(
  [string]$Root   = 'D:\mam',
  [string]$OutDir = 'D:\mam\migration\data\unified',
  [string]$Target = 'D:\mam\builds\unified'
)

$ErrorActionPreference = 'Stop'
$enc = [Text.Encoding]::GetEncoding(1252)
$objRx   = [regex]'(?<![A-Za-z0-9_])((?:w|m|d|ds|uo|n)_[a-z0-9_]{2,60})(?![A-Za-z0-9_])'
$eventRx = [regex]'\+((?:ue_)[a-z0-9_]{1,50})'
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

$buildDirs = Get-ChildItem -LiteralPath $Root -Recurse -Directory -ErrorAction SilentlyContinue |
  Where-Object {
    $_.FullName -notlike "$Root\migration*" -and
    $_.FullName -notlike "$Target*" -and
    (Get-ChildItem -LiteralPath $_.FullName -File -Filter '*.pbd' -ErrorAction SilentlyContinue)
  } | Sort-Object FullName

function Scan([string]$path) {
  $s = $enc.GetString([IO.File]::ReadAllBytes($path))
  $objs = [System.Collections.Generic.HashSet[string]]::new()
  foreach ($m in $objRx.Matches($s))   { [void]$objs.Add($m.Groups[1].Value) }
  $evs  = [System.Collections.Generic.HashSet[string]]::new()
  foreach ($m in $eventRx.Matches($s)) { [void]$evs.Add($m.Groups[1].Value) }
  return [pscustomobject]@{ objects = $objs; events = $evs }
}

# token -> provenance
$objProv = @{}
$evProv  = @{}
$folderOf = @{}

foreach ($d in $buildDirs) {
  $folder = $d.FullName.Substring($Root.Length).TrimStart('\')
  foreach ($f in (Get-ChildItem -LiteralPath $d.FullName -File -Filter '*.pbd' -ErrorAction SilentlyContinue)) {
    $scan = $null
    try { $scan = Scan $f.FullName } catch { continue }
    $module = $f.Name
    $date = $f.LastWriteTime.ToString('yyyy-MM-dd')
    if ($scan.objects) {
      foreach ($o in $scan.objects) {
        if (-not $objProv.ContainsKey($o)) { $objProv[$o] = New-Object System.Collections.ArrayList }
        [void]$objProv[$o].Add([pscustomobject]@{ folder=$folder; module=$module; date=$date })
      }
    }
    if ($scan.events) {
      foreach ($e in $scan.events) {
        if (-not $evProv.ContainsKey($e)) { $evProv[$e] = New-Object System.Collections.ArrayList }
        [void]$evProv[$e].Add([pscustomobject]@{ folder=$folder; module=$module; date=$date })
      }
    }
  }
}

# what the unified folder actually contains
$unifiedObjs = [System.Collections.Generic.HashSet[string]]::new()
$unifiedEvs  = [System.Collections.Generic.HashSet[string]]::new()
foreach ($f in (Get-ChildItem -LiteralPath $Target -File -Filter '*.pbd' -ErrorAction SilentlyContinue)) {
  $scan = $null
  try { $scan = Scan $f.FullName } catch { continue }
  foreach ($o in $scan.objects) { [void]$unifiedObjs.Add($o) }
  foreach ($e in $scan.events)  { [void]$unifiedEvs.Add($e) }
}

function Rows($prov, [string]$prefix) {
  foreach ($k in ($prov.Keys | Where-Object { $_ -like "$prefix*" } | Sort-Object)) {
    $p = $prov[$k]
    [pscustomobject]@{
      name        = $k
      in_unified  = $unifiedObjs.Contains($k)
      modules     = (($p.module | Sort-Object -Unique) -join '; ')
      folders     = (($p.folder | Sort-Object -Unique) -join '; ')
      newest_date = (($p.date | Sort-Object -Descending) | Select-Object -First 1)
    }
  }
}
function EventRows($prov) {
  foreach ($k in ($prov.Keys | Sort-Object)) {
    $p = $prov[$k]
    [pscustomobject]@{
      event      = $k
      in_unified = $unifiedEvs.Contains($k)
      libraries  = (($p.module | Sort-Object -Unique) -join '; ')
      folders    = (($p.folder | Sort-Object -Unique) -join '; ')
    }
  }
}

$screens = @(Rows $objProv 'w_')
$menus   = @(Rows $objProv 'm_')
$events  = @(EventRows $evProv)

$screens | Export-Csv (Join-Path $OutDir 'screens_union.csv') -NoTypeInformation -Encoding UTF8
$menus   | Export-Csv (Join-Path $OutDir 'menus_union.csv')   -NoTypeInformation -Encoding UTF8
$events  | Export-Csv (Join-Path $OutDir 'events_union.csv')  -NoTypeInformation -Encoding UTF8

# decision register: one row per name, columns ready for SME sign-off
$register = New-Object System.Collections.Generic.List[object]
foreach ($r in $screens) {
  $register.Add([pscustomobject]@{
    kind='window'; name=$r.name; in_unified=$r.in_unified; modules=$r.modules
    folders=$r.folders; newest_date=$r.newest_date; decision=''; notes=''
  })
}
foreach ($r in $menus) {
  $register.Add([pscustomobject]@{
    kind='menu'; name=$r.name; in_unified=$r.in_unified; modules=$r.modules
    folders=$r.folders; newest_date=$r.newest_date; decision=''; notes=''
  })
}
foreach ($r in $events) {
  $register.Add([pscustomobject]@{
    kind='event'; name=$r.event; in_unified=$r.in_unified; modules=$r.libraries
    folders=$r.folders; newest_date=''; decision=''; notes=''
  })
}
$register | Sort-Object kind, name | Export-Csv (Join-Path $OutDir 'feature_register.csv') -NoTypeInformation -Encoding UTF8

$tot = [ordered]@{
  generated        = (Get-Date).ToString('s')
  build_folders    = $buildDirs.Count
  windows_union    = $screens.Count
  windows_unified  = @($screens | Where-Object in_unified).Count
  windows_missing  = @($screens | Where-Object { -not $_.in_unified }).Count
  menus_union      = $menus.Count
  menus_unified    = @($menus | Where-Object in_unified).Count
  menus_missing    = @($menus | Where-Object { -not $_.in_unified }).Count
  events_union     = $events.Count
  events_unified   = @($events | Where-Object in_unified).Count
  events_missing   = @($events | Where-Object { -not $_.in_unified }).Count
}
$tot | ConvertTo-Json | Set-Content (Join-Path $OutDir 'union_inventory.json') -Encoding UTF8
$tot.GetEnumerator() | ForEach-Object { "{0,-16} {1}" -f $_.Key, $_.Value }
