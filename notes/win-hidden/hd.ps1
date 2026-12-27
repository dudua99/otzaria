# Start a test copy on a hidden desktop: no window on the user's screen, no focus change. Prints the pid.
param([string]$Label, [string]$AppArgs = '', [string]$Out)
Add-Type -TypeDefinition @'
using System; using System.Runtime.InteropServices; using System.Text;
public static class HD {
  [StructLayout(LayoutKind.Sequential, CharSet=CharSet.Unicode)] public struct SI { public int cb; public string r, desktop, title; public int x,y,xs,ys,xc,yc,fill,flags; public short show, r2; public IntPtr r3, i, o, e; }
  [StructLayout(LayoutKind.Sequential)] public struct PI { public IntPtr p, t; public int pid, tid; }
  [StructLayout(LayoutKind.Sequential)] public struct SA { public int n; public IntPtr d; public bool inherit; }
  [DllImport("user32.dll", CharSet=CharSet.Unicode, SetLastError=true)] public static extern IntPtr CreateDesktopW(string n, IntPtr a, IntPtr b, int f, uint acc, IntPtr sa);
  [DllImport("kernel32.dll", CharSet=CharSet.Unicode, SetLastError=true)] static extern bool CreateProcessW(string a, StringBuilder c, IntPtr pa, IntPtr ta, bool inh, uint fl, IntPtr env, string dir, ref SI si, out PI pi);
  [DllImport("kernel32.dll", CharSet=CharSet.Unicode, SetLastError=true)] static extern IntPtr CreateFileW(string n, uint a, uint s, ref SA sa, uint d, uint f, IntPtr t);
  public static int Run(string exe, string args, string dir, string file) {
    IntPtr d = CreateDesktopW("otztest", IntPtr.Zero, IntPtr.Zero, 0, 0x10000000, IntPtr.Zero); if (d == IntPtr.Zero) return -Marshal.GetLastWin32Error();
    var sa = new SA(); sa.n = Marshal.SizeOf(typeof(SA)); sa.inherit = true; IntPtr h = CreateFileW(file, 0x40000000, 3, ref sa, 2, 0x80, IntPtr.Zero);
    var si = new SI(); si.cb = Marshal.SizeOf(typeof(SI)); si.desktop = "winsta0\\otztest"; si.flags = 0x100; si.o = h; si.e = h; PI pi;
    if (!CreateProcessW(exe, new StringBuilder("\"" + exe + "\" " + args), IntPtr.Zero, IntPtr.Zero, true, 0, IntPtr.Zero, dir, ref si, out pi)) return -Marshal.GetLastWin32Error();
    return pi.pid; } }
'@
$dir = Join-Path $env:USERPROFILE "Desktop\תכנות\otzaria-win1812-run\$Label"
[HD]::Run((Join-Path $dir 'otzaria.exe'), $AppArgs, $dir, $Out)
