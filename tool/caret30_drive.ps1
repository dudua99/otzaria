# Temporary (wincaret30, not for a PR): drives the real Otzaria exe with real keys and
# records the Win32 system caret after each step: GetGUIThreadInfo (owner, rect, visible
# flag), MSAA OBJID_CARET (location, state), EVENT_OBJECT_LOCATIONCHANGE(OBJID_CARET)
# count, and the MSAA focused node (to check the caret is inside the focused field).
$ErrorActionPreference = 'Continue'
$io = 'C:\c30'
New-Item -ItemType Directory -Force $io | Out-Null
Add-Type -ReferencedAssemblies Accessibility -TypeDefinition (Get-Content -Raw -Encoding UTF8 "$PSScriptRoot\caret30_msaa.cs")
Add-Type -ReferencedAssemblies Accessibility -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
using System.Threading;
using Accessibility;
public static class C {
  [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
  [DllImport("user32.dll")] public static extern void keybd_event(byte vk, byte sc, uint f, UIntPtr x);
  [DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr h, out uint pid);
  [DllImport("user32.dll")] public static extern bool ClientToScreen(IntPtr h, ref POINT p);
  [DllImport("user32.dll", CharSet = CharSet.Unicode)] public static extern IntPtr FindWindow(string cls, string name);
  [DllImport("user32.dll")] public static extern IntPtr GetWindow(IntPtr h, uint cmd);
  [DllImport("user32.dll", CharSet = CharSet.Unicode)] public static extern int GetClassName(IntPtr h, System.Text.StringBuilder sb, int n);
  [DllImport("oleacc.dll")] static extern int AccessibleObjectFromWindow(IntPtr hwnd, uint id, ref Guid iid, [MarshalAs(UnmanagedType.Interface)] out object o);
  [StructLayout(LayoutKind.Sequential)] public struct POINT { public int X, Y; }
  [StructLayout(LayoutKind.Sequential)] public struct RECT { public int L, T, R, B; }
  [StructLayout(LayoutKind.Sequential)] public struct GUITHREADINFO {
    public int cbSize; public int flags; public IntPtr hwndActive; public IntPtr hwndFocus;
    public IntPtr hwndCapture; public IntPtr hwndMenuOwner; public IntPtr hwndMoveSize;
    public IntPtr hwndCaret; public RECT rcCaret; }
  [DllImport("user32.dll")] public static extern bool GetGUIThreadInfo(uint tid, ref GUITHREADINFO g);
  [StructLayout(LayoutKind.Sequential)] public struct KEYBDINPUT { public ushort wVk; public ushort wScan; public uint dwFlags; public uint time; public IntPtr dwExtraInfo; }
  [StructLayout(LayoutKind.Explicit, Size = 40)] public struct INPUT { [FieldOffset(0)] public uint type; [FieldOffset(8)] public KEYBDINPUT ki; }
  [DllImport("user32.dll", SetLastError = true)] public static extern uint SendInput(uint n, INPUT[] inputs, int size);
  public static void Unicode(string s) {
    foreach (char c in s) {
      var a = new INPUT[2];
      a[0].type = 1; a[0].ki.wScan = c; a[0].ki.dwFlags = 4;
      a[1].type = 1; a[1].ki.wScan = c; a[1].ki.dwFlags = 4 | 2;
      SendInput(2, a, Marshal.SizeOf(typeof(INPUT)));
    }
  }
  public static void Key(byte vk) { keybd_event(vk, 0, 0, UIntPtr.Zero); keybd_event(vk, 0, 2, UIntPtr.Zero); }
  public static void Combo(byte[] mods, byte vk) {
    foreach (var m in mods) keybd_event(m, 0, 0, UIntPtr.Zero);
    keybd_event(vk, 0, 0, UIntPtr.Zero); keybd_event(vk, 0, 2, UIntPtr.Zero);
    for (int i = mods.Length - 1; i >= 0; i--) keybd_event(mods[i], 0, 2, UIntPtr.Zero);
  }
  static string Cls(IntPtr h) { var sb = new System.Text.StringBuilder(64); GetClassName(h, sb, 64); return sb.ToString(); }
  // owner class, client rect, screen top-left, visible flag
  public static string Caret(IntPtr hwnd) {
    uint pid; uint tid = GetWindowThreadProcessId(hwnd, out pid);
    var g = new GUITHREADINFO(); g.cbSize = Marshal.SizeOf(g);
    if (!GetGUIThreadInfo(tid, ref g)) return "gti-failed";
    var p = new POINT { X = g.rcCaret.L, Y = g.rcCaret.T };
    if (g.hwndCaret != IntPtr.Zero) ClientToScreen(g.hwndCaret, ref p);
    return "owner=" + (g.hwndCaret == IntPtr.Zero ? "none" : Cls(g.hwndCaret)) + "\tclient=" + g.rcCaret.L + "," + g.rcCaret.T + " " + (g.rcCaret.R - g.rcCaret.L) + "x" + (g.rcCaret.B - g.rcCaret.T) + "\tscreen=" + p.X + "," + p.Y + "\tblinking=" + ((g.flags & 1) != 0) + "\tfocus=" + (g.hwndFocus == IntPtr.Zero ? "none" : Cls(g.hwndFocus)) + "\t" + MsaaCaret(g.hwndFocus);
  }
  static string MsaaCaret(IntPtr focus) {
    if (focus == IntPtr.Zero) return "msaa-caret=n/a";
    try {
      Guid iid = new Guid("618736E0-3C3D-11CF-810C-00AA00389B71");
      object o; int hr = AccessibleObjectFromWindow(focus, 0xFFFFFFF8, ref iid, out o);
      var a = o as IAccessible; if (a == null) return "msaa-caret=hr" + hr;
      int l = 0, t = 0, w = 0, h = 0; string loc = "";
      try { a.accLocation(out l, out t, out w, out h, 0); loc = l + "," + t + " " + w + "x" + h; } catch (Exception e) { loc = "err:" + e.Message; }
      string st = ""; try { st = Convert.ToString(a.get_accState(0)); } catch { }
      return "msaa-caret=" + loc + " state=0x" + (st == "" ? "" : int.Parse(st).ToString("X"));
    } catch (Exception e) { return "msaa-caret-err " + e.Message; }
  }
  // EVENT_OBJECT_LOCATIONCHANGE for OBJID_CARET, out of context, on its own message loop.
  public delegate void WinEventProc(IntPtr hook, uint ev, IntPtr hwnd, int idObject, int idChild, uint thread, uint time);
  [DllImport("user32.dll")] static extern IntPtr SetWinEventHook(uint min, uint max, IntPtr mod, WinEventProc proc, uint pid, uint tid, uint flags);
  [StructLayout(LayoutKind.Sequential)] struct MSG { public IntPtr h; public uint m; public IntPtr w; public IntPtr l; public uint t; public POINT p; }
  [DllImport("user32.dll")] static extern int GetMessage(out MSG m, IntPtr h, uint a, uint b);
  [DllImport("user32.dll")] static extern bool TranslateMessage(ref MSG m);
  [DllImport("user32.dll")] static extern IntPtr DispatchMessage(ref MSG m);
  public static int CaretEvents = 0, CaretShow = 0;
  static WinEventProc keep;
  public static void Hook(uint pid) {
    var t = new Thread(() => {
      keep = (h, ev, w, id, ch, th, tm) => { if (id == -8) { if (ev == 0x800B) Interlocked.Increment(ref CaretEvents); else Interlocked.Increment(ref CaretShow); } };
      SetWinEventHook(0x8002, 0x800B, IntPtr.Zero, keep, pid, 0, 0);
      MSG m; while (GetMessage(out m, IntPtr.Zero, 0, 0) > 0) { TranslateMessage(ref m); DispatchMessage(ref m); }
    });
    t.IsBackground = true; t.Start();
  }
}
'@
$exe = $args[0]
"started $(Get-Date -Format o) exe=$exe" | Out-File "$io\driver.log" -Encoding utf8
$proc = Start-Process -FilePath $exe -PassThru
[C]::Hook([uint32]$proc.Id)
$hwnd = [IntPtr]::Zero
for ($i = 0; $i -lt 180 -and $hwnd -eq [IntPtr]::Zero; $i++) {
  Start-Sleep 1
  $proc.Refresh()
  if ($proc.MainWindowHandle -ne [IntPtr]::Zero) { $hwnd = $proc.MainWindowHandle }
}
"window after ${i}s hwnd=$hwnd" | Out-File -Append "$io\driver.log"
Start-Sleep 20
$global:log = New-Object System.Collections.Generic.List[string]
$global:log.Add("step`tlocchg+`tshow/hide+`towner`tclient`tscreen`tblinking`tfocus`tmsaa-caret`tmsaa-focused-node")
function Fg() { [void][C]::SetForegroundWindow($hwnd); Start-Sleep -Milliseconds 300 }
function Snap($name) {
  Start-Sleep -Milliseconds 700
  $e = [C]::CaretEvents; $s = [C]::CaretShow
  $f = ''; try { $f = [M]::Focus($hwnd) -replace "`t", ' | ' } catch { $f = "ERR $_" }
  $global:log.Add("$name`t$($e - $global:e0)`t$($s - $global:s0)`t$([C]::Caret($hwnd))`t$f")
  $global:e0 = $e; $global:s0 = $s
  [IO.File]::WriteAllLines("$io\caret.tsv", $global:log, [Text.Encoding]::UTF8)
}
$global:e0 = 0; $global:s0 = 0
$CTRL = [byte]0x11; $SHIFT = [byte]0x10
Fg; Snap 'start'
Fg; [C]::Combo(@($CTRL), 0x4F); Start-Sleep 2; Snap 'ctrl+o findref'
foreach ($ch in 'a','b','c') { Fg; [C]::Unicode($ch); Snap "type $ch" }
Fg; [C]::Unicode(' '); [C]::Unicode((-join [char[]](0x05D1,0x05E8,0x05D0,0x05E9,0x05D9,0x05EA))); Snap 'type hebrew'
Fg; [C]::Key(0x24); Snap 'home'
Fg; [C]::Key(0x23); Snap 'end'
Fg; [C]::Key(0x25); [C]::Key(0x25); Snap 'left x2'
Start-Sleep 3; Snap 'idle 3s'
$np = Start-Process notepad.exe -PassThru; Start-Sleep 3; Snap 'notepad in front'
Fg; Start-Sleep 1; Snap 'back to otzaria'
Stop-Process -Id $np.Id -Force -ErrorAction SilentlyContinue
Fg; [C]::Key(0x1B); Start-Sleep 1; Snap 'escape'
Start-Sleep 2; Snap 'idle after escape'
Fg; [C]::Combo(@($CTRL, $SHIFT), 0x46); Start-Sleep 3; Snap 'ctrl+shift+f search'
Fg; [C]::Unicode((-join [char[]](0x05D1,0x05D3,0x05D9,0x05E7,0x05D4))); Snap 'type search'
Fg; [C]::Key(0x1B); Start-Sleep 1; Snap 'escape 2'
Fg; [C]::Combo(@($CTRL), 0x4F); Start-Sleep 2; Snap 'ctrl+o again'
Fg; [C]::Unicode('xyz'); Snap 'type xyz'
Fg; [C]::Key(0x1B); Start-Sleep 1; Snap 'escape 3'
Stop-Process -Id $proc.Id -Force
"ended $(Get-Date -Format o)" | Out-File -Append "$io\driver.log"
