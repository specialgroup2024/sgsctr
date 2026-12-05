<#
  decode_fmg_handler.ps1 - decode the [Definition] handler strings in fmg.ini.

  Evidence for the algorithm:
    - The shipped libraries contain the test plaintext "hellofmglocl99".
    - The commented handler  ;handler =%p{"|nkrrulsmruir??
      decoded with a constant -6 ASCII shift gives  ?ju?vhellofmglocl99.
    - The active handler       handler =' #nohkiuttkizruirl{z{xk8383g
      decoded the same way gives                  .hibeconnectloclfuture2-2-a.
  So: ciphertext = plaintext + 6 per character (ASCII, not mod-26), and the
  leading bytes are a marker/prefix, not part of the password text.

  This only decodes the shipped file. It does NOT prove that the result is the
  live database password: on 2026-12-05 the decoded values were rejected by
  dba on all three VPN servers and on the shipped local fmgret.db copy.

  Run: powershell -NoProfile -ExecutionPolicy Bypass -File decode_fmg_handler.ps1 [-Ini <path>]
#>
param(
  [string]$Ini = 'D:\mam\future_25\fmg.ini'
)
$ErrorActionPreference = 'Stop'

function Decode([string]$cipher) {
  $out = New-Object System.Text.StringBuilder
  foreach ($ch in $cipher.ToCharArray()) {
    $n = [int]$ch - 6
    if ($n -ge 32 -and $n -lt 127) { [void]$out.Append([char]$n) }
    else { [void]$out.Append('·') }   # non-printable marker / prefix byte
  }
  return $out.ToString()
}

Write-Host "file: $Ini"
Write-Host ""
foreach ($line in Get-Content -LiteralPath $Ini) {
  if ($line -match '^\s*;?\s*handler(23)?\s*=\s*(.+?)\s*$') {
    $name = 'handler' + $Matches[1]
    $raw = $Matches[2]
    $decoded = Decode $raw
    # Strip a leading run of marker characters (the non-printable prefix).
    $payload = $decoded -replace '^[^A-Za-z0-9]+', ''
    Write-Host ("{0,-10} cipher : {1}" -f $name, $raw)
    Write-Host ("{0,-10} decoded: {1}" -f '', $decoded)
    Write-Host ("{0,-10} payload: {1}" -f '', $payload)
    Write-Host ""
  }
}

Write-Host "Note: a decoded payload is a candidate string, not a confirmed database password."
