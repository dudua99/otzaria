# Temporary (winreader30, not for a PR): UI Automation client that dumps the
# tree of the running Otzaria window as Narrator sees it (control view), and
# sends real keys, recording the UIA focused element and the caret after each.
# Runs in Windows PowerShell 5.1; protocol files in C:\wr30 (req-N.json -> ack-N.txt).
$ErrorActionPreference = 'Continue'
$io = 'C:\wr30real'
New-Item -ItemType Directory -Force $io | Out-Null
Add-Type -AssemblyName UIAutomationClient
Add-Type -AssemblyName UIAutomationTypes
Add-Type -ReferencedAssemblies UIAutomationClient, UIAutomationTypes -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
using System.Windows.Automation;
public static class W {
  [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
  [DllImport("user32.dll")] public static extern IntPtr GetForegroundWindow();
  [DllImport("user32.dll")] public static extern void keybd_event(byte vk, byte sc, uint f, UIntPtr x);
  [DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr h, out uint pid);
  [StructLayout(LayoutKind.Sequential)] public struct RECT { public int L, T, R, B; }
  [StructLayout(LayoutKind.Sequential)] public struct GUITHREADINFO {
    public int cbSize; public int flags; public IntPtr hwndActive; public IntPtr hwndFocus;
    public IntPtr hwndCapture; public IntPtr hwndMenuOwner; public IntPtr hwndMoveSize;
    public IntPtr hwndCaret; public RECT rcCaret; }
  [DllImport("user32.dll")] public static extern bool GetGUIThreadInfo(uint tid, ref GUITHREADINFO g);
  [DllImport("user32.dll")] public static extern int GetCaretBlinkTime();
  public static string Caret(IntPtr hwnd) {
    uint pid; uint tid = GetWindowThreadProcessId(hwnd, out pid);
    var g = new GUITHREADINFO(); g.cbSize = Marshal.SizeOf(g);
    if (!GetGUIThreadInfo(tid, ref g)) return "gti-failed";
    return "hwndCaret=" + g.hwndCaret + " rc=" + g.rcCaret.L + "," + g.rcCaret.T + "," + g.rcCaret.R + "," + g.rcCaret.B + " flags=" + g.flags + " hwndFocus=" + g.hwndFocus;
  }
  public static void Key(byte vk, bool shift) {
    if (shift) keybd_event(0x10, 0, 0, UIntPtr.Zero);
    keybd_event(vk, 0, 0, UIntPtr.Zero);
    keybd_event(vk, 0, 2, UIntPtr.Zero);
    if (shift) keybd_event(0x10, 0, 2, UIntPtr.Zero);
  }
  [DllImport("user32.dll")] public static extern bool SetCursorPos(int x, int y);
  [DllImport("user32.dll")] public static extern void mouse_event(uint f, uint dx, uint dy, uint d, UIntPtr x);
  [StructLayout(LayoutKind.Sequential)] public struct KEYBDINPUT { public ushort wVk; public ushort wScan; public uint dwFlags; public uint time; public IntPtr dwExtraInfo; }
  [StructLayout(LayoutKind.Explicit, Size = 40)] public struct INPUT { [FieldOffset(0)] public uint type; [FieldOffset(8)] public KEYBDINPUT ki; }
  [DllImport("user32.dll", SetLastError = true)] public static extern uint SendInput(uint n, INPUT[] inputs, int size);
  public static void Unicode(string s) {
    foreach (char c in s) {
      var a = new INPUT[2];
      a[0].type = 1; a[0].ki.wScan = c; a[0].ki.dwFlags = 4;
      a[1].type = 1; a[1].ki.wScan = c; a[1].ki.dwFlags = 4 | 2;
      SendInput(2, a, Marshal.SizeOf(typeof(INPUT)));
      System.Threading.Thread.Sleep(60);
    }
  }
  public static void Combo(byte[] mods, byte vk) {
    foreach (var m in mods) keybd_event(m, 0, 0, UIntPtr.Zero);
    keybd_event(vk, 0, 0, UIntPtr.Zero); keybd_event(vk, 0, 2, UIntPtr.Zero);
    for (int i = mods.Length - 1; i >= 0; i--) keybd_event(mods[i], 0, 2, UIntPtr.Zero);
  }
  public static void RightClick(int x, int y) { SetCursorPos(x, y); System.Threading.Thread.Sleep(100); mouse_event(8, 0, 0, 0, UIntPtr.Zero); mouse_event(16, 0, 0, 0, UIntPtr.Zero); }
  public static void LeftClick(int x, int y) { SetCursorPos(x, y); System.Threading.Thread.Sleep(100); mouse_event(2, 0, 0, 0, UIntPtr.Zero); mouse_event(4, 0, 0, 0, UIntPtr.Zero); }
  public static int FocusEvents = 0;
  public static string LastFocus = "";
  public static void Watch() {
    Automation.AddAutomationFocusChangedEventHandler((s, e) => {
      FocusEvents++;
      try { var el = s as AutomationElement; LastFocus = el.Current.ControlType.ProgrammaticName + "|" + el.Current.Name; } catch {}
    });
  }
}
'@
[W]::Watch()


$msok = $false
try {
  Add-Type -ReferencedAssemblies Accessibility -TypeDefinition (Get-Content -Raw -Encoding UTF8 "$PSScriptRoot\winreader30_msaa.cs")
  $msok = $true
  "msaa loaded" | Out-File -Append "$io\u3.log" -Encoding utf8
} catch { "msaa load failed: $_" | Out-File -Append "$io\u3.log" -Encoding utf8 }
$u3ok = $false
try {
  $pk = "$io\interop"
  New-Item -ItemType Directory -Force $pk | Out-Null
  Invoke-WebRequest -UseBasicParsing -Uri 'https://www.nuget.org/api/v2/package/Interop.UIAutomationClient/10.19041.0' -OutFile "$pk\i.zip"
  Add-Type -AssemblyName System.IO.Compression.FileSystem
  if (Test-Path "$pk\x") { Remove-Item -Recurse -Force "$pk\x" }
  [System.IO.Compression.ZipFile]::ExtractToDirectory("$pk\i.zip", "$pk\x")
  $dll = "$pk\x\lib\net45\Interop.UIAutomationClient.dll"
  if (-not (Test-Path $dll)) { $dll = $null }
  if (-not $dll) { $dll = (Get-ChildItem -Recurse "$pk\x" -Filter Interop.UIAutomationClient.dll | Select-Object -First 1).FullName }
  Add-Type -Path $dll
  Add-Type -ReferencedAssemblies $dll -TypeDefinition (Get-Content -Raw -Encoding UTF8 "$PSScriptRoot\winreader30_u3.cs")
  $u3ok = $true
  "u3 loaded from $dll" | Out-File -Append "$io\u3.log" -Encoding utf8
} catch { "u3 load failed: $_ $($_.Exception | Format-List -Force | Out-String)" | Out-File -Append "$io\u3.log" -Encoding utf8 }

$A = [System.Windows.Automation.AutomationElement]
$props = @(
  $A::NameProperty, $A::ControlTypeProperty, $A::AutomationIdProperty, $A::ClassNameProperty,
  $A::IsEnabledProperty, $A::IsKeyboardFocusableProperty, $A::HasKeyboardFocusProperty,
  $A::IsOffscreenProperty, $A::BoundingRectangleProperty, $A::HelpTextProperty, $A::ItemStatusProperty,
  $A::IsInvokePatternAvailableProperty, $A::IsTogglePatternAvailableProperty,
  $A::IsExpandCollapsePatternAvailableProperty, $A::IsSelectionItemPatternAvailableProperty,
  $A::IsValuePatternAvailableProperty, $A::IsScrollPatternAvailableProperty,
  $A::IsTextPatternAvailableProperty, $A::IsRangeValuePatternAvailableProperty,
  $A::IsScrollItemPatternAvailableProperty,
  [System.Windows.Automation.TogglePattern]::ToggleStateProperty,
  [System.Windows.Automation.ExpandCollapsePattern]::ExpandCollapseStateProperty,
  [System.Windows.Automation.SelectionItemPattern]::IsSelectedProperty,
  [System.Windows.Automation.ValuePattern]::ValueProperty
)
$extra = @()
foreach ($id in 30135, 30173, 30101) { # LiveSetting, HeadingLevel, LocalizedControlType? (30004)
  try { $p = [System.Windows.Automation.AutomationProperty]::LookupById($id); if ($p) { $extra += $p } } catch {}
}
$cr = New-Object System.Windows.Automation.CacheRequest
foreach ($p in $props + $extra) { try { $cr.Add($p) } catch {} }
$cr.TreeFilter = [System.Windows.Automation.Automation]::ControlViewCondition
$cr.TreeScope = [System.Windows.Automation.TreeScope]::Subtree
$cr.AutomationElementMode = [System.Windows.Automation.AutomationElementMode]::None

function Cached($el, $p) { try { $v = $el.GetCachedPropertyValue($p, $true); if ($v -eq [System.Windows.Automation.AutomationElement]::NotSupported) { return '' }; return $v } catch { return '' } }
function Clip($s) { $s = "$s" -replace "[`t`r`n]", ' '; if ($s.Length -gt 90) { $s.Substring(0, 90) + '...' } else { $s } }

function Find-Window($procId) {
  $cond = New-Object System.Windows.Automation.PropertyCondition($A::ProcessIdProperty, [int]$procId)
  $all = $A::RootElement.FindAll([System.Windows.Automation.TreeScope]::Children, $cond)
  foreach ($w in $all) { if ($w.Current.ClassName -eq 'FLUTTER_RUNNER_WIN32_WINDOW') { return $w } }
  if ($all.Count -gt 0) { return $all[0] }
  return $null
}

function Dump($win, $path) {
  $sw = [Diagnostics.Stopwatch]::StartNew()
  $root = $null
  try { $c = $cr.Activate(); try { $root = $win.GetUpdatedCache($cr) } finally { $c.Dispose() } } catch { "ERR $_" | Out-File $path; return }
  $lines = New-Object System.Collections.Generic.List[string]
  $lines.Add("depth`tctype`tname`tautoid`tclass`tenabled`tfocusable`thasfocus`toffscreen`trect`thelp`tstatus`tpatterns`ttoggle`texpand`tselected`tvalue`tlive`theading")
  $stack = New-Object System.Collections.Stack
  $stack.Push(@($root, 0))
  $n = 0
  while ($stack.Count -gt 0 -and $n -lt 6000) {
    $item = $stack.Pop(); $el = $item[0]; $d = $item[1]; $n++
    $ct = Cached $el $A::ControlTypeProperty
    $pat = @()
    foreach ($pp in @(@('Invoke', $A::IsInvokePatternAvailableProperty), @('Toggle', $A::IsTogglePatternAvailableProperty), @('ExpandCollapse', $A::IsExpandCollapsePatternAvailableProperty), @('SelectionItem', $A::IsSelectionItemPatternAvailableProperty), @('Value', $A::IsValuePatternAvailableProperty), @('Scroll', $A::IsScrollPatternAvailableProperty), @('Text', $A::IsTextPatternAvailableProperty), @('RangeValue', $A::IsRangeValuePatternAvailableProperty), @('ScrollItem', $A::IsScrollItemPatternAvailableProperty))) {
      if ((Cached $el $pp[1]) -eq $true) { $pat += $pp[0] }
    }
    $live = ''; $head = ''
    if ($extra.Count -ge 1) { $live = Cached $el $extra[0] }
    if ($extra.Count -ge 2) { $head = Cached $el $extra[1] }
    $r = Cached $el $A::BoundingRectangleProperty
    $rs = if ($r -is [System.Windows.Rect] -and -not $r.IsEmpty) { '{0:0},{1:0},{2:0}x{3:0}' -f $r.X, $r.Y, $r.Width, $r.Height } else { '' }
    $ctn = if ($ct) { $ct.ProgrammaticName -replace 'ControlType\.', '' } else { '' }
    $lines.Add((@($d, $ctn, (Clip (Cached $el $A::NameProperty)), (Clip (Cached $el $A::AutomationIdProperty)), (Cached $el $A::ClassNameProperty), (Cached $el $A::IsEnabledProperty), (Cached $el $A::IsKeyboardFocusableProperty), (Cached $el $A::HasKeyboardFocusProperty), (Cached $el $A::IsOffscreenProperty), $rs, (Clip (Cached $el $A::HelpTextProperty)), (Clip (Cached $el $A::ItemStatusProperty)), ($pat -join ','), (Cached $el ([System.Windows.Automation.TogglePattern]::ToggleStateProperty)), (Cached $el ([System.Windows.Automation.ExpandCollapsePattern]::ExpandCollapseStateProperty)), (Cached $el ([System.Windows.Automation.SelectionItemPattern]::IsSelectedProperty)), (Clip (Cached $el ([System.Windows.Automation.ValuePattern]::ValueProperty))), $live, $head) -join "`t"))
    $kids = $el.CachedChildren
    for ($i = $kids.Count - 1; $i -ge 0; $i--) { $stack.Push(@($kids[$i], ($d + 1))) }
  }
  $lines.Add("# nodes=$n ms=$($sw.ElapsedMilliseconds)")
  [IO.File]::WriteAllLines($path, $lines, [Text.Encoding]::UTF8)
}

function Focused() {
  $mf = ''; if ($msok) { try { $mf = " || msaa: " + [M]::Focus($hwnd) } catch { $mf = " || msaa ERR" } }
  if ($u3ok) { return ([U3]::Focused() + $mf) }
  try {
    $f = $A::FocusedElement
    $c = $f.Current
    $r = $c.BoundingRectangle
    $tp = ''
    try {
      $t = $f.GetCurrentPattern([System.Windows.Automation.TextPattern]::Pattern)
      $sel = $t.GetSelection()
      if ($sel.Length -gt 0) { $rects = $sel[0].GetBoundingRectangles(); $tp = "text-sel-rects=$($rects.Length)" + $(if ($rects.Length) { ' ' + $rects[0] } else { '' }) }
      else { $tp = 'text-no-sel' }
    } catch { $tp = 'no-text-pattern' }
    return (@(($c.ControlType.ProgrammaticName -replace 'ControlType\.', ''), (Clip $c.Name), (Clip $c.AutomationId), ('{0:0},{1:0},{2:0}x{3:0}' -f $r.X, $r.Y, $r.Width, $r.Height), $tp) -join "`t") + $mf
  } catch { return "ERR $_" }
}


$vk = @{ tab = 9; down = 0x28; up = 0x26; right = 0x27; left = 0x25; escape = 0x1B; enter = 0x0D; pagedown = 0x22; pageup = 0x21; home = 0x24; end = 0x23; space = 0x20; apps = 0x5D; f10 = 0x79; f6 = 0x75 }
$exe = $args[0]
"started $(Get-Date -Format o) blink=$([W]::GetCaretBlinkTime()) exe=$exe" | Out-File "$io\driver.log" -Encoding utf8
$proc = Start-Process -FilePath $exe -PassThru
$win = $null
for ($i = 0; $i -lt 180 -and -not $win; $i++) { Start-Sleep 1; try { $win = Find-Window $proc.Id; if ($win -and $win.Current.BoundingRectangle.Width -lt 50) { $win = $null } } catch { $win = $null } }
if (-not $win) { "no window" | Out-File -Append "$io\driver.log"; exit 1 }
$hwnd = [IntPtr]$win.Current.NativeWindowHandle
"window after ${i}s hwnd=$hwnd" | Out-File -Append "$io\driver.log"
$prev = 0
Start-Sleep 2
$diag = New-Object System.Collections.Generic.List[string]
foreach ($t in 0, 5, 15, 30) {
  if ($t -gt 0) { Start-Sleep -Seconds ($t - $prev) }
  $prev = $t
  $c2 = -1; try { $c2 = $win.FindAll([System.Windows.Automation.TreeScope]::Descendants, [System.Windows.Automation.Condition]::TrueCondition).Count } catch {}
  $c3 = -1; if ($u3ok) { try { $c3 = [U3]::Count($hwnd) } catch { $c3 = "ERR $_" } }
  $cm = -1; if ($msok) { try { $cm = [M]::Count($hwnd) } catch { $cm = "ERR $_" } }
  $diag.Add("t+${t}s uia2-raw-descendants=$c2 uia3-descendants=$c3 msaa-nodes=$cm")
}
[IO.File]::WriteAllLines("$io\diag.txt", $diag, [Text.Encoding]::UTF8)
$global:log = New-Object System.Collections.Generic.List[string]
$global:n = 0
function L($s) { $global:log.Add($s) }
function Fg() { [void][W]::SetForegroundWindow($hwnd); Start-Sleep -Milliseconds 300 }
function Snap($name) {
  $global:n++
  $sw = [Diagnostics.Stopwatch]::StartNew()
  $path = ("$io\uia-{0:00}-$name.tsv" -f $global:n)
  if ($u3ok) { try { [IO.File]::WriteAllText($path, [U3]::Dump($hwnd, 8000), [Text.Encoding]::UTF8) } catch { "ERR $_" | Out-File $path } } else { Dump $win $path }
  if ($msok) { try { [IO.File]::WriteAllText(($path -replace 'uia-', 'msaa-'), [M]::Walk($hwnd, 8000), [Text.Encoding]::UTF8) } catch { "ERR $_" | Out-File ($path -replace 'uia-', 'msaa-') } }
  L "== snap $($global:n) $name ($($sw.ElapsedMilliseconds) ms) focus: $(Focused)"
}
function Keys($name, $count) {
  for ($i = 1; $i -le $count; $i++) {
    Fg
    $before = [W]::FocusEvents
    [W]::Key([byte]$vk[$name], $false)
    Start-Sleep -Milliseconds 450
    L "$name#$i`t$(Focused)`tev+$([W]::FocusEvents - $before)`t$([W]::Caret($hwnd))"
  }
}
function ShiftTab($count) { for ($i = 1; $i -le $count; $i++) { Fg; [W]::Key(9, $true); Start-Sleep -Milliseconds 450; L "shifttab#$i`t$(Focused)" } }
function Combo($label, $mods, $key) { Fg; [W]::Combo($mods, $key); Start-Sleep -Milliseconds 1500; L "combo $label`t$(Focused)" }
function TypeU($s) { Fg; [W]::Unicode($s); Start-Sleep -Milliseconds 800; L "type`t$(Focused)`t$([W]::Caret($hwnd))" }
function Invoke-ByName($sub) {
  $all = $win.FindAll([System.Windows.Automation.TreeScope]::Descendants, [System.Windows.Automation.Condition]::TrueCondition)
  foreach ($e in $all) {
    try { if ($e.Current.Name -like "*$sub*") {
      try { $ip = $e.GetCurrentPattern([System.Windows.Automation.InvokePattern]::Pattern); $ip.Invoke(); Start-Sleep 2; L "invoke '$sub' -> $($e.Current.ControlType.ProgrammaticName) '$($e.Current.Name)' OK"; return $true }
      catch { L "invoke '$sub' found '$($e.Current.Name)' but no Invoke: $_" }
    } } catch {}
  }
  L "invoke '$sub' not found"; return $false
}
$CTRL = [byte]0x11; $SHIFT = [byte]0x10
function Step($name, [scriptblock]$body) {
  L ""; L "### $name"
  try { & $body } catch { L "STEP ERROR $name : $_" }
  [IO.File]::WriteAllLines("$io\keys.tsv", $global:log, [Text.Encoding]::UTF8)
}
Fg
Step 'home' { Snap 'home'; Keys 'tab' 25; ShiftTab 3 }
Step 'library' { Combo 'ctrl+l' @($CTRL) 0x4C; Snap 'library'; Keys 'down' 6; Keys 'right' 1; Keys 'tab' 8; Snap 'library-after' }
Step 'open-from-library' { Combo 'ctrl+l' @($CTRL) 0x4C; Start-Sleep 2; if ($u3ok) { L ([U3]::InvokeByName($hwnd, 'מדידה בינונית')) }; Start-Sleep 6; Snap 'reader-from-library' }
Step 'findref' { Combo 'ctrl+o' @($CTRL) 0x4F; L "caret $(Focused) $([W]::Caret($hwnd))"; TypeU 'מדידה בינונית'; Start-Sleep 3; Snap 'findref'; Keys 'enter' 1; Start-Sleep 6; Snap 'reader' }
Step 'reader-keys' { Keys 'tab' 20; Keys 'down' 5; Keys 'pagedown' 1; Snap 'reader-after-keys' }
Step 'ctxmenu-keyboard' { Combo 'shift+f10' @($SHIFT) 0x79; Snap 'ctx-shiftf10'; Keys 'escape' 1; Fg; [W]::Key(0x5D, $false); Start-Sleep 1; Snap 'ctx-appskey'; Keys 'escape' 1 }
Step 'ctxmenu-uia' { if ($u3ok) { L "focused before: $(Focused)"; L ("ShowContextMenu: " + [U3]::ShowContextMenuOnFocused()); Start-Sleep 2; Snap 'ctx-uia'; Keys 'escape' 1 } }
Step 'ctxmenu-mouse' { $r = $win.Current.BoundingRectangle; [W]::RightClick([int]($r.X + $r.Width * 0.45), [int]($r.Y + $r.Height * 0.5)); Start-Sleep 2; Snap 'ctx-mouse'; Keys 'down' 3; Keys 'escape' 1 }
Step 'commentary' { if ($u3ok) { L ([U3]::InvokeByName($hwnd, 'מפרשים')); Start-Sleep 3; Snap 'commentary' } elseif (Invoke-ByName 'מפרשים') { Start-Sleep 3; Snap 'commentary' } }
Step 'inbook' { Combo 'ctrl+f' @($CTRL) 0x46; TypeU 'ירוקה'; Keys 'enter' 1; Start-Sleep 4; Snap 'inbook'; Keys 'tab' 10; Keys 'down' 3; Keys 'escape' 1 }
Step 'bookmark-dialog' { Combo 'ctrl+b' @($CTRL) 0x42; Start-Sleep 2; Snap 'dialog-bookmark'; Keys 'tab' 5; Keys 'escape' 1 }
Step 'history' { Combo 'ctrl+h' @($CTRL) 0x48; Snap 'history'; Keys 'escape' 1 }
Step 'search' { Combo 'ctrl+shift+f' @($CTRL, $SHIFT) 0x46; Start-Sleep 2; L "caret $(Focused) $([W]::Caret($hwnd))"; TypeU 'בדיקה ירוקה'; Snap 'search'; Keys 'enter' 1; Start-Sleep 5; Snap 'search-results'; Keys 'tab' 12; Keys 'down' 3 }
Step 'settings' { Combo 'ctrl+comma' @($CTRL) 0xBC; Start-Sleep 2; Snap 'settings'; Keys 'tab' 25; Keys 'down' 3; Snap 'settings-after' }
Step 'more' { Combo 'ctrl+m' @($CTRL) 0x4D; Snap 'tools'; Keys 'escape' 1 }
L "lastFocusEvent=$([W]::LastFocus) total=$([W]::FocusEvents)"
[IO.File]::WriteAllLines("$io\keys.tsv", $global:log, [Text.Encoding]::UTF8)
Stop-Process -Id $proc.Id -Force
"ended $(Get-Date -Format o)" | Out-File -Append "$io\driver.log"
