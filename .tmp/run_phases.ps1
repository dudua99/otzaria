param([string]$Exe, [string]$Label, [string]$Ticker, [int]$MinSeconds = 600)
$ErrorActionPreference = 'Stop'
Add-Type @"
using System; using System.Runtime.InteropServices;
public static class W { [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h, int c);
 [DllImport("user32.dll")] public static extern bool IsIconic(IntPtr h); }
"@
$out = Join-Path $env:RUNNER_TEMP "counters-$Label.jsonl"
Remove-Item $out -ErrorAction SilentlyContinue
$env:PROBE_OUT = $out
$env:PROBE_TICKER = $Ticker
$p = Start-Process -FilePath $Exe -PassThru
function Cpu { $p.Refresh(); [math]::Round($p.TotalProcessorTime.TotalMilliseconds) }
function Mem { $p.Refresh(); [math]::Round($p.WorkingSet64/1MB) }
Start-Sleep -Seconds 90
$p.Refresh(); $h = $p.MainWindowHandle
Write-Output "[$Label] hwnd=$h"
$c0 = Cpu; $m0 = Mem; Start-Sleep -Seconds 60; $c1 = Cpu
Write-Output "[$Label] visible 60s cpu_ms=$($c1-$c0) ws_mb=$m0"
[W]::ShowWindow($h, 6) | Out-Null; Start-Sleep -Seconds 2
Write-Output "[$Label] iconic=$([W]::IsIconic($h))"
$c2 = Cpu; Start-Sleep -Seconds $MinSeconds; $c3 = Cpu; $m3 = Mem
Write-Output "[$Label] minimised ${MinSeconds}s cpu_ms=$($c3-$c2) ws_mb=$m3"
[W]::ShowWindow($h, 9) | Out-Null; Start-Sleep -Seconds 2
$c4 = Cpu; Start-Sleep -Seconds 60; $c5 = Cpu
Write-Output "[$Label] restored 60s cpu_ms=$($c5-$c4)"
Stop-Process -Id $p.Id -Force
Start-Sleep -Seconds 2
Get-Content $out | ForEach-Object { Write-Output "[$Label] COUNTERS $_" }
