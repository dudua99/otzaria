# Temporary probe for #7881: rects of the window and its children, a screenshot,
# and where the red/green markers and the black area are inside FLUTTERVIEW.
param([int]$procId, [string]$shot)
Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing @"
using System; using System.Text; using System.Drawing; using System.Drawing.Imaging;
using System.Runtime.InteropServices; using System.Collections.Generic;
public static class W {
  public delegate bool EnumProc(IntPtr h, IntPtr p);
  [StructLayout(LayoutKind.Sequential)] public struct RECT { public int L, T, R, B; }
  [StructLayout(LayoutKind.Sequential)] public struct POINT { public int X, Y; }
  [DllImport("user32.dll")] public static extern bool EnumWindows(EnumProc cb, IntPtr p);
  [DllImport("user32.dll")] public static extern bool EnumChildWindows(IntPtr h, EnumProc cb, IntPtr p);
  [DllImport("user32.dll")] public static extern int GetWindowThreadProcessId(IntPtr h, out int pid);
  [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern int GetClassName(IntPtr h, StringBuilder s, int n);
  [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
  [DllImport("user32.dll")] public static extern bool GetClientRect(IntPtr h, out RECT r);
  [DllImport("user32.dll")] public static extern bool ClientToScreen(IntPtr h, ref POINT p);
  [DllImport("user32.dll")] public static extern bool IsWindowVisible(IntPtr h);
  [DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
  public static List<string> Lines = new List<string>();
  public static int ViewX, ViewY, ViewW, ViewH;
  static string Cls(IntPtr h) { var sb = new StringBuilder(256); GetClassName(h, sb, 256); return sb.ToString(); }
  static string Desc(IntPtr h, string ind) {
    RECT wr; GetWindowRect(h, out wr); RECT cr; GetClientRect(h, out cr); POINT p = new POINT(); ClientToScreen(h, ref p);
    return string.Format("{0}{1} window=({2},{3})-({4},{5}) client@({6},{7}) {8}x{9}", ind, Cls(h), wr.L, wr.T, wr.R, wr.B, p.X, p.Y, cr.R - cr.L, cr.B - cr.T);
  }
  public static void Scan(int pid) {
    EnumWindows((h, x) => {
      int wp; GetWindowThreadProcessId(h, out wp);
      if (wp == pid && IsWindowVisible(h)) {
        Lines.Add(Desc(h, ""));
        EnumChildWindows(h, (c, y) => {
          Lines.Add(Desc(c, "    "));
          if (Cls(c) == "FLUTTERVIEW") { RECT cr; GetClientRect(c, out cr); POINT p = new POINT(); ClientToScreen(c, ref p); ViewX = p.X; ViewY = p.Y; ViewW = cr.R - cr.L; ViewH = cr.B - cr.T; }
          return true; }, IntPtr.Zero);
      }
      return true; }, IntPtr.Zero);
  }
  public static string Measure(Bitmap bmp) {
    int x0 = Math.Max(0, ViewX), y0 = Math.Max(0, ViewY);
    int x1 = Math.Min(bmp.Width, ViewX + ViewW), y1 = Math.Min(bmp.Height, ViewY + ViewH);
    var d = bmp.LockBits(new Rectangle(0, 0, bmp.Width, bmp.Height), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb);
    var buf = new byte[d.Stride * bmp.Height]; Marshal.Copy(d.Scan0, buf, 0, buf.Length); bmp.UnlockBits(d);
    int rl = int.MaxValue, rt = int.MaxValue, rr = -1, rb = -1, gl = int.MaxValue, gt = int.MaxValue, gr = -1, gb = -1;
    long black = 0, blue = 0, other = 0; int blackRight = 0, blackBottom = 0;
    for (int y = y0; y < y1; y++) for (int x = x0; x < x1; x++) {
      int i = y * d.Stride + x * 4; int B = buf[i], G = buf[i + 1], R = buf[i + 2];
      if (R > 200 && G < 60 && B < 60) { rl = Math.Min(rl, x); rt = Math.Min(rt, y); rr = Math.Max(rr, x); rb = Math.Max(rb, y); }
      else if (G > 200 && R < 60 && B < 60) { gl = Math.Min(gl, x); gt = Math.Min(gt, y); gr = Math.Max(gr, x); gb = Math.Max(gb, y); }
      else if (R < 20 && G < 20 && B < 20) black++;
      else if (B > 150 && R < 90 && G > 70 && G < 140) blue++;
      else other++;
    }
    for (int x = x1 - 1; x >= x0; x--) { int i = ((y0 + y1) / 2) * d.Stride + x * 4; if (buf[i] < 20 && buf[i + 1] < 20 && buf[i + 2] < 20) blackRight++; else break; }
    for (int y = y1 - 1; y >= y0; y--) { int i = y * d.Stride + ((x0 + x1) / 2) * 4; if (buf[i] < 20 && buf[i + 1] < 20 && buf[i + 2] < 20) blackBottom++; else break; }
    return string.Format("view@({0},{1}) {2}x{3} | red=({4},{5})-({6},{7}) green=({8},{9})-({10},{11}) | black={12} blue={13} other={14} | blackRight={15} blackBottom={16} | contentW={17} contentH={18}",
      ViewX, ViewY, ViewW, ViewH, rl, rt, rr, rb, gl, gt, gr, gb, black, blue, other, blackRight, blackBottom, gr - rl + 1, gb - rt + 1);
  }
}
"@
[W]::SetProcessDPIAware() | Out-Null
[W]::Scan($procId)
[W]::Lines
Add-Type -AssemblyName System.Windows.Forms
$b = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
"screen $($b.Width)x$($b.Height)"
$bmp = New-Object System.Drawing.Bitmap $b.Width, $b.Height
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.CopyFromScreen($b.Location, [System.Drawing.Point]::Empty, $b.Size)
$bmp.Save($shot, [System.Drawing.Imaging.ImageFormat]::Png)
[W]::Measure($bmp)
$g.Dispose(); $bmp.Dispose()

try { "modules: " + ((Get-Process -Id $procId).Modules | Where-Object { $_.ModuleName -match "egl|gles|d3d|warp|dxgi|vulkan|opengl" } | ForEach-Object { $_.ModuleName }) -join "," } catch { "modules: $_" }
