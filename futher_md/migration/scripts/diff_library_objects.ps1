<#
  diff_library_objects.ps1 - compare object tokens in the 2026 libraries against the
  same-named libraries in the local (pre-2021) baseline.

  Why per-library: the 2026 deployment cannot be copied in full over this VPN. Copying
  only the changed modules is enough to answer "what changed", provided each new library
  is compared with its own older version rather than with the global catalogue.

  Method matches make_catalogs.ps1 (same token regex), so added/removed names are
  directly comparable with screen_catalog.csv / menu_catalog.csv. It is a HEURISTIC:
  a name that appears in the binary is a candidate object, not a proven definition.

  Outputs (to -OutDir):
    library_diff_summary.csv   per library: old/new token counts, added, removed
    objects_added.csv          library, kind, object
    objects_removed.csv        library, kind, object
    library_diff.json          totals

  Run:
    powershell -NoProfile -ExecutionPolicy Bypass -File diff_library_objects.ps1
#>
param(
  [string]$NewRoot = 'D:\mam\builds\future_25_2026',
  [string]$OldRoot = 'D:\mam',
  [string]$OutDir  = 'D:\mam\migration\data\baseline_2026'
)

$ErrorActionPreference = 'Stop'
$enc = [Text.Encoding]::GetEncoding(1252)
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

$objRx   = [regex]'(?<![A-Za-z0-9_])((?:w|m|d|ds|uo|n)_[a-z0-9_]{2,60})(?![A-Za-z0-9_])'
$eventRx = [regex]'\+(ue_[a-z0-9_]{1,50})'

function Get-Tokens([string]$path) {
  $s = $enc.GetString([IO.File]::ReadAllBytes($path))
  $objs = [System.Collections.Generic.HashSet[string]]::new()
  foreach ($m in $objRx.Matches($s)) { [void]$objs.Add($m.Groups[1].Value) }
  $events = [System.Collections.Generic.HashSet[string]]::new()
  foreach ($m in $eventRx.Matches($s)) { [void]$events.Add($m.Groups[1].Value) }
  return [pscustomobject]@{ objects=$objs; events=$events }
}

# index local libraries by file name, newest copy wins
$oldIndex = @{}
foreach ($f in (Get-ChildItem -LiteralPath $OldRoot -Recurse -File -Filter *.pbd -ErrorAction SilentlyContinue)) {
  if ($f.FullName -like "$NewRoot*") { continue }
  if (-not $oldIndex.ContainsKey($f.Name) -or $oldIndex[$f.Name].LastWriteTime -lt $f.LastWriteTime) {
    $oldIndex[$f.Name] = $f
  }
}

$summary = New-Object System.Collections.Generic.List[object]
$added   = New-Object System.Collections.Generic.List[object]
$removed = New-Object System.Collections.Generic.List[object]
$skipped = New-Object System.Collections.Generic.List[object]

foreach ($nf in (Get-ChildItem -LiteralPath $NewRoot -File -Filter *.pbd | Sort-Object Name)) {
  if (-not $oldIndex.ContainsKey($nf.Name)) { continue }
  if ($nf.Length -le 0) { $skipped.Add($nf.Name); continue }
  $of = $oldIndex[$nf.Name]
  try {
    $nt = Get-Tokens $nf.FullName
    $ot = Get-Tokens $of.FullName
  } catch {
    $skipped.Add($nf.Name); continue
  }

  $a = @($nt.objects | Where-Object { -not $ot.objects.Contains($_) } | Sort-Object)
  $r = @($ot.objects | Where-Object { -not $nt.objects.Contains($_) } | Sort-Object)
  $ea = @($nt.events | Where-Object { -not $ot.events.Contains($_) } | Sort-Object)
  $er = @($ot.events | Where-Object { -not $nt.events.Contains($_) } | Sort-Object)

  foreach ($o in $a)  { $added.Add([pscustomobject]@{ library=$nf.Name; kind='object'; name=$o }) }
  foreach ($o in $r)  { $removed.Add([pscustomobject]@{ library=$nf.Name; kind='object'; name=$o }) }
  foreach ($e in $ea) { $added.Add([pscustomobject]@{ library=$nf.Name; kind='event';  name=$e }) }
  foreach ($e in $er) { $removed.Add([pscustomobject]@{ library=$nf.Name; kind='event';  name=$e }) }

  $summary.Add([pscustomobject]@{
    library         = $nf.Name
    old_file        = $of.FullName
    old_date        = $of.LastWriteTime.ToString('yyyy-MM-dd')
    new_date        = $nf.LastWriteTime.ToString('yyyy-MM-dd')
    old_objects     = $ot.objects.Count
    new_objects     = $nt.objects.Count
    objects_added   = $a.Count
    objects_removed = $r.Count
    events_added    = $ea.Count
    events_removed  = $er.Count
  })
}

$summary | Sort-Object library | Export-Csv (Join-Path $OutDir 'library_diff_summary.csv') -NoTypeInformation -Encoding UTF8
$added   | Sort-Object library, kind, name | Export-Csv (Join-Path $OutDir 'objects_added.csv')   -NoTypeInformation -Encoding UTF8
$removed | Sort-Object library, kind, name | Export-Csv (Join-Path $OutDir 'objects_removed.csv') -NoTypeInformation -Encoding UTF8

$tot = [ordered]@{
  generated       = (Get-Date).ToString('s')
  new_root        = $NewRoot
  libraries       = $summary.Count
  objects_added   = ($added | Where-Object kind -eq 'object').Count
  objects_removed = ($removed | Where-Object kind -eq 'object').Count
  events_added    = ($added | Where-Object kind -eq 'event').Count
  events_removed  = ($removed | Where-Object kind -eq 'event').Count
  skipped_locked  = $skipped.Count
}
$tot | ConvertTo-Json | Set-Content (Join-Path $OutDir 'library_diff.json') -Encoding UTF8
$tot.GetEnumerator() | ForEach-Object { "{0,-16} {1}" -f $_.Key, $_.Value }
