<#
  union_features.ps1 - find functionality that exists in some build copies but not in
  the unified (newest-wins) module set.

  Why: D:\mam holds six build folders. They are not versions of one file but branches:
  one folder is newest for mtacc, another for inv_r5, etc. A newest-wins merge can
  therefore DROP a screen or menu that only exists in an older copy of a module.
  This script measures that loss so the unified catalogue can be corrected.

  Method: same object-token regex as make_catalogs.ps1 (so names are comparable), run
  on every copy of every module. For each module it compares
    - union of tokens across all copies   (everything the business has ever shipped)
    - tokens in the winner copy            (what the unified folder now contains)
  and reports the difference.

  HEURISTIC: token presence, not a proven object definition.

  Outputs (to -OutDir):
    feature_union_summary.csv     per module: copies, variants, union tokens, winner tokens, dropped
    features_dropped.csv          module, object, winner_date, found_in (folders + dates)
    features_union_only.csv       objects seen in more than one folder (shared functionality)
    union_summary.json            totals

  Run:
    powershell -NoProfile -ExecutionPolicy Bypass -File union_features.ps1
#>
param(
  [string]$Root   = 'D:\mam',
  [string]$OutDir = 'D:\mam\migration\data\unified',
  [string]$Target = 'D:\mam\builds\unified'
)

$ErrorActionPreference = 'Stop'
$enc = [Text.Encoding]::GetEncoding(1252)
$objRx = [regex]'(?<![A-Za-z0-9_])((?:w|m|d|ds|uo|n)_[a-z0-9_]{2,60})(?![A-Za-z0-9_])'
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

$buildDirs = Get-ChildItem -LiteralPath $Root -Recurse -Directory -ErrorAction SilentlyContinue |
  Where-Object {
    $_.FullName -notlike "$Root\migration*" -and
    $_.FullName -notlike "$Target*" -and
    (Get-ChildItem -LiteralPath $_.FullName -File -Filter '*.pbd' -ErrorAction SilentlyContinue)
  } | Sort-Object FullName

function Tokens([string]$path) {
  $s = $enc.GetString([IO.File]::ReadAllBytes($path))
  $h = [System.Collections.Generic.HashSet[string]]::new()
  foreach ($m in $objRx.Matches($s)) { [void]$h.Add($m.Groups[1].Value) }
  return ,$h   # comma prevents PowerShell unrolling the set to $null when empty
}

# inventory: module -> list of copies
$inventory = @{}
foreach ($d in $buildDirs) {
  foreach ($f in (Get-ChildItem -LiteralPath $d.FullName -File -Filter '*.pbd' -ErrorAction SilentlyContinue)) {
    if (-not $inventory.ContainsKey($f.Name)) { $inventory[$f.Name] = New-Object System.Collections.ArrayList }
    [void]$inventory[$f.Name].Add([pscustomobject]@{
      folder = $d.FullName.Substring($Root.Length).TrimStart('\')
      date   = $f.LastWriteTime
      size   = $f.Length
      path   = $f.FullName
    })
  }
}

$summary = New-Object System.Collections.Generic.List[object]
$dropped = New-Object System.Collections.Generic.List[object]
$shared  = New-Object System.Collections.Generic.List[object]

foreach ($mod in ($inventory.Keys | Sort-Object)) {
  $copies = $inventory[$mod]
  $union = [System.Collections.Generic.HashSet[string]]::new()
  $byFolder = @{}
  foreach ($c in $copies) {
    $t = $null
    try { $t = Tokens $c.path } catch { continue }
    if ($null -eq $t) { $t = [System.Collections.Generic.HashSet[string]]::new() }
    $byFolder[$c.folder] = $t
    foreach ($o in $t) { [void]$union.Add($o) }
  }

  $winner = $copies | Sort-Object @{e='date';Descending=$true}, @{e='folder';Descending=$false} | Select-Object -First 1
  $winnerPath = Join-Path $Target $mod
  $winTokens = if (Test-Path $winnerPath) { Tokens $winnerPath } else { Tokens $winner.path }

  $miss = @($union | Where-Object { -not $winTokens.Contains($_) } | Sort-Object)
  foreach ($o in $miss) {
    $where = @()
    foreach ($k in $byFolder.Keys) {
      if ($byFolder[$k].Contains($o)) {
        $d = ($copies | Where-Object folder -eq $k | Select-Object -First 1).date
        $where += ('{0} ({1})' -f $k, $d.ToString('yyyy-MM-dd'))
      }
    }
    $dropped.Add([pscustomobject]@{
      module      = $mod
      object      = $o
      winner_date = $winner.date.ToString('yyyy-MM-dd')
      found_in    = ($where -join '; ')
    })
  }

  # names present in two or more distinct module copies = shared/core functionality
  foreach ($o in $union) {
    $n = @($byFolder.Keys | Where-Object { $byFolder[$_].Contains($o) }).Count
    if ($n -ge 2) { $shared.Add([pscustomobject]@{ module = $mod; object = $o; copies_with_object = $n }) }
  }

  $summary.Add([pscustomobject]@{
    module        = $mod
    copies        = $copies.Count
    distinct_dates = (@($copies | ForEach-Object { $_.date.ToString('yyyy-MM-dd') }) | Sort-Object -Unique).Count
    union_objects = $union.Count
    unified_objects = $winTokens.Count
    dropped       = $miss.Count
    winner_folder = $winner.folder
    winner_date   = $winner.date.ToString('yyyy-MM-dd')
  })
}

$summary | Sort-Object module | Export-Csv (Join-Path $OutDir 'feature_union_summary.csv') -NoTypeInformation -Encoding UTF8
$dropped | Sort-Object module, object | Export-Csv (Join-Path $OutDir 'features_dropped.csv') -NoTypeInformation -Encoding UTF8
$shared  | Sort-Object module, object | Export-Csv (Join-Path $OutDir 'features_union_only.csv') -NoTypeInformation -Encoding UTF8

$tot = [ordered]@{
  generated     = (Get-Date).ToString('s')
  build_folders = $buildDirs.Count
  modules       = $summary.Count
  union_objects = ($summary | Measure-Object union_objects -Sum).Sum
  unified_objects = ($summary | Measure-Object unified_objects -Sum).Sum
  dropped_objects = $dropped.Count
  modules_with_loss = ($dropped | Select-Object -ExpandProperty module -Unique).Count
}
$tot | ConvertTo-Json | Set-Content (Join-Path $OutDir 'union_summary.json') -Encoding UTF8
$tot.GetEnumerator() | ForEach-Object { "{0,-18} {1}" -f $_.Key, $_.Value }
