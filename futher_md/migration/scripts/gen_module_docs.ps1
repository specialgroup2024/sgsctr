<#
  gen_module_docs.ps1 - generate per-module MD documentation from the unified
  PowerBuilder library catalogues.

  Why: the .pbd files in D:\mam\builds\unified\ are compiled PowerBuilder
  libraries. They cannot be decompiled with the tools available here, but the
  catalogues in data/unified/ contain heuristic extractions (object names,
  events, SQL literals, UI text, rule messages) that describe what each module
  contains. This script turns those extractions into one MD file per module so
  an AI agent can read what each module contains without opening PowerBuilder.

  HEURISTIC: names are extracted by regex from compiled binaries. A name can
  come from a string, comment, or DataWindow definition - not only from a
  proven object definition. P-code bodies are NOT included.

  Outputs (to -OutDir):
    00_index.md           - overview of all modules with links
    module_<name>.md      - per-module documentation (122 files)

  Run:
    powershell -NoProfile -ExecutionPolicy Bypass -File gen_module_docs.ps1
#>
param(
  [string]$DataDir = 'D:\mam\migration\data\unified',
  [string]$OutDir  = 'D:\mam\migration\data\unified_docs'
)

$ErrorActionPreference = 'Stop'
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

# ---- load all catalogues ----
$winners = Import-Csv (Join-Path $DataDir 'module_winners.csv')
$objs    = Import-Csv (Join-Path $DataDir 'library_objects.csv')
$evts    = Import-Csv (Join-Path $DataDir 'event_catalog.csv')
$sqls    = Import-Csv (Join-Path $DataDir 'sql_literals.csv')
$screens = Import-Csv (Join-Path $DataDir 'screen_catalog.csv')
$menus   = Import-Csv (Join-Path $DataDir 'menu_catalog.csv')
$uiText  = Import-Csv (Join-Path $DataDir 'ui_text_candidates.csv') -ErrorAction SilentlyContinue
$rules   = Import-Csv (Join-Path $DataDir 'business_rule_candidates.csv') -ErrorAction SilentlyContinue

# ---- index lookups by library ----
function GroupBy([object]$rows, [string]$prop) {
  $g = @{}
  foreach ($r in $rows) {
    $k = $r.$prop
    if (-not $g.ContainsKey($k)) { $g[$k] = New-Object System.Collections.ArrayList }
    [void]$g[$k].Add($r)
  }
  return $g
}

$objsByLib = GroupBy $objs   'library'
$evtsByLib = GroupBy $evts   'library'
$sqlsByLib = GroupBy $sqls   'library'
$uiByLib   = if ($uiText) { GroupBy $uiText 'library' } else { @{} }
$rulesByLib= if ($rules)  { GroupBy $rules  'library' } else { @{} }

function FilterByLib([object]$rows, [string]$libName, [string]$prop) {
  @($rows | Where-Object { ($_.$prop -split ';\s*') -contains $libName })
}

function Esc([string]$s) {
  if ($null -eq $s) { return '' }
  $s = $s -replace '\|', '\|'
  $s = $s -replace '`', '\`'
  return $s
}

function Truncate([string]$s, [int]$max) {
  if ($null -eq $s) { return '' }
  if ($s.Length -le $max) { return $s }
  return $s.Substring(0, $max) + '…'
}

function KindLabel([string]$k) {
  switch ($k) {
    'window'      { return 'Window' }
    'menu'        { return 'Menu' }
    'datawindow'  { return 'DataWindow' }
    'datastore'   { return 'DataStore' }
    'userobject'  { return 'UserObject' }
    'nvo'         { return 'NVO' }
    'other'       { return 'Other' }
    default       { return $k }
  }
}

# ---- generate per-module MD ----
$moduleDocs = New-Object System.Collections.Generic.List[object]

