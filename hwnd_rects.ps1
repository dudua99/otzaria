# #7881: dump the Otzaria main window and its child windows (class, window rect, client rect).
# Run in PowerShell while the screen is distorted:  powershell -ExecutionPolicy Bypass -File hwnd_rects.ps1
Add-Type @"
using System; using System.Text; using System.Runtime.InteropServices;
public static class W {
  public delegate bool EnumProc(IntPtr h, IntPtr p);
  [StructLayout(LayoutKind.Sequential)] public struct RECT { public int L, T, R, B; }
  [DllImport("user32.dll")] public static extern bool EnumWindows(EnumProc cb, IntPtr p);
  [DllImport("user32.dll")] public static extern bool EnumChildWindows(IntPtr h, EnumProc cb, IntPtr p);
  [DllImport("user32.dll")] public static extern int GetWindowThreadProcessId(IntPtr h, out int pid);
  [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern int GetClassName(IntPtr h, StringBuilder s, int n);
  [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
  [DllImport("user32.dll")] public static extern bool GetClientRect(IntPtr h, out RECT r);
  [DllImport("user32.dll")] public static extern bool ClientToScreen(IntPtr h, ref POINT p);
  [StructLayout(LayoutKind.Sequential)] public struct POINT { public int X, Y; }
  [DllImport("user32.dll")] public static extern bool IsWindowVisible(IntPtr h);
  [DllImport("user32.dll")] public static extern bool IsZoomed(IntPtr h);
  [DllImport("user32.dll")] public static extern int GetWindowLong(IntPtr h, int i);
  [DllImport("user32.dll")] public static extern uint GetDpiForWindow(IntPtr h);
}
"@
$procIds = (Get-Process otzaria -ErrorAction SilentlyContinue).Id
function Describe($h, $indent) {
  $sb = New-Object Text.StringBuilder 256; [W]::GetClassName($h, $sb, 256) | Out-Null
  $wr = New-Object W+RECT; [W]::GetWindowRect($h, [ref]$wr) | Out-Null
  $cr = New-Object W+RECT; [W]::GetClientRect($h, [ref]$cr) | Out-Null
  $pt = New-Object W+POINT; [W]::ClientToScreen($h, [ref]$pt) | Out-Null
  "{0}{1} hwnd=0x{2:X} visible={3} zoomed={4} style=0x{5:X8} dpi={6} window=({7},{8})-({9},{10}) client@screen=({11},{12}) size {13}x{14}" -f `
    $indent, $sb, [int64]$h, [W]::IsWindowVisible($h), [W]::IsZoomed($h), [W]::GetWindowLong($h, -16), [W]::GetDpiForWindow($h), `
    $wr.L, $wr.T, $wr.R, $wr.B, $pt.X, $pt.Y, ($cr.R - $cr.L), ($cr.B - $cr.T)
}
[W]::EnumWindows({ param($h, $p)
  $wpid = 0; [W]::GetWindowThreadProcessId($h, [ref]$wpid) | Out-Null
  if ($procIds -contains $wpid -and [W]::IsWindowVisible($h)) {
    Describe $h ""
    [W]::EnumChildWindows($h, { param($c, $q) Describe $c "    "; $true }, [IntPtr]::Zero) | Out-Null
  }
  $true }, [IntPtr]::Zero) | Out-Null
