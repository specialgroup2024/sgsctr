<#
  unify_builds.ps1 - merge the many partial copies of the Future app into one module set.

  Why: D:\mam holds several build folders (future Elshamy\future25, future_25,
  future_25 old, future_25-Special, ..., plus the 2026 subset copied from FS). None is a
  superset. This script builds a per-module version matrix, picks the newest copy of each
  library, reports conflicts, and can materialise a unified folder.

  Selection rule (deterministic):
    1. newest LastWriteTime wins;
    2. if dates tie, the hash shared by most folders wins (consensus);
    3. final tie-break: folder path, alphabetical, for reproducibility.

  Outputs (to -OutDir):
    module_matrix.csv     one row per file per folder (date, size, sha256 prefix)
    module_winners.csv    chosen copy per module, with alternatives count
    module_conflicts.csv  modules that exist in more than one distinct content
    unify_summary.json    totals

  Run:
    powershell -NoProfile -ExecutionPolicy Bypass -File unify_builds.ps1 -Materialize
#>
param(
  [string]$Root   = 'D:\mam',
  [string]$OutDir = 'D:\mam\migration\data\unified',
  [string]$Target = 'D:\mam\builds\unified',
  [switch]$Materialize
)

$ErrorActionPreference = 'Stop'
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

# build folders: any directory with *.pbd, excluding docs and the unified output
$buildDirs = Get-ChildItem -LiteralPath $Root -Recurse -Directory -ErrorAction SilentlyContinue |
  Where-Object {
    $_.FullName -notlike "$Root\migration*" -and
    $_.FullName -notlike "$Target*" -and
    (Get-ChildItem -LiteralPath $_.FullName -File -Filter '*.pbd' -ErrorAction SilentlyContinue)
  } | Sort-Object FullName

$rows = New-Object System.Collections.Generic.List[object]
foreach ($d in $buildDirs) {
  foreach ($f in (Get-ChildItem -LiteralPath $d.FullName -File -Filter '*.pbd' -ErrorAction SilentlyContinue)) {
    $h = (Get-FileHash -LiteralPath $f.FullName -Algorithm SHA256).Hash.ToLower()
    $rows.Add([pscustomobject]@{
      module   = $f.Name
      folder   = $d.FullName.Substring($Root.Length).TrimStart('\')
      date     = $f.LastWriteTime
      size     = $f.Length
      hash     = $h.Substring(0,12)
      path     = $f.FullName
    })
  }
}

$rows | Sort-Object module, date -Descending |
  Select-Object module, folder, @{n='date';e={$_.date.ToString('yyyy-MM-dd')}}, size, hash |
  Export-Csv (Join-Path $OutDir 'module_matrix.csv') -NoTypeInformation -Encoding UTF8

$winners = New-Object System.Collections.Generic.List[object]
$conflicts = New-Object System.Collections.Generic.List[object]

foreach ($g in ($rows | Group-Object module | Sort-Object Name)) {
  $variants = @($g.Group | Group-Object hash)
  $counts = @{}
  foreach ($v in $variants) { $counts[$v.Name] = $v.Count }

  $ordered = $g.Group | Sort-Object @{e='date';Descending=$true}, @{e={$counts[$_.hash]};Descending=$true}, @{e='folder';Descending=$false}
  $w = $ordered | Select-Object -First 1

  $winners.Add([pscustomobject]@{
    module      = $g.Name
    folder      = $w.folder
    date        = $w.date.ToString('yyyy-MM-dd')
    size        = $w.size
    hash        = $w.hash
    copies      = $g.Count
    variants    = $variants.Count
    source      = $w.path
  })

  if ($variants.Count -gt 1) {
    foreach ($v in $variants) {
      $first = $v.Group | Sort-Object date -Descending | Select-Object -First 1
      $conflicts.Add([pscustomobject]@{
        module   = $g.Name
        hash     = $v.Name
        variant_date = $first.date.ToString('yyyy-MM-dd')
        variant_size = $first.size
        folders  = ($v.Group.folder -join '; ')
      })
    }
  }
}

$winners | Sort-Object module | Export-Csv (Join-Path $OutDir 'module_winners.csv') -NoTypeInformation -Encoding UTF8
$conflicts | Sort-Object module, variant_date -Descending | Export-Csv (Join-Path $OutDir 'module_conflicts.csv') -NoTypeInformation -Encoding UTF8

if ($Materialize) {
  New-Item -ItemType Directory -Force -Path $Target | Out-Null
  foreach ($w in $winners) {
    Copy-Item -LiteralPath $w.source -Destination (Join-Path $Target $w.module) -Force
  }
  Get-ChildItem -LiteralPath $Target -File | Select-Object Name, Length, LastWriteTime |
    Export-Csv (Join-Path $OutDir 'unified_files.csv') -NoTypeInformation -Encoding UTF8
}

$summary = [ordered]@{
  generated        = (Get-Date).ToString('s')
  build_folders    = $buildDirs.Count
  module_names     = $winners.Count
  file_copies      = $rows.Count
  conflicted_modules = ($conflicts | Select-Object -ExpandProperty module -Unique).Count
  materialised     = [bool]$Materialize
  target           = if ($Materialize) { $Target } else { $null }
}
$summary | ConvertTo-Json | Set-Content (Join-Path $OutDir 'unify_summary.json') -Encoding UTF8
$summary.GetEnumerator() | ForEach-Object { "{0,-20} {1}" -f $_.Key, $_.Value }
