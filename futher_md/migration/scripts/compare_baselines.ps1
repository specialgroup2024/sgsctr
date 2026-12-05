<#
  compare_baselines.ps1 - diff two catalogue baselines (e.g. the pre-2021 local
  build vs the 2026 build copied from host FS).

  Inputs (both directories are catalogue output dirs):
    <dir>/screen_catalog.csv
    <dir>/menu_catalog.csv
    <dir>/event_catalog.csv

  Outputs (written to -OutDir, default = NewDir):
    baseline_diff_summary.json
    screens_added.csv / screens_removed.csv
    menus_added.csv / menus_removed.csv
    events_added.csv / events_removed.csv
    modules_diff.csv

  Run:
    powershell -NoProfile -ExecutionPolicy Bypass -File compare_baselines.ps1 `
      -OldDir 'D:\mam\migration\data' `
      -NewDir 'D:\mam\migration\data\baseline_2026'
#>
param(
  [Parameter(Mandatory=$true)][string]$OldDir,
  [Parameter(Mandatory=$true)][string]$NewDir,
  [string]$OutDir
)

$ErrorActionPreference = 'Stop'
if (-not $OutDir) { $OutDir = $NewDir }
$OldDir = [IO.Path]::GetFullPath($OldDir)
$NewDir = [IO.Path]::GetFullPath($NewDir)
$OutDir = [IO.Path]::GetFullPath($OutDir)
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

function Load([string]$dir, [string]$name) {
  $p = Join-Path $dir $name
  if (-not (Test-Path $p)) { throw "missing $p" }
  Import-Csv -LiteralPath $p
}

$oldScreens = Load $OldDir 'screen_catalog.csv'
$newScreens = Load $NewDir 'screen_catalog.csv'
$oldMenus   = Load $OldDir 'menu_catalog.csv'
$newMenus   = Load $NewDir 'menu_catalog.csv'
$oldEvents  = Load $OldDir 'event_catalog.csv'
$newEvents  = Load $NewDir 'event_catalog.csv'

function KeySet($rows, [string]$keyProp) {
  $h = @{}
  foreach ($r in $rows) { $h[$r.$keyProp] = $r }
  return $h
}

$oS = KeySet $oldScreens 'window'; $nS = KeySet $newScreens 'window'
$oM = KeySet $oldMenus 'menu';     $nM = KeySet $newMenus 'menu'

$screensAdded   = @($nS.Keys | Where-Object { -not $oS.ContainsKey($_) } | Sort-Object)
$screensRemoved = @($oS.Keys | Where-Object { -not $nS.ContainsKey($_) } | Sort-Object)
$menusAdded     = @($nM.Keys | Where-Object { -not $oM.ContainsKey($_) } | Sort-Object)
$menusRemoved   = @($oM.Keys | Where-Object { -not $nM.ContainsKey($_) } | Sort-Object)

$screensAdded   | ForEach-Object { $nS[$_] } | Export-Csv (Join-Path $OutDir 'screens_added.csv')   -NoTypeInformation -Encoding UTF8
$screensRemoved | ForEach-Object { $oS[$_] } | Export-Csv (Join-Path $OutDir 'screens_removed.csv') -NoTypeInformation -Encoding UTF8
$menusAdded     | ForEach-Object { $nM[$_] } | Export-Csv (Join-Path $OutDir 'menus_added.csv')     -NoTypeInformation -Encoding UTF8
$menusRemoved   | ForEach-Object { $oM[$_] } | Export-Csv (Join-Path $OutDir 'menus_removed.csv')   -NoTypeInformation -Encoding UTF8

# events are keyed by library + event
function EventKeys($rows) {
  $h = @{}
  foreach ($r in $rows) { $h["$($r.library)|$($r.event)"] = $r }
  return $h
}
$oE = EventKeys $oldEvents; $nE = EventKeys $newEvents
$eventsAdded   = @($nE.Keys | Where-Object { -not $oE.ContainsKey($_) } | Sort-Object)
$eventsRemoved = @($oE.Keys | Where-Object { -not $nE.ContainsKey($_) } | Sort-Object)
$eventsAdded   | ForEach-Object { $nE[$_] } | Export-Csv (Join-Path $OutDir 'events_added.csv')   -NoTypeInformation -Encoding UTF8
$eventsRemoved | ForEach-Object { $oE[$_] } | Export-Csv (Join-Path $OutDir 'events_removed.csv') -NoTypeInformation -Encoding UTF8

# module-level counts
$mods = @{}
foreach ($r in $oldScreens) {
  $k = $r.module_guess
  if (-not $mods.ContainsKey($k)) { $mods[$k] = [ordered]@{ module=$k; old=0; new=0 } }
  $mods[$k].old++
}
foreach ($r in $newScreens) {
  $k = $r.module_guess
  if (-not $mods.ContainsKey($k)) { $mods[$k] = [ordered]@{ module=$k; old=0; new=0 } }
  $mods[$k].new++
}
$modRows = $mods.Values | ForEach-Object {
  [pscustomobject]@{ module=$_.module; screens_old=$_.old; screens_new=$_.new; delta=($_.new - $_.old) }
} | Sort-Object module
$modRows | Export-Csv (Join-Path $OutDir 'modules_diff.csv') -NoTypeInformation -Encoding UTF8

$summary = [ordered]@{
  generated        = (Get-Date).ToString('s')
  old_dir          = $OldDir
  new_dir          = $NewDir
  screens_old      = $oldScreens.Count
  screens_new      = $newScreens.Count
  screens_added    = $screensAdded.Count
  screens_removed  = $screensRemoved.Count
  menus_old        = $oldMenus.Count
  menus_new        = $newMenus.Count
  menus_added      = $menusAdded.Count
  menus_removed    = $menusRemoved.Count
  events_old       = $oldEvents.Count
  events_new       = $newEvents.Count
  events_added     = $eventsAdded.Count
  events_removed   = $eventsRemoved.Count
}
$summary | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $OutDir 'baseline_diff_summary.json') -Encoding UTF8

$summary.GetEnumerator() | ForEach-Object { "{0,-16} {1}" -f $_.Key, $_.Value }