foreach ($w in ($winners | Sort-Object module)) {
  $mod     = $w.module
  $src     = $w.source
  $sizeMB  = [math]::Round([int64]$w.size / 1MB, 2)
  $hash    = $w.hash

  $modObjs   = @($objsByLib[$mod] | Sort-Object kind, object)
  $modEvts   = @($evtsByLib[$mod] | Sort-Object event)
  $modSqls   = @($sqlsByLib[$mod] | Sort-Object offset)
  $modScreens= @(FilterByLib $screens $mod 'libraries' | Sort-Object window)
  $modMenus  = @(FilterByLib $menus  $mod 'libraries' | Sort-Object menu)
  $modUI     = @($uiByLib[$mod] | Sort-Object text)
  $modRules  = @($rulesByLib[$mod] | Sort-Object text)

  $sb = New-Object System.Text.StringBuilder

  # ---- header ----
  [void]$sb.AppendLine('# Module: {0}' -f $mod)
  [void]$sb.AppendLine('')
  [void]$sb.AppendLine('**Source file:** D:\mam\builds\unified\{0}' -f $mod)
  [void]$sb.AppendLine('**Source folder:** {0}' -f $w.folder)
  [void]$sb.AppendLine('**Last write:** {0}' -f $w.date)
  [void]$sb.AppendLine(('**Size:** {0} MB ({1} bytes)' -f ($sizeMB, [int64]$w.size)))
  [void]$sb.AppendLine('**SHA-256 prefix:** {0}' -f $hash)
  [void]$sb.AppendLine(('**Copies across build folders:** {0} (variants: {1})' -f ($w.copies, $w.variants)))
  [void]$sb.AppendLine('')
  [void]$sb.AppendLine('> **Heuristic extraction.** This document was generated from printable strings')
  [void]$sb.AppendLine('> found inside the compiled `.pbd` library. Object names may come from DataWindow')
  [void]$sb.AppendLine('> definitions, comments, or string literals - not only from proven object definitions.')
  [void]$sb.AppendLine('> P-code bodies (script logic) are **not** decodable with the tools available here.')
  [void]$sb.AppendLine('> Treat every name below as a **candidate**, not a proven definition.')
  [void]$sb.AppendLine('')

  # ---- objects by kind ----
  [void]$sb.AppendLine('## Objects')
  [void]$sb.AppendLine('')
  if ($modObjs.Count -eq 0) {
    [void]$sb.AppendLine('No objects extracted.')
  } else {
    foreach ($kind in @('window','menu','datawindow','datastore','userobject','nvo','other')) {
      $kindObjs = @($modObjs | Where-Object { $_.kind -eq $kind })
      if ($kindObjs.Count -eq 0) { continue }
      [void]$sb.AppendLine(('### {0} ({1})' -f ((KindLabel $kind), $kindObjs.Count)))
      [void]$sb.AppendLine('')
      $shown = @($kindObjs | Select-Object -First 50)
      foreach ($o in $shown) {
        [void]$sb.AppendLine('- `{0}` (occurrences: {1})' -f ($o.object, $o.occurrences))
      }
      if ($kindObjs.Count -gt 50) {
        [void]$sb.AppendLine('- _…and {0} more_' -f ($kindObjs.Count - 50))
      }
      [void]$sb.AppendLine('')
    }
  }

  # ---- events ----
  [void]$sb.AppendLine('## User Events')
  [void]$sb.AppendLine('')
  if ($modEvts.Count -eq 0) {
    [void]$sb.AppendLine('No user events extracted.')
  } else {
    foreach ($e in $modEvts) {
      [void]$sb.AppendLine('- `{0}` (occurrences: {1})' -f ($e.event, $e.occurrences))
    }
    [void]$sb.AppendLine('')
  }

  # ---- screens ----
  [void]$sb.AppendLine('## Screens (Windows)')
  [void]$sb.AppendLine('')
  if ($modScreens.Count -eq 0) {
    [void]$sb.AppendLine('No screens classified to this module.')
  } else {
    [void]$sb.AppendLine('| Window | Type | Flags | Libraries |')
    [void]$sb.AppendLine('|---|---|---|---|')
    foreach ($s in $modScreens) {
      [void]$sb.AppendLine('| {0} | {1} | {2} | {3} |' -f ($s.window, (Esc $s.type_guess), (Esc $s.flags), (Esc $s.libraries)))
    }
    [void]$sb.AppendLine('')
  }

  # ---- menus ----
  [void]$sb.AppendLine('## Menus')
  [void]$sb.AppendLine('')
  if ($modMenus.Count -eq 0) {
    [void]$sb.AppendLine('No menus classified to this module.')
  } else {
    foreach ($m in $modMenus) {
      $arb = if ($m.arabic_variant -eq 'True') { ' (Arabic variant)' } else { '' }
      [void]$sb.AppendLine('- `{0}{1}` (libraries: {2})' -f ($m.menu, $arb, (Esc $m.libraries)))
    }
    [void]$sb.AppendLine('')
  }

  # ---- SQL literals ----
  [void]$sb.AppendLine('## SQL Literals (sample)')
  [void]$sb.AppendLine('')
  if ($modSqls.Count -eq 0) {
    [void]$sb.AppendLine('No SQL literals extracted.')
  } else {
    $shownSqls = @($modSqls | Select-Object -First 20)
    foreach ($sql in $shownSqls) {
      [void]$sb.AppendLine('- Kind: `{0}` | Offset: `{1}` | `{2}`' -f ($sql.kind, $sql.offset, (Truncate $sql.snippet 120)))
    }
    if ($modSqls.Count -gt 20) {
      [void]$sb.AppendLine('- _…and {0} more_' -f ($modSqls.Count - 20))
    }
    [void]$sb.AppendLine('')
  }

  # ---- UI text candidates ----
  [void]$sb.AppendLine('## UI Text Candidates (sample)')
  [void]$sb.AppendLine('')
  if ($modUI.Count -eq 0) {
    [void]$sb.AppendLine('No UI text candidates extracted.')
  } else {
    $shownUI = @($modUI | Select-Object -First 20)
    foreach ($u in $shownUI) {
      [void]$sb.AppendLine('- `{0}`' -f (Truncate $u.text 140))
    }
    if ($modUI.Count -gt 20) {
      [void]$sb.AppendLine('- _…and {0} more_' -f ($modUI.Count - 20))
    }
    [void]$sb.AppendLine('')
  }

  # ---- Business rule candidates ----
  [void]$sb.AppendLine('## Business Rule / Message Candidates (sample)')
  [void]$sb.AppendLine('')
  if ($modRules.Count -eq 0) {
    [void]$sb.AppendLine('No rule/message candidates extracted.')
  } else {
    $shownRules = @($modRules | Select-Object -First 20)
    foreach ($r in $shownRules) {
      [void]$sb.AppendLine('- `{0}`' -f (Truncate $r.text 140))
    }
    if ($modRules.Count -gt 20) {
      [void]$sb.AppendLine('- _…and {0} more_' -f ($modRules.Count - 20))
    }
    [void]$sb.AppendLine('')
  }

  # ---- footer ----
  [void]$sb.AppendLine('---')
  [void]$sb.AppendLine('')
  [void]$sb.AppendLine('Generated from D:\mam\builds\unified\{0} using heuristic string extraction.' -f $mod)
  [void]$sb.AppendLine('See D:\mam\migration\14-unified-build-specification.md for the merge method and scope register.')

  $content = $sb.ToString()
  $outPath = Join-Path $OutDir ('module_' + $mod + '.md')
  $bytes = [Text.Encoding]::UTF8.GetBytes($content)
  [IO.File]::WriteAllBytes($outPath, $bytes)

  $moduleDocs.Add([pscustomobject]@{
    module   = $mod
    file     = $outPath
    objects  = $modObjs.Count
    events   = $modEvts.Count
    sqls     = $modSqls.Count
    screens  = $modScreens.Count
    menus    = $modMenus.Count
    uitext   = $modUI.Count
    rules    = $modRules.Count
  })
}

