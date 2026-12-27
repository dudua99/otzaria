# #7881: full screen enter/exit by F11 / Esc / button / Ctrl+L from a normal and a maximized window.
# Compares FLUTTERVIEW (child) with the client area of the main window, and the pixels before/after. Closes only its process.
param([string]$Label = '7881', [int]$BookId = 1, [int]$WaitSec = 8)
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot; . .\uia.ps1; . .\acc.ps1
Add-Type -AssemblyName System.Drawing
$out = Join-Path $PSScriptRoot "fsb27_$Label.txt"
function Log($t) { Add-Content $out $t }
$prevEnd = if (Test-Path $out) { (Get-Item $out).LastWriteTime } else { [datetime]::MinValue }
$quiet = (Get-Date).AddMilliseconds(-[double][W]::IdleMs()) -le $prevEnd   # no input since my previous run ended
"== $Label book=$BookId $(Get-Date -Format s) idle=$(Idle-Sec)s" | Set-Content $out
if ((Idle-Sec) -lt 300 -and -not $quiet -and -not $env:OTZ_CHAIN) { Log 'ABORT: user active'; Get-Content $out; exit 2 }
.\launch.ps1 -Label $Label -NoStart -NoCopy
$other = Start-Process conhost.exe -ArgumentList 'cmd.exe','/k','title other' -PassThru; Start-Sleep -Seconds 1
$r = .\launch.ps1 -Label $Label -NoCopy -KeepProfile -AppArgs "otzaria://open/book/$BookId"; Log $r
$procId = [int](($r -split ' ')[0] -replace 'pid=', '')
$script:tick = $null
function UserActive { $li = [Environment]::TickCount - [int][W]::IdleMs(); ($null -ne $script:tick) -and ([Math]::Abs($li - $script:tick) -gt 1500) }
function Mark { $script:tick = [Environment]::TickCount - [int][W]::IdleMs() }
try {
  $h = $null; for ($i = 0; $i -lt 90 -and -not $h; $i++) { Start-Sleep -Milliseconds 500; $h = Get-MainHwnd $procId }
  if (-not $h) { throw 'NO MAIN WINDOW' }
  Start-Sleep -Seconds $WaitSec
  Log "$([W]::Monitor($h)) dpi=$([W]::GetDpiForWindow($h))"
  function Rects([string]$what) {
    $c = [W]::ClientScreen($h); $res = @(); $k = [IntPtr]::Zero
    while (($k = [W]::FindWindowExW($h, $k, [NullString]::Value, [NullString]::Value)) -ne [IntPtr]::Zero) { $res += "$([W]::ClassOf($k))=$([W]::ClientScreen($k))" }
    $fv = $res | Where-Object { $_ -match 'FLUTTERVIEW' }
    Log "$what zoomed=$([W]::IsZoomed($h)) client=$c children=[$($res -join '; ')] match=$(($fv -replace '^.*=','') -eq $c)"
  }
  function Grab { # 96x54 sample of the screen
    $b = New-Object System.Drawing.Bitmap 1920, 1080; $g = [System.Drawing.Graphics]::FromImage($b); $g.CopyFromScreen(0, 0, 0, 0, $b.Size); $g.Dispose()
    $c = [W]::ClientScreen($h) -split '[ ,x]' | ForEach-Object { [int]$_ }; $v = New-Object 'System.Collections.Generic.List[int]'
    for ($y = 5; $y -lt $c[3] - 5; $y += 12) { for ($x = 5; $x -lt $c[2] - 5; $x += 17) { $p = $b.GetPixel($c[0] + $x, $c[1] + $y); $v.Add([int](($p.R + $p.G + $p.B) / 3)) } }
    $b.Dispose(); , $v
  }
  function Compare-Px($a, $b) { if ($a.Count -ne $b.Count) { return "size differs" }; $n = 0; for ($i = 0; $i -lt $a.Count; $i++) { if ([Math]::Abs($a[$i] - $b[$i]) -gt 24) { $n++ } }; "{0:P2} of {1} samples" -f ($n / $a.Count), $a.Count }
  function Front { if (UserActive) { throw 'user became active - stopped' }; [void][W]::SetForegroundWindow($h); Start-Sleep -Milliseconds 300; if ([W]::GetForegroundWindow() -ne $h) { throw 'not foreground' } }
  function Btn([string]$what) { $e = $null; for ($t = 0; $t -lt 5 -and -not $e; $t++) { $e = [Acc]::Tree($h, 1500) | Where-Object { ("$($_.Name)" -split "`n")[0].Trim() -match $(if ($what -eq 'leave') { '^צא ממסך מלא' } else { '^מזער$' }) -and $_.W -gt 0 } | Select-Object -First 1; if (-not $e) { if ($t -eq 1) { [W]::Move(960, 1); Mark }; Start-Sleep -Milliseconds 500 } }
    if (-not $e) { ([Acc]::Tree($h, 1500) | Where-Object { $_.Y -lt 130 -and $_.Role -eq 43 } | ForEach-Object { Log "     $("$_".Trim())" }); throw "$what`: button not found" }; if ([W]::GetForegroundWindow() -ne $h) { throw 'not in front' }; Log "  $what button '$(($e.Name -split "`n")[0])' at $($e.X),$($e.Y) $($e.W)x$($e.H)"; [W]::Click([int]($e.X + $e.W * $(if ($what -eq 'leave') { 0.5 } else { 1.5 })), [int]($e.Y + $e.H / 2)); Mark; [W]::Move(700, 600); Mark }
  foreach ($mode in 'normal', 'max', 'normal') {
    [void][W]::ShowWin($h, $(if ($mode -eq 'max') { 3 } else { 1 })); Start-Sleep -Seconds 1; Front; [W]::Move(700, 600); Mark; Start-Sleep -Milliseconds 900
    $before = Grab; Rects "$mode before"
    Btn 'enter'; Start-Sleep -Milliseconds 1500; Rects "$mode in full screen"
    Btn 'leave'; Start-Sleep -Milliseconds 1000; Rects "$mode out+1s"; Start-Sleep -Milliseconds 1200; Rects "$mode out+2s"
    Log "  pixels before/after: $(Compare-Px $before (Grab)) | rect=$(($r2 = [W]::Rect($h)).L),$($r2.T),$($r2.R),$($r2.B)"
  }
  # the second way of the report: enter by the button, then go to the library (automatic exit)
  Front; $before = Grab; Btn 'enter'; Start-Sleep -Milliseconds 1200; [W]::Combo(0x11, 0x4C); Mark; Start-Sleep -Seconds 2; Rects 'Ctrl+L to library'; $r2 = [W]::Rect($h); Log "  rect=$($r2.L),$($r2.T),$($r2.R),$($r2.B)"
} catch { Log "ERROR: $_" }
finally {
  $p = Get-Process -Id $procId -ErrorAction SilentlyContinue
  if ($p) { $null = $p.CloseMainWindow(); if (-not $p.WaitForExit(10000)) { Stop-Process -Id $procId -Force } }
  if ($script:p2 -and -not $script:p2.HasExited) { Stop-Process -Id $script:p2.Id -Force }
  Stop-Process -Id $other.Id -ErrorAction SilentlyContinue
  Log 'closed'; Get-Content $out
}
