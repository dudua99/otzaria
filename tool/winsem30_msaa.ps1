# Temporary (winsem30, not for a PR): answers req-N.json from the integration
# test with an MSAA (IAccessible) walk of the app window, then writes ack-N.txt.
$ErrorActionPreference = 'Continue'
$io = 'C:\ws30'
New-Item -ItemType Directory -Force $io | Out-Null
try {
  Add-Type -ReferencedAssemblies Accessibility -TypeDefinition (Get-Content -Raw -Encoding UTF8 "$PSScriptRoot\winsem30_msaa.cs")
  "msaa loaded" | Out-File "$io\dumper.log"
} catch { "msaa load failed: $_" | Out-File "$io\dumper.log" }
Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
using System.Text;
public static class WF {
  delegate bool EnumProc(IntPtr h, IntPtr l);
  [DllImport("user32.dll")] static extern bool EnumWindows(EnumProc f, IntPtr l);
  [DllImport("user32.dll")] static extern uint GetWindowThreadProcessId(IntPtr h, out uint pid);
  [DllImport("user32.dll", CharSet = CharSet.Unicode)] static extern int GetClassName(IntPtr h, StringBuilder sb, int n);
  [DllImport("user32.dll")] static extern bool IsWindowVisible(IntPtr h);
  public static IntPtr Find(uint want) {
    IntPtr found = IntPtr.Zero;
    EnumWindows((h, l) => {
      uint pid; GetWindowThreadProcessId(h, out pid);
      if (pid != want || !IsWindowVisible(h)) return true;
      var sb = new StringBuilder(256); GetClassName(h, sb, 256);
      if (sb.ToString() == "FLUTTER_RUNNER_WIN32_WINDOW") { found = h; return false; }
      return true;
    }, IntPtr.Zero);
    return found;
  }
}
'@
$seen = @{}
$deadline = (Get-Date).AddMinutes(40)
while ((Get-Date) -lt $deadline) {
  if (Test-Path "$io\req-done.json") { break }
  foreach ($rf in (Get-ChildItem "$io\req-*.json" -ErrorAction SilentlyContinue)) {
    if ($seen.ContainsKey($rf.Name)) { continue }
    $seen[$rf.Name] = 1
    try {
      $req = Get-Content $rf.FullName -Raw -Encoding UTF8 | ConvertFrom-Json
      $hwnd = [WF]::Find([uint32]$req.pid)
      "req $($req.seq) $($req.stage) pid=$($req.pid) hwnd=$hwnd" | Out-File -Append "$io\dumper.log"
      $out = "# no window"
      if ($hwnd -ne [IntPtr]::Zero) {
        for ($try = 1; $try -le 6; $try++) {
          $out = [M]::Walk($hwnd, 20000)
          $n = [int](($out -split "# nodes=")[-1].Trim())
          "  try $try nodes=$n" | Out-File -Append "$io\dumper.log"
          if ($n -gt 40) { break }
          Start-Sleep -Milliseconds 2500
        }
      }
      [IO.File]::WriteAllText("$io\msaa-$($req.seq)-$($req.stage).tsv", $out, [Text.Encoding]::UTF8)
    } catch { "ERR $_" | Out-File -Append "$io\dumper.log" }
    New-Item "$io\ack-$($req.seq).txt" -ItemType File -Force | Out-Null
  }
  Start-Sleep -Milliseconds 300
}
"ended" | Out-File -Append "$io\dumper.log"
