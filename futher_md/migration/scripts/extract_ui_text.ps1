<#
  extract_ui_text.ps1 - harvest human-readable UI text and business-rule candidates
  from the shipped PowerBuilder libraries.

  Why: the P-code is not decodable with the tools available here, but PowerBuilder
  stores control captions, messages and DataWindow text as printable strings. This
  script extracts those strings so UI labels and rule wording can be reviewed
  without opening PowerBuilder.

  It is a HEURISTIC extractor. Output rows are candidates, not a complete UI text
  inventory: strings are deduplicated by text, the first library that contains a
  string is recorded, and SQL/DataWindow syntax is filtered out.

  Outputs (default):
    data/ui_text_candidates.csv       all cleaned candidates
    data/business_rule_candidates.csv subset whose wording looks like a rule

  Run:
    powershell -NoProfile -ExecutionPolicy Bypass -File extract_ui_text.ps1
    powershell -NoProfile -ExecutionPolicy Bypass -File extract_ui_text.ps1 -Root 'D:\mam\future_25' -OutDir 'D:\mam\migration\data'
#>
param(
  [string]$Root   = 'D:\mam\future_25',
  [string]$OutDir = (Join-Path $PSScriptRoot '..\data')
)

$ErrorActionPreference = 'Stop'
$OutDir = [IO.Path]::GetFullPath($OutDir)
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

$enc = [Text.Encoding]::GetEncoding(1252)
$ruleRx = [regex]'(?i)(not allowed|not permitted|cannot|can not|must |should |only |already|expired|closing|closed|zero|required|invalid|duplicate|exceed|insufficient|does not exist|not found|has been|have been)'

function Test-Noise([string]$v) {
  if ($v.Length -lt 10 -or $v.Length -gt 140) { return $true }
  if ($v -match 'DAT\*|~|"|=|\(|\)|;|\{|\}|\[|\]|<|>') { return $true }
  if ($v -match '(?i)\b(SELECT|UPDATE|INSERT|DELETE|WHERE|COLUMN|LOGIC|ARG|COMPUTE|NAM|EXP1|EXP2)\b') { return $true }
  if ($v -notmatch '^[A-Z*]') { return $true }
  if ($v -notmatch '[a-z]{4}') { return $true }
  if (($v -split '\s+').Count -lt 3) { return $true }
  # exclude identifier lists such as a_l1, b_l2, c_l3
  if (($v -split '\s+') | Where-Object { $_ -match '^[a-z]_[a-z0-9]+$' } ) { return $true }
  return $false
}

$seen = @{}
$all  = New-Object System.Collections.Generic.List[object]

$libs = Get-ChildItem -LiteralPath $Root -File -Filter *.pbd -ErrorAction SilentlyContinue |
        Sort-Object Name
foreach ($f in $libs) {
  $bytes = [IO.File]::ReadAllBytes($f.FullName)
  $text  = $enc.GetString($bytes)
  foreach ($m in [regex]::Matches($text, '[\x20-\x7E]{10,140}')) {
    $v = $m.Value.Trim()
    if (Test-Noise $v) { continue }
    if ($seen.ContainsKey($v)) { continue }
    $seen[$v] = $true
    $all.Add([pscustomobject]@{
      text    = $v
      library = $f.Name
      is_rule = if ($ruleRx.IsMatch($v)) { 'yes' } else { 'no' }
    })
  }
}

$all | Sort-Object text | Export-Csv (Join-Path $OutDir 'ui_text_candidates.csv') -NoTypeInformation -Encoding UTF8
$all | Where-Object { $_.is_rule -eq 'yes' } | Sort-Object text |
  Export-Csv (Join-Path $OutDir 'business_rule_candidates.csv') -NoTypeInformation -Encoding UTF8

"libraries scanned : $($libs.Count)"
"text candidates   : $($all.Count)"
"rule candidates   : $(($all | Where-Object { $_.is_rule -eq 'yes' }).Count)"
"output            : $OutDir"
