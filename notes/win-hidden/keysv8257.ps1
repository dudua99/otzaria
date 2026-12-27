# #8257: a restored smart-search tab after a restart: do Ctrl+Tab / Ctrl+W work without a click? The window title tells which tab is shown.
param([Parameter(Mandatory)][string]$Label, [int]$BookId = 1, [int]$WaitSec = 16)
$ErrorActionPreference = 'Stop'; Set-Location $PSScriptRoot; . .\uia.ps1
Add-Type -Namespace X -Name T -MemberDefinition '[DllImport("user32.dll",CharSet=CharSet.Unicode)] public static extern int GetWindowTextW(IntPtr h, System.Text.StringBuilder s, int n);'
$out = Join-Path $PSScriptRoot "keysv8257_$Label.txt"; "== $Label $(Get-Date -Format s) idle=$(Idle-Sec)" | Set-Content $out
function Log($t) { Add-Content $out $t }
$dir = Join-Path $env:USERPROFILE "Desktop\תכנות\otzaria-win1812-run\$Label"; $exe = Join-Path $dir 'otzaria.exe'
$script:tick = $null; $script:procId = 0
function Mark { $script:tick = [Environment]::TickCount - [int][W]::IdleMs() }
Add-Type -Namespace X -Name G -MemberDefinition '[StructLayout(LayoutKind.Sequential)] public struct GI { public int cb; public int flags; public IntPtr a, f, c, m, ms, ca; public int l,t,r,b; } [DllImport("user32.dll")] public static extern bool GetGUIThreadInfo(uint t, ref GI g); [DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr h, IntPtr p);'
function WF($h) { $g = New-Object X.G+GI; $g.cb = [Runtime.InteropServices.Marshal]::SizeOf($g); [void][X.G]::GetGUIThreadInfo([X.G]::GetWindowThreadProcessId($h, [IntPtr]::Zero), [ref]$g); if ($g.f -eq [IntPtr]::Zero) { '<none>' } else { [W]::ClassOf($g.f) } }
function Check { if ($null -ne $script:tick) { $li = [Environment]::TickCount - [int][W]::IdleMs(); if ($li - $script:tick -gt 600) { throw "USER: input after mine" } } }
function Title($h) { $s = New-Object System.Text.StringBuilder 400; [void][X.T]::GetWindowTextW($h, $s, 400); $s.ToString() }
function Front($h) { for ($i = 0; $i -lt 4 -and [W]::GetForegroundWindow() -ne $h; $i++) { [W]::Tap(0x12); [void][W]::SetForegroundWindow($h); Start-Sleep -Milliseconds 400 }; if ([W]::GetForegroundWindow() -ne $h) { [void][W]::ShowWin($h, 6); Start-Sleep -Milliseconds 600; [void][W]::ShowWin($h, 9); Start-Sleep -Milliseconds 800 }; if ([W]::GetForegroundWindow() -ne $h) { throw 'window did not come to the front' }; Mark }
function Send($h, [int]$vk) { Check; if ([W]::GetForegroundWindow() -ne $h) { Log "   (not in front: $([W]::ClassOf([W]::GetForegroundWindow())))"; Front $h; Start-Sleep -Milliseconds 300 }; [W]::Combo(0x11, $vk); Mark; Start-Sleep -Milliseconds 1500 }
function Start-App([string]$uri) {
  $a = @{ Label = $Label; NoCopy = $true; KeepProfile = $true }; if ($uri) { $a.AppArgs = $uri }; $script:so = Join-Path $PSScriptRoot "so_$Label.txt"; $a.StdOut = $script:so
  $r = .\launch.ps1 @a; $script:procId = [int](($r -split ' ')[0] -replace 'pid=', '')
  $h = $null; for ($i = 0; $i -lt 160 -and -not $h; $i++) { Start-Sleep -Milliseconds 500; $h = Get-MainHwnd $script:procId }
  if (-not $h) { throw 'NO MAIN WINDOW' }; Start-Sleep -Seconds $WaitSec; $h }
function St($h) { [Console]::OutputEncoding = [Text.Encoding]::UTF8; $f = "$((node vm.mjs $script:so focus) -join ' ')"; $k = if ($f -match 'global_keyboard_shortcuts \[PRIMARY') { 'global scope' } elseif ($f -match '(\S*FocusNode#\w+\([^\[]*)\[PRIMARY') { $Matches[1] } else { '?' }; "$(Title $h) | win32=$(WF $h) | flutter=$k" }
function Hop($h, [string]$tag) { Log "[$tag] front=$([W]::GetForegroundWindow() -eq $h) $(St $h)"; foreach ($n in 1, 2) { Send $h 0x09; Log "   Ctrl+Tab -> $(St $h)" } }
function End-App { $p = Get-Process -Id $script:procId -ErrorAction SilentlyContinue; if ($p) { $null = $p.CloseMainWindow(); if (-not $p.WaitForExit(12000)) { Log 'closed by force'; Stop-Process -Id $script:procId -Force; [void]$p.WaitForExit(5000) } }; Start-Sleep -Seconds 1 }
try {
  if ((Idle-Sec) -lt 300 -and -not $env:OTZ_CHAIN) { throw 'user active' }
  .\launch.ps1 -Label $Label -NoCopy -NoStart
  $h = Start-App "otzaria://open/book/$BookId"; Log "book:   $(Title $h)"
  $null = Start-Process $exe 'otzaria://open/search?q=%D7%A9%D7%9C%D7%95%D7%9D&mode=smart' -PassThru; Start-Sleep -Seconds 8; Log "smart:  $(Title $h)"
  End-App
  $h = Start-App ''; Mark; Hop $h 'restart'
  # another app in front, then back by taskbar-like activation
  $np = Start-Process conhost.exe -ArgumentList 'cmd.exe','/k','title other' -PassThru; Start-Sleep -Seconds 3; Front $h; Start-Sleep -Milliseconds 600; Hop $h 'other app and back'
  [void][W]::ShowWin($h, 6); Start-Sleep -Seconds 1; [void][W]::ShowWin($h, 9); Start-Sleep -Seconds 1; Front $h; Hop $h 'minimize and restore'
  $r = [W]::Rect($h); [W]::Click([int](($r.L + $r.R) / 2), $r.T + 12); Mark; Start-Sleep -Milliseconds 700; Hop $h 'click on the title bar'
  End-App
  # start by the launcher, as the installed shortcut does
  Start-Process (Join-Path $dir 'otzaria_launcher.exe') -WorkingDirectory $dir; $h = $null
  for ($i = 0; $i -lt 60 -and -not $h; $i++) { Start-Sleep -Milliseconds 500; $script:procId = Get-AppPid "otzaria-win1812-run\$Label"; if ($script:procId) { $h = Get-MainHwnd $script:procId } }
  if (-not $h) { throw 'launcher: no window' }; Start-Sleep -Seconds $WaitSec; Log "[launcher] front=$([W]::GetForegroundWindow() -eq $h) $(Title $h) win32=$(WF $h)"; if ([W]::GetForegroundWindow() -ne $h) { Front $h; Log "   fronted win32=$(WF $h)" }; Mark
  Send $h 0x09; Log "   Ctrl+Tab -> $(Title $h)"
  End-App
  Log 'DONE'
} catch { Log "STOPPED: $_"; if ($script:procId) { End-App } }
if ($np -and -not $np.HasExited) { Stop-Process -Id $np.Id }
Get-Content $out
