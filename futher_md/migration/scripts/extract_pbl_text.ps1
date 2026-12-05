<#
  extract_pbl_text.ps1 - harvest readable text from PowerBuilder library (.pbl) files.

  Context: P-code inside .pbd files is not decodable here, but a .pbl library keeps
  printable fragments (DataWindow syntax, expressions, labels, some script text).
  On the FS deployment, inv_t2.pbl (2013) yields thousands of such fragments, which
  are useful for field-level and business-rule reconstruction.

  This is a HEURISTIC harvester, not a decompiler. Rows are candidates with a source
  file and a kind; nothing here is a proven object definition.

  Outputs (to -OutDir):
    pbl_source_fragments.csv   text, kind, source_library

  Run:
    powershell -NoProfile -ExecutionPolicy Bypass -File extract_pbl_text.ps1
#>
param(
  [string]$Root   = 'D:\mam\builds\future_25_2026',
  [string]$OutDir = 'D:\mam\migration\data\baseline_2026'
)

$ErrorActionPreference = 'Stop'
$enc = [Text.Encoding]::GetEncoding(1252)
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

$logicRx = [regex]'(?i)\b(if|case|choose|select|update|insert|delete|return|for|do|isnull|messagebox|setnull|rollback|commit)\b'
$propRx  = [regex]'^[a-z_][a-z0-9_]*\s*='

$seen = @{}
$rows = New-Object System.Collections.Generic.List[object]

foreach ($f in (Get-ChildItem -LiteralPath $Root -File -Filter *.pbl -ErrorAction SilentlyContinue | Sort-Object Name)) {
  $text = $enc.GetString([IO.File]::ReadAllBytes($f.FullName))
  foreach ($m in [regex]::Matches($text, '[\x20-\x7E]{8,300}')) {
    $v = $m.Value.Trim()
    if ($v.Length -lt 8) { continue }
    if ($v -notmatch '[A-Za-z]{3}') { continue }
    if ($v -match '^[\d\s\.\-]+$') { continue }
    if ($seen.ContainsKey($v)) { continue }
    $seen[$v] = $true
    $kind = if ($logicRx.IsMatch($v)) { 'logic' } elseif ($propRx.IsMatch($v)) { 'property' } else { 'text' }
    $rows.Add([pscustomobject]@{ text=$v; kind=$kind; source_library=$f.Name })
  }
}

$out = Join-Path $OutDir 'pbl_source_fragments.csv'
$rows | Sort-Object source_library, kind, text | Export-Csv $out -NoTypeInformation -Encoding UTF8

"libraries scanned : $((Get-ChildItem -LiteralPath $Root -File -Filter *.pbl).Count)"
"fragments         : $($rows.Count)"
"  logic           : $(($rows | Where-Object kind -eq 'logic').Count)"
"  property        : $(($rows | Where-Object kind -eq 'property').Count)"
"  text            : $(($rows | Where-Object kind -eq 'text').Count)"
"output            : $out"
