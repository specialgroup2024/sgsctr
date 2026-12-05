param(
  [string]$Root = 'D:\mam',
  [string]$OutDir = 'D:\mam\migration\data'
)
$ErrorActionPreference = 'Stop'
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
$enc = [Text.Encoding]::GetEncoding(1252)

$files = Get-ChildItem -LiteralPath $Root -Recurse -File -Filter *.pbd -ErrorAction SilentlyContinue
$byHash = @{}
foreach ($f in $files) {
  $sha = (Get-FileHash -LiteralPath $f.FullName -Algorithm SHA256).Hash.ToLower()
  if (-not $byHash.ContainsKey($sha)) { $byHash[$sha] = New-Object System.Collections.ArrayList }
  [void]$byHash[$sha].Add($f.FullName)
}

$tokens  = [System.Collections.Generic.HashSet[string]]::new()
$pairs   = [System.Collections.Generic.HashSet[string]]::new()
$tokensByLib = @()

foreach ($sha in ($byHash.Keys | Sort-Object)) {
  $primary = $byHash[$sha][0]
  $s = $enc.GetString([IO.File]::ReadAllBytes($primary))

  $local = [System.Collections.Generic.HashSet[string]]::new()
  foreach ($m in [regex]::Matches($s, '(?<![A-Za-z0-9_])([a-z][a-z0-9_]{2,60})(?![A-Za-z0-9_])')) {
    [void]$local.Add($m.Groups[1].Value)
    [void]$tokens.Add($m.Groups[1].Value)
  }
  foreach ($m in [regex]::Matches($s, '([a-z][a-z0-9_]{2,60})`([a-z][a-z0-9_]{1,60})')) {
    [void]$pairs.Add($m.Groups[1].Value + '`' + $m.Groups[2].Value)
  }

  $tokensByLib += [pscustomobject]@{
    sha256      = $sha
    library     = (Split-Path $primary -Leaf)
    bytes       = (Get-Item -LiteralPath $primary).Length
    copies      = $byHash[$sha].Count
    paths       = ($byHash[$sha] -join '; ')
    distinct_tokens = $local.Count
  }
}

$tokensByLib | Sort-Object library | Export-Csv "$OutDir\pb_libraries.csv" -NoTypeInformation -Encoding UTF8

$categories = [ordered]@{
  window            = '^w_'
  menu              = '^m_'
  userobject        = '^(uo_|n_|n_cst_)'
  datawindow_object = '^(d_|dw_)'
  datastore         = '^ds_'
  control           = '^(cb_|rb_|sle_|mle_|dw_|st_|gr_|lb_|ddlb_|tv_|pb_)'
  global_function   = '^f_'
  object_function   = '^of_'
  structure         = '^s_'
  instance_var      = '^(is_|ib_|il_|id_|idt_|iu_|ii_)'
  global_var        = '^(gs_|gn_|gb_|gi_|gl_)'
  event             = '^ue_'
  external_function = '^(uf_|ufunc_)'
}

$rows = @()
foreach ($c in $categories.Keys) {
  $sel = @($tokens | Where-Object { $_ -match $categories[$c] } | Sort-Object)
  $rows += [pscustomobject]@{
    category       = $c
    distinct_names = $sel.Count
    sample         = (($sel | Select-Object -First 10) -join ', ')
  }
}
$rows | Export-Csv "$OutDir\pb_object_counts.csv" -NoTypeInformation -Encoding UTF8
$rows | Format-Table -AutoSize

$tokens | Sort-Object | ForEach-Object { $_ } | Set-Content "$OutDir\pb_tokens.txt" -Encoding UTF8
$pairs  | Sort-Object | ForEach-Object { $_ } | Set-Content "$OutDir\pb_member_pairs.txt" -Encoding UTF8

"unique libraries: $($byHash.Count) / $($files.Count) files"
"distinct tokens: $($tokens.Count)"
"distinct object`member pairs: $($pairs.Count)"
