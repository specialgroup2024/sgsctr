Live inventory output goes here.

Produced by:  scripts/probe_live.ps1
Requires:     a working database credential (see 09-runbook.md section 2)

Run with 32-bit PowerShell because the SQL Anywhere 9 ODBC driver is 32-bit:

  & 'C:\Windows\SysWOW64\WindowsPowerShell\v1.0\powershell.exe' `
    -NoProfile -ExecutionPolicy Bypass `
    -File 'D:\mam\migration\scripts\probe_live.ps1' `
    -Server 'spicial_hq' -HostIp '26.162.19.153' -Database 'fmgret' `
    -User '<user>' -Password '<password>'

Expected files per server: <server>_summary.csv, <server>_rowcounts.csv,
<server>_sys_*.csv, <server>_notes.txt.

This folder is intentionally empty until a credential is supplied.
