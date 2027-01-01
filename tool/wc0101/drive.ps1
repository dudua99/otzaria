# זמני (wincheck0101, לא ל-PR): פעולות אמיתיות על otzaria.exe (release) ב-windows-2025.
param([string]$exe, [string]$out)
$ErrorActionPreference = 'Continue'
New-Item -ItemType Directory -Force $out | Out-Null
$report = Join-Path $out 'drive.txt'
function W($s) { "[{0:HH:mm:ss}] {1}" -f (Get-Date), $s | Tee-Object -FilePath $report -Append }
Add-Type -AssemblyName System.Drawing, System.Windows.Forms, UIAutomationClient, UIAutomationTypes
Add-Type -ReferencedAssemblies System.Drawing @"
using System; using System.Text; using System.Drawing; using System.Collections.Generic; using System.Runtime.InteropServices;
public static class U {
  public delegate bool EnumProc(IntPtr h, IntPtr p);
  [StructLayout(LayoutKind.Sequential)] public struct RECT { public int L, T, R, B; }
  [DllImport("user32.dll")] public static extern bool EnumWindows(EnumProc cb, IntPtr p);
  [DllImport("user32.dll")] public static extern int GetWindowThreadProcessId(IntPtr h, out int pid);
  [DllImport("user32.dll")] public static extern bool IsWindowVisible(IntPtr h);
  [DllImport("user32.dll")] public static extern bool IsIconic(IntPtr h);
  [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
  [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern int GetClassName(IntPtr h, StringBuilder s, int n);
  [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern int GetWindowText(IntPtr h, StringBuilder s, int n);
  [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h, int cmd);
  [DllImport("user32.dll")] public static extern bool PostMessage(IntPtr h, uint m, IntPtr w, IntPtr l);
  [DllImport("user32.dll")] public static extern IntPtr SendMessageTimeout(IntPtr h, uint m, IntPtr w, IntPtr l, uint flags, uint timeout, out IntPtr res);
  [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
  [DllImport("user32.dll")] public static extern IntPtr GetForegroundWindow();
  [DllImport("user32.dll")] public static extern bool SetCursorPos(int x, int y);
  [DllImport("user32.dll")] public static extern void mouse_event(uint f, int x, int y, uint d, UIntPtr e);
  [DllImport("user32.dll")] public static extern void keybd_event(byte vk, byte scan, uint f, UIntPtr e);
  [DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
  [DllImport("kernel32.dll")] public static extern IntPtr OpenThread(uint access, bool inherit, int id);
  [DllImport("kernel32.dll")] public static extern int SuspendThread(IntPtr h);
  [DllImport("kernel32.dll")] public static extern int ResumeThread(IntPtr h);
  [DllImport("kernel32.dll")] public static extern bool CloseHandle(IntPtr h);
  [DllImport("dwmapi.dll")] public static extern int DwmGetWindowAttribute(IntPtr h, int a, out int v, int size);
  // touch injection
  [StructLayout(LayoutKind.Sequential)] public struct POINT { public int X, Y; }
  [StructLayout(LayoutKind.Sequential)] public struct POINTER_INFO {
    public int pointerType; public uint pointerId; public uint frameId; public int pointerFlags;
    public IntPtr sourceDevice; public IntPtr hwndTarget; public POINT ptPixelLocation; public POINT ptHimetricLocation;
    public POINT ptPixelLocationRaw; public POINT ptHimetricLocationRaw; public uint dwTime; public uint historyCount;
    public int InputData; public uint dwKeyStates; public ulong PerformanceCount; public int ButtonChangeType; }
  [StructLayout(LayoutKind.Sequential)] public struct POINTER_TOUCH_INFO {
    public POINTER_INFO pointerInfo; public int touchFlags; public int touchMask; public RECT rcContact; public RECT rcContactRaw;
    public uint orientation; public uint pressure; }
  [DllImport("user32.dll")] public static extern bool InitializeTouchInjection(uint max, int mode);
  [DllImport("user32.dll", SetLastError=true)] public static extern bool InjectTouchInput(int count, POINTER_TOUCH_INFO[] c);
  public static string Tap(int x, int y) {
    var c = new POINTER_TOUCH_INFO[1];
    c[0].pointerInfo.pointerType = 2; c[0].pointerInfo.pointerId = 0;
    c[0].pointerInfo.ptPixelLocation.X = x; c[0].pointerInfo.ptPixelLocation.Y = y;
    c[0].touchFlags = 0; c[0].touchMask = 7; c[0].orientation = 90; c[0].pressure = 32000;
    c[0].rcContact.L = x - 2; c[0].rcContact.R = x + 2; c[0].rcContact.T = y - 2; c[0].rcContact.B = y + 2;
    c[0].pointerInfo.pointerFlags = 0x2 | 0x4 | 0x10000; // INRANGE|INCONTACT|DOWN
    bool a = InjectTouchInput(1, c); int ea = Marshal.GetLastWin32Error();
    System.Threading.Thread.Sleep(80);
    c[0].pointerInfo.pointerFlags = 0x40000; // UP
    bool b = InjectTouchInput(1, c); int eb = Marshal.GetLastWin32Error();
    return "down=" + a + "/" + ea + " up=" + b + "/" + eb;
  }
  public static List<IntPtr> Windows(int pid) {
    var l = new List<IntPtr>();
    EnumWindows((h, p) => { int w; GetWindowThreadProcessId(h, out w); if ((pid == 0 || w == pid) && IsWindowVisible(h)) l.Add(h); return true; }, IntPtr.Zero);
    return l;
  }
  public static List<IntPtr> AllWindows(int pid) {
    var l = new List<IntPtr>();
    EnumWindows((h, p) => { int w; GetWindowThreadProcessId(h, out w); if (w == pid) l.Add(h); return true; }, IntPtr.Zero);
    return l;
  }
  public static string Describe(IntPtr h) {
    var c = new StringBuilder(256); GetClassName(h, c, 256); var t = new StringBuilder(256); GetWindowText(h, t, 256);
    RECT r; GetWindowRect(h, out r); int cloak = 0; DwmGetWindowAttribute(h, 14, out cloak, 4); int pid; GetWindowThreadProcessId(h, out pid);
    return String.Format("{0} pid={1} class={2} title='{3}' rect=({4},{5})-({6},{7}) iconic={8} cloaked={9} visible={10}", h, pid, c, t, r.L, r.T, r.R, r.B, IsIconic(h), cloak, IsWindowVisible(h));
  }
  public static int Pid(IntPtr h) { int p; GetWindowThreadProcessId(h, out p); return p; }
  public static int Tid(IntPtr h) { int p; return GetWindowThreadProcessId(h, out p); }
  public static int Cloaked(IntPtr h) { int v = 0; DwmGetWindowAttribute(h, 14, out v, 4); return v; }
  public static string Cls(IntPtr h) { var c = new StringBuilder(256); GetClassName(h, c, 256); return c.ToString(); }
  public static int Area(IntPtr h) { RECT r; GetWindowRect(h, out r); return (r.R - r.L) * (r.B - r.T); }
  public static bool Responds(IntPtr h, uint ms) { IntPtr res; return SendMessageTimeout(h, 0, IntPtr.Zero, IntPtr.Zero, 2, ms, out res) != IntPtr.Zero; }
  public static Bitmap Shot(IntPtr h) {
    RECT r; GetWindowRect(h, out r); int w = Math.Max(1, r.R - r.L), ht = Math.Max(1, r.B - r.T);
    var b = new Bitmap(w, ht); using (var g = Graphics.FromImage(b)) g.CopyFromScreen(r.L, r.T, 0, 0, new Size(w, ht)); return b;
  }
  public static string Stats(Bitmap b) {
    var colors = new HashSet<int>(); int black = 0, n = 0;
    for (int y = 0; y < b.Height; y += 5) for (int x = 0; x < b.Width; x += 5) { var c = b.GetPixel(x, y); colors.Add(c.ToArgb()); n++; if (c.R < 8 && c.G < 8 && c.B < 8) black++; }
    return "colors=" + colors.Count + " black=" + (100.0 * black / Math.Max(1, n)).ToString("0.0") + "%";
  }
  public static string Diff(Bitmap a, Bitmap b) {
    if (a.Width != b.Width || a.Height != b.Height) return "size " + a.Width + "x" + a.Height + " vs " + b.Width + "x" + b.Height;
    int d = 0, n = 0;
    for (int y = 0; y < a.Height; y += 5) for (int x = 0; x < a.Width; x += 5) { var p = a.GetPixel(x, y); var q = b.GetPixel(x, y); n++; if (Math.Abs(p.R - q.R) + Math.Abs(p.G - q.G) + Math.Abs(p.B - q.B) > 45) d++; }
    return "differ=" + (100.0 * d / Math.Max(1, n)).ToString("0.00") + "%";
  }
}
"@
[U]::SetProcessDPIAware() | Out-Null
$log = Join-Path $env:APPDATA 'otzaria\logs\errors.txt'
function ErrLen { if (Test-Path -LiteralPath $log) { (Get-Item -LiteralPath $log).Length } else { 0 } }
function ErrSince($pos) { if (-not (Test-Path -LiteralPath $log)) { return '' }; $b = [IO.File]::ReadAllBytes($log); if ($b.Length -le $pos) { return '' }; [Text.Encoding]::UTF8.GetString($b, $pos, $b.Length - $pos) }
function Main($pid_) { [U]::Windows($pid_) | Where-Object { [U]::Cls($_) -notmatch 'Splash' } | Sort-Object { -[U]::Area($_) } | Select-Object -First 1 }
function Cpu($p) { $p.Refresh(); $p.TotalProcessorTime.TotalMilliseconds }
function Front($h) { [U]::keybd_event(0x12, 0, 0, [UIntPtr]::Zero); [U]::SetForegroundWindow($h) | Out-Null; [U]::keybd_event(0x12, 0, 2, [UIntPtr]::Zero); Start-Sleep -Milliseconds 400 }
function Keyboards { [U]::Windows(0) | Where-Object { $c = [U]::Cls($_); ($c -eq 'IPTip_Main_Window') -or ($c -eq 'Windows.UI.Core.CoreWindow' -and (Get-Process -Id ([U]::Pid($_)) -ErrorAction SilentlyContinue).ProcessName -match 'TextInputHost|TabTip') } | ForEach-Object { [U]::Describe($_) } }

W "services: $((Get-Service TabletInputService, TextInputManagementService -ErrorAction SilentlyContinue | ForEach-Object { $_.Name + '=' + $_.Status + '/' + $_.StartType }) -join ', ')"
W "os: $((Get-CimInstance Win32_OperatingSystem).Caption) $((Get-CimInstance Win32_OperatingSystem).Version)"
$err0 = ErrLen
$p = Start-Process -FilePath $exe -PassThru
W "started pid=$($p.Id)"
$h = [IntPtr]::Zero
for ($i = 0; $i -lt 90; $i++) { Start-Sleep 1; $h = Main $p.Id; if ($h -and [U]::Area($h) -gt 40000) { break } }
W "after wait: main=$h exited=$($p.HasExited) MainWindowHandle=$($p.MainWindowHandle)"
[U]::AllWindows($p.Id) | ForEach-Object { W ("all-window " + [U]::Describe($_)) }
[System.Windows.Forms.Screen]::PrimaryScreen.Bounds | ForEach-Object { W "screen $($_.Width)x$($_.Height)"; $b = New-Object System.Drawing.Bitmap $_.Width, $_.Height; $g = [System.Drawing.Graphics]::FromImage($b); $g.CopyFromScreen($_.Location, [System.Drawing.Point]::Empty, $_.Size); $b.Save((Join-Path $out 's0-screen.png')); W "screen stats $([U]::Stats($b))" }
if (-not $h -or [U]::Area($h) -le 40000) {
  $cand = [U]::AllWindows($p.Id) | Sort-Object { -[U]::Area($_) } | Select-Object -First 1
  if ($cand) { W "using the largest window even if hidden: $([U]::Describe($cand))"; [U]::ShowWindow($cand, 5) | Out-Null; Start-Sleep 3; $h = $cand }
}
if (-not $h) { W 'NO WINDOW'; $p | Stop-Process -Force -ErrorAction SilentlyContinue; exit 1 }
Start-Sleep 25
$h2 = Main $p.Id; if ($h2 -and [U]::Area($h2) -gt 40000) { $h = $h2 }
[U]::Windows($p.Id) | ForEach-Object { W ("window " + [U]::Describe($_)) }
Front $h
$s0 = [U]::Shot($h); $s0.Save((Join-Path $out 's0-start.png')); W "start shot $([U]::Stats($s0)) foreground=$([U]::GetForegroundWindow() -eq $h)"

# ---------- #8536: מזעור ----------
W '=== #8536 minimise'
$c = Cpu $p; Start-Sleep 10; W ("cpu normal 10s: {0:0} ms" -f ((Cpu $p) - $c))
for ($round = 1; $round -le 5; $round++) {
  if ($round -le 3) { [U]::PostMessage($h, 0x112, [IntPtr]0xF020, [IntPtr]::Zero) | Out-Null } else { [U]::ShowWindow($h, 6) | Out-Null }
  Start-Sleep 3
  $c = Cpu $p; Start-Sleep 10; $min = (Cpu $p) - $c
  $iconic = [U]::IsIconic($h)
  if ($round -le 3) { [U]::PostMessage($h, 0x112, [IntPtr]0xF120, [IntPtr]::Zero) | Out-Null } else { [U]::ShowWindow($h, 9) | Out-Null }
  Start-Sleep 3; Front $h; Start-Sleep 1
  $s = [U]::Shot($h); $s.Save((Join-Path $out "s1-restore$round.png"))
  W ("round {0} ({1}): iconic={2} cpu minimised 10s={3:0} ms; restored responds={4} {5} vs start {6} iconic_after={7}" -f $round, $(if ($round -le 3) { 'SC_MINIMIZE/SC_RESTORE' } else { 'ShowWindow' }), $iconic, $min, [U]::Responds($h, 3000), [U]::Stats($s), [U]::Diff($s0, $s), [U]::IsIconic($h))
}
W "errors.txt new after minimise: $(ErrSince $err0)"

# ---------- #8464: פקודת מערכת ותקיעה ----------
W '=== #8464 system command'
$e1 = ErrLen
Front $h
[U]::PostMessage($h, 0x112, [IntPtr]0xF100, [IntPtr]0x20) | Out-Null   # SC_KEYMENU + space = תפריט המערכת
Start-Sleep 2
W ("system menu open: menus=" + (([U]::Windows(0) | Where-Object { [U]::Cls($_) -eq '#32768' }) | Measure-Object).Count + " responds-during-menu=" + [U]::Responds($h, 3000))
Start-Sleep 15
[U]::keybd_event(0x1B, 0, 0, [UIntPtr]::Zero); [U]::keybd_event(0x1B, 0, 2, [UIntPtr]::Zero); Start-Sleep -Milliseconds 300
[U]::keybd_event(0x1B, 0, 0, [UIntPtr]::Zero); [U]::keybd_event(0x1B, 0, 2, [UIntPtr]::Zero); Start-Sleep 2
W ("after 17s in the menu and Esc: menus=" + (([U]::Windows(0) | Where-Object { [U]::Cls($_) -eq '#32768' }) | Measure-Object).Count + " responds=" + [U]::Responds($h, 3000))
$new = ErrSince $e1; W ("errors.txt new during an open system menu (must have no AppHang): " + $(if ($new) { $new } else { '(nothing)' }))

$e2 = ErrLen
Front $h
[U]::PostMessage($h, 0x112, [IntPtr]0xF100, [IntPtr]0x20) | Out-Null
Start-Sleep 2
$tid = [U]::Tid($h)
$th = [U]::OpenThread(0x0002, $false, $tid)
W "suspend UI thread $tid inside the system menu for 16s: prev=$([U]::SuspendThread($th))"
Start-Sleep 16
W "resume: prev=$([U]::ResumeThread($th))"; [U]::CloseHandle($th) | Out-Null
Start-Sleep 6
[U]::keybd_event(0x1B, 0, 0, [UIntPtr]::Zero); [U]::keybd_event(0x1B, 0, 2, [UIntPtr]::Zero); Start-Sleep -Milliseconds 300
[U]::keybd_event(0x1B, 0, 0, [UIntPtr]::Zero); [U]::keybd_event(0x1B, 0, 2, [UIntPtr]::Zero); Start-Sleep 3
W ("after the hang: responds=" + [U]::Responds($h, 3000))
$new = ErrSince $e2; $new | Set-Content -LiteralPath (Join-Path $out 'hang-record.txt') -Encoding UTF8
W ("hang record lines: " + (($new -split "`n") | Where-Object { $_ -match 'Message:|Last system command|UI wait chain|recovered|Recovered|Sample|Detected' } | ForEach-Object { $_.Trim() }) -join ' | ')

# ---------- #8516: מקלדת מגע ----------
W '=== #8516 touch keyboard'
Front $h
$root = [System.Windows.Automation.AutomationElement]::FromHandle($h)
$edits = $null
for ($i = 0; $i -lt 4 -and -not $edits; $i++) {
  Start-Sleep 3
  $edits = $root.FindAll([System.Windows.Automation.TreeScope]::Descendants, (New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::ControlTypeProperty, [System.Windows.Automation.ControlType]::Edit)))
  if ($edits.Count -eq 0) { $edits = $null }
}
$all = $root.FindAll([System.Windows.Automation.TreeScope]::Descendants, [System.Windows.Automation.Condition]::TrueCondition)
W "uia elements=$($all.Count) edits=$(if ($edits) { $edits.Count } else { 0 })"
$all | Select-Object -First 150 | ForEach-Object { $_.Current.ControlType.ProgrammaticName + " '" + $_.Current.Name + "' " + $_.Current.BoundingRectangle } | Set-Content -LiteralPath (Join-Path $out 'uia.txt') -Encoding UTF8
W "touch injection init: $([U]::InitializeTouchInjection(1, 3))"
W "keyboards before: $((Keyboards) -join ' ; ')"
if ($edits) {
  $r = $edits[0].Current.BoundingRectangle; $cx = [int]($r.X + $r.Width / 2); $cy = [int]($r.Y + $r.Height / 2)
  W "edit '$($edits[0].Current.Name)' at $cx,$cy"
  [U]::SetCursorPos($cx, $cy) | Out-Null; [U]::mouse_event(2, 0, 0, 0, [UIntPtr]::Zero); [U]::mouse_event(4, 0, 0, 0, [UIntPtr]::Zero); Start-Sleep 3
  W "after MOUSE click: focused=$($edits[0].Current.HasKeyboardFocus) keyboards: $((Keyboards) -join ' ; ')"
  $s = [U]::Shot($h); $s.Save((Join-Path $out 's2-mouse.png'))
  [U]::SetCursorPos($cx, $cy + 200) | Out-Null; [U]::mouse_event(2, 0, 0, 0, [UIntPtr]::Zero); [U]::mouse_event(4, 0, 0, 0, [UIntPtr]::Zero); Start-Sleep 2
  W "TOUCH tap: $([U]::Tap($cx, $cy))"; Start-Sleep 4
  W "after TOUCH tap: focused=$($edits[0].Current.HasKeyboardFocus) keyboards: $((Keyboards) -join ' ; ')"
  [System.Windows.Forms.Screen]::PrimaryScreen.Bounds | ForEach-Object { $b = New-Object System.Drawing.Bitmap $_.Width, $_.Height; $g = [System.Drawing.Graphics]::FromImage($b); $g.CopyFromScreen($_.Location, [System.Drawing.Point]::Empty, $_.Size); $b.Save((Join-Path $out 's3-touch-screen.png')) }
  [U]::SetCursorPos($cx, $cy + 200) | Out-Null; [U]::mouse_event(2, 0, 0, 0, [UIntPtr]::Zero); [U]::mouse_event(4, 0, 0, 0, [UIntPtr]::Zero); Start-Sleep 3
  W "after mouse click outside: keyboards: $((Keyboards) -join ' ; ')"
  W "responds=$([U]::Responds($h, 3000))"
}

# ---------- סגירה ----------
W '=== close'
[U]::PostMessage($h, 0x10, [IntPtr]::Zero, [IntPtr]::Zero) | Out-Null
$exited = $p.WaitForExit(30000)
W "exited=$exited code=$(if ($exited) { $p.ExitCode } else { 'n/a' })"
if (-not $exited) { $p | Stop-Process -Force }
Get-Process otzaria -ErrorAction SilentlyContinue | Stop-Process -Force
$all = ErrSince $err0; $all | Set-Content -LiteralPath (Join-Path $out 'errors-new.txt') -Encoding UTF8
W "errors.txt new total bytes: $($all.Length)"
