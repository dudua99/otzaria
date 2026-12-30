# Temporary (winreader30, not for a PR): UI Automation client that dumps the
# tree of the running Otzaria window as Narrator sees it (control view), and
# sends real keys, recording the UIA focused element and the caret after each.
# Runs in Windows PowerShell 5.1; protocol files in C:\wr30 (req-N.json -> ack-N.txt).
$ErrorActionPreference = 'Continue'
$io = 'C:\wr30'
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
    return (@(($c.ControlType.ProgrammaticName -replace 'ControlType\.', ''), (Clip $c.Name), (Clip $c.AutomationId), ('{0:0},{1:0},{2:0}x{3:0}' -f $r.X, $r.Y, $r.Width, $r.Height), $tp) -join "`t")
  } catch { return "ERR $_" }
}

$vk = @{ tab = 9; shifttab = 9; down = 0x28; up = 0x26; right = 0x27; left = 0x25; escape = 0x1B; enter = 0x0D; pagedown = 0x22; home = 0x24; end = 0x23; space = 0x20 }
"started $(Get-Date -Format o) blink=$([W]::GetCaretBlinkTime())" | Out-File "$io\dumper.log"
$seen = @{}
$deadline = (Get-Date).AddMinutes(45)
while ((Get-Date) -lt $deadline) {
  if (Test-Path "$io\req-done.json") { break }
  $reqs = Get-ChildItem "$io\req-*.json" -ErrorAction SilentlyContinue | Where-Object { -not $seen.ContainsKey($_.Name) }
  foreach ($rf in $reqs) {
    $seen[$rf.Name] = 1
    try {
      $req = Get-Content $rf.FullName -Raw -Encoding UTF8 | ConvertFrom-Json
      $seq = $req.seq; $stage = $req.stage
      $win = Find-Window $req.pid
      if (-not $win) { "no window for pid $($req.pid)" | Out-File "$io\uia-$seq-$stage.tsv"; New-Item "$io\ack-$seq.txt" -ItemType File -Force | Out-Null; continue }
      $hwnd = [IntPtr]$win.Current.NativeWindowHandle
      Dump $win "$io\uia-$seq-$stage.tsv"
      $log = New-Object System.Collections.Generic.List[string]
      $fg = [W]::SetForegroundWindow($hwnd)
      Start-Sleep -Milliseconds 400
      $log.Add("fg=$fg foreground=$([W]::GetForegroundWindow()) hwnd=$hwnd focusEvents=$([W]::FocusEvents)")
      $log.Add("start`t$(Focused)`t$([W]::Caret($hwnd))")
      foreach ($k in $req.keys) {
        $parts = "$k".Split(':', 2); $name = $parts[0]; $arg = if ($parts.Length -gt 1) { $parts[1] } else { '1' }
        if ($name -eq 'caret') { $log.Add("caret`t$(Focused)`t$([W]::Caret($hwnd))"); continue }
        if ($name -eq 'type') {
          foreach ($ch in $arg.ToUpper().ToCharArray()) { [W]::Key([byte][char]$ch, $false); Start-Sleep -Milliseconds 150 }
          Start-Sleep -Milliseconds 400
          $log.Add("type $arg`t$(Focused)`t$([W]::Caret($hwnd))")
          continue
        }
        $count = [int]$arg
        for ($i = 1; $i -le $count; $i++) {
          $before = [W]::FocusEvents
          [W]::Key([byte]$vk[$name], ($name -eq 'shifttab'))
          Start-Sleep -Milliseconds 350
          $log.Add("$name#$i`t$(Focused)`tfocusEvents+$([W]::FocusEvents - $before)`t$([W]::Caret($hwnd))")
        }
      }
      $log.Add("lastFocusEvent=$([W]::LastFocus) total=$([W]::FocusEvents)")
      [IO.File]::WriteAllLines("$io\keys-$seq-$stage.tsv", $log, [Text.Encoding]::UTF8)
      Dump $win "$io\uia-$seq-$stage-after.tsv"
    } catch { "ERR $_ $($_.ScriptStackTrace)" | Out-File -Append "$io\dumper.log" }
    New-Item "$io\ack-$seq.txt" -ItemType File -Force | Out-Null
  }
  Start-Sleep -Milliseconds 300
}
"ended $(Get-Date -Format o)" | Out-File -Append "$io\dumper.log"
