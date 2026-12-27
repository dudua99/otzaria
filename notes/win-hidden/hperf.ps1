# Profile build on a hidden desktop: semantics on (as today) / off (queries not answered). Start, scroll the book, open the links submenu.
param([string]$Label = 'w27p', [switch]$Block, [string]$Tag)
Set-Location $PSScriptRoot; [Console]::OutputEncoding = [Text.Encoding]::UTF8
$so = "$PSScriptRoot\so_h$Tag.txt"; Remove-Item $so -ErrorAction Ignore
$env:OTZ_GETOBJ_LOG = $null; $env:OTZ_BLOCK_A11Y = $(if ($Block) { '1' } else { $null })
function Q([string]$w, [string]$a = '') { "$(node vm.mjs $so ext.probe.q (ConvertTo-Json -Compress @{ what = $w; arg = $a }))" }
function Mid([string]$t) { $p = ($t -split ' \| ')[0] -replace '^.*@', '' -split ','; "$([int]([double]$p[0] + [double]$p[2] / 2)),$([int]([double]$p[1] + [double]$p[3] / 2))" }
$id = [int](.\hd.ps1 -Label $Label -AppArgs 'otzaria://open/book/1?index=2' -Out $so); if ($id -le 0) { "start failed $id"; return }
try {
  Start-Sleep -Seconds 9; "[$Tag] start : $(Q stat)"
  $para = ''; foreach ($i in 1..12) { $para = Q para 'תהו'; if ($para) { break }; Start-Sleep -Milliseconds 500 }; "[$Tag] verse: $para"
  $l = ''; if ($para) { $b = ($para -split ' \| ')[-1] -replace '^.*@', '' -split ','; $pt = "$([int]$b[0] + [int]$b[2] - 40),$([int]$b[1] + 12)"; foreach ($i in 1..4) { $null = Q rtap $pt; Start-Sleep -Milliseconds 900; $l = Q text 'קישורים'; if ($l) { break }; "[$Tag] try $i at $pt rows=$(Q rows)" } }
  if ($l) { $null = Q reset; $sw = [Diagnostics.Stopwatch]::StartNew(); $null = Q hover (Mid $l); Start-Sleep -Milliseconds 250; $m = Q menu; $t = $sw.ElapsedMilliseconds; Start-Sleep -Milliseconds 900; "[$Tag] links : $t ms $(Q menu) | $(Q stat)" } else { "[$Tag] no links row" }
  $null = Q tap '20,600'; Start-Sleep -Milliseconds 300; $null = Q tap '20,600'; Start-Sleep -Milliseconds 700
  foreach ($k in 1..3) { $null = Q reset; $null = Q scroll '600,400,300'; "[$Tag] scroll$k`: $(Q stat)" }
} finally { Stop-Process -Id $id -Force }
