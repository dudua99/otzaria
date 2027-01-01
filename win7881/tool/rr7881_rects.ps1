# Temporary (rerepro0101 / #7881, not for a PR): window + child rects of a process, and a screenshot.
param([int]$procId, [string]$shot)
Add-Type -AssemblyName System.Drawing
Add-Type @"
using System; using System.Text; using System.Runtime.InteropServices;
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
  [DllImport("user32.dll")] public static extern bool IsZoomed(IntPtr h);
  [DllImport("user32.dll")] public static extern int GetWindowLong(IntPtr h, int i);
  [DllImport("user32.dll")] public static extern uint GetDpiForWindow(IntPtr h);
  [DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
}
"@
[W]::SetProcessDPIAware() | Out-Null
$script:main = [IntPtr]::Zero
$script:out = New-Object System.Collections.Generic.List[string]
function Describe($h, $indent) {
  $sb = New-Object Text.StringBuilder 256; [W]::GetClassName($h, $sb, 256) | Out-Null
  $wr = New-Object W+RECT; [W]::GetWindowRect($h, [ref]$wr) | Out-Null
  $cr = New-Object W+RECT; [W]::GetClientRect($h, [ref]$cr) | Out-Null
  $pt = New-Object W+POINT; [W]::ClientToScreen($h, [ref]$pt) | Out-Null
  "{0}{1} visible={2} zoomed={3} style=0x{4:X8} exstyle=0x{5:X8} dpi={6} window=({7},{8})-({9},{10}) client@screen=({11},{12}) size {13}x{14}" -f `
    $indent, $sb, [W]::IsWindowVisible($h), [W]::IsZoomed($h), [W]::GetWindowLong($h, -16), [W]::GetWindowLong($h, -20), [W]::GetDpiForWindow($h), `
    $wr.L, $wr.T, $wr.R, $wr.B, $pt.X, $pt.Y, ($cr.R - $cr.L), ($cr.B - $cr.T)
}
[W]::EnumWindows({ param($h, $p)
  $wpid = 0; [W]::GetWindowThreadProcessId($h, [ref]$wpid) | Out-Null
  if ($wpid -eq $procId -and [W]::IsWindowVisible($h)) {
    if ($script:main -eq [IntPtr]::Zero) { $script:main = $h }
    $script:out.Add((Describe $h ""))
    [W]::EnumChildWindows($h, { param($c, $q) $script:out.Add((Describe $c "    ")); $true }, [IntPtr]::Zero) | Out-Null
  }
  $true }, [IntPtr]::Zero) | Out-Null
$script:out

try {
  $b = [System.Drawing.Rectangle]::FromLTRB(0, 0, 1, 1)
  Add-Type -AssemblyName System.Windows.Forms
  $b = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
  "screen $($b.Width)x$($b.Height)"
  $bmp = New-Object System.Drawing.Bitmap $b.Width, $b.Height
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.CopyFromScreen($b.Location, [System.Drawing.Point]::Empty, $b.Size)
  $bmp.Save($shot, [System.Drawing.Imaging.ImageFormat]::Png)
  # where the red (top-left) and green (bottom-right) markers are really painted
  $red = $null; $green = $null
  for ($y = 0; $y -lt $b.Height; $y += 4) { for ($x = 0; $x -lt $b.Width; $x += 4) {
    $c = $bmp.GetPixel($x, $y)
    if ($c.R -gt 240 -and $c.G -lt 20 -and $c.B -lt 20) { if ($red -eq $null) { $red = "$x,$y" } }
    if ($c.G -gt 240 -and $c.R -lt 20 -and $c.B -lt 20) { $green = "$x,$y" }
  } }
  "painted red(top-left marker) first=$red green(bottom-right marker) last=$green"
  $g.Dispose(); $bmp.Dispose()
} catch { "shot failed: $_" }