# ---- generate index MD ----
$idx = New-Object System.Text.StringBuilder
[void]$idx.AppendLine('# Unified Module Documentation Index')
[void]$idx.AppendLine('')
[void]$idx.AppendLine('Generated from `D:\mam\builds\unified\` (122 PowerBuilder `.pbd` libraries, 131.3 MB).')
[void]$idx.AppendLine('')
[void]$idx.AppendLine('> **Heuristic extraction.** Object names were extracted from compiled binaries.')
[void]$idx.AppendLine('> Treat every name as a candidate, not a proven definition. P-code is not included.')
[void]$idx.AppendLine('')
[void]$idx.AppendLine('## Modules by source folder')
[void]$idx.AppendLine('')

$byFolder = @($winners | Group-Object folder | Sort-Object Name)
foreach ($f in $byFolder) {
  [void]$idx.AppendLine(('### {0} ({1} modules)' -f ($f.Name, $f.Count)))
  [void]$idx.AppendLine('')
  [void]$idx.AppendLine('| Module | Size | Date | Objects | Events | SQL | Screens | Menus |')
  [void]$idx.AppendLine('|---|---|---|---:|---:|---:|---:|---:|')
  foreach ($m in @($f.Group | Sort-Object module)) {
    $doc = @($moduleDocs | Where-Object { $_.module -eq $m.module }) | Select-Object -First 1
    [void]$idx.AppendLine(('| [`{0}`](module_{0}.md) | {1} MB | {2} | {3} | {4} | {5} | {6} | {7} |' -f ($m.module, ([math]::Round([int64]$m.size/1MB,2)), $m.date, $doc.objects, $doc.events, $doc.sqls, $doc.screens, $doc.menus)))
  }
  [void]$idx.AppendLine('')
}

