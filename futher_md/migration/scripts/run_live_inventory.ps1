<#
  run_live_inventory.ps1 - securely prompt for a database credential and run the
  read-only live inventory against one or all of the discovered servers.

  The password is read with Get-Credential and never written to disk or echoed.
  The actual queries live in probe_live.ps1 (SELECT only).

  Examples:
    # one server, prompt for the user name and password
    powershell -NoProfile -ExecutionPolicy Bypass -File run_live_inventory.ps1

    # all three discovered servers, prompt once per server
    powershell -NoProfile -ExecutionPolicy Bypass -File run_live_inventory.ps1 -All

    # non-interactive (still avoids shell history only if you pass -UserName and get prompted)
    powershell ... -File run_live_inventory.ps1 -Server spicial_hq -HostIp 26.162.19.153 -UserName roi
#>
param(
  [string]$Server = 'spicial_hq',
  [string]$HostIp = '26.162.19.153',
  [string]$Database = 'fmgret',
  [string]$UserName,
  [int]$Port = 2638,
  [switch]$All
)

$ErrorActionPreference = 'Stop'

$targets = @(
  @{ Server = 'spicial_hq'; HostIp = '26.162.19.153' },
  @{ Server = 'manial';     HostIp = '26.136.72.226' },
  @{ Server = 'faransawy';  HostIp = '26.146.185.153' }
)
if (-not $All) {
  $targets = @(@{ Server = $Server; HostIp = $HostIp })
}

$probe = Join-Path $PSScriptRoot 'probe_live.ps1'
if (-not (Test-Path $probe)) { throw "probe_live.ps1 not found next to this script" }

foreach ($t in $targets) {
  Write-Host ""
  Write-Host "=== $($t.Server) / $Database ==="
  $cred = Get-Credential -UserName $UserName -Message "Database login for $($t.Server)/$Database"
  if (-not $cred) { Write-Host "cancelled"; continue }

  $bstr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($cred.Password)
  try {
    $plain = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($bstr)
    & $probe -Server $t.Server -HostIp $t.HostIp -Database $Database `
             -User $cred.UserName -Password $plain -Port $Port
  } finally {
    [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($bstr)
    $plain = $null
  }
}

Write-Host ""
Write-Host "Output is in data/live/. Compare <server>_summary.csv and <server>_rowcounts.csv"
Write-Host "against data/schema/*.csv, then record any difference in 07-verification-and-unknowns.md."