[void]$idx.AppendLine('## Totals')
[void]$idx.AppendLine('')
[void]$idx.AppendLine('| Metric | Value |')
[void]$idx.AppendLine('|---|---|')
[void]$idx.AppendLine('| Total modules | {0} |' -f $winners.Count)
[void]$idx.AppendLine('| Total objects | {0} |' -f ($moduleDocs | Measure-Object objects -Sum).Sum)
[void]$idx.AppendLine('| Total events | {0} |' -f ($moduleDocs | Measure-Object events -Sum).Sum)
[void]$idx.AppendLine('| Total SQL literals | {0} |' -f ($moduleDocs | Measure-Object sqls -Sum).Sum)
[void]$idx.AppendLine('| Total screens | {0} |' -f ($moduleDocs | Measure-Object screens -Sum).Sum)
[void]$idx.AppendLine('| Total menus | {0} |' -f ($moduleDocs | Measure-Object menus -Sum).Sum)
[void]$idx.AppendLine('')
[void]$idx.AppendLine('## Related documents')
[void]$idx.AppendLine('')
[void]$idx.AppendLine('- [`14-unified-build-specification.md`](../14-unified-build-specification.md) - merge method and scope register')
[void]$idx.AppendLine('- [`data/unified/feature_register.csv`](../feature_register.csv) - per-item rebuild/retire decisions')
[void]$idx.AppendLine('- [`data/unified/module_winners.csv`](../module_winners.csv) - module selection details')
[void]$idx.AppendLine('- [`data/unified/module_conflicts.csv`](../module_conflicts.csv) - variant conflicts')

$idxPath = Join-Path $OutDir '00_index.md'
$idxBytes = [Text.Encoding]::UTF8.GetBytes($idx.ToString())
[IO.File]::WriteAllBytes($idxPath, $idxBytes)

"=== Generated ==="
"Index: $idxPath"
"Module MD files: $($moduleDocs.Count)"
"Total objects documented: $($moduleDocs | Measure-Object objects -Sum).Sum"
"Total events documented: $($moduleDocs | Measure-Object events -Sum).Sum"
"Total screens documented: $($moduleDocs | Measure-Object screens -Sum).Sum"
"Total menus documented: $($moduleDocs | Measure-Object menus -Sum).Sum"
