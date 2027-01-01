# זמני (winpdfrx0101, לא ל-PR): חלון ההדפסה של Windows: מצלם, רושם את שם
# המדפסת הנבחרת, ויוצא ב-Esc. לא מדפיס.
param([string]$out, [string]$side)
Add-Type -AssemblyName UIAutomationClient, UIAutomationTypes, System.Windows.Forms
$shot = Join-Path $PSScriptRoot 'shot.ps1'
$log = Join-Path $out 'dialog.txt'
$pid0 = (Get-Process otzaria | Select-Object -First 1).Id
$root = [System.Windows.Automation.AutomationElement]::RootElement
$found = $null
for ($i = 0; $i -lt 40 -and -not $found; $i++) {
  Start-Sleep -Milliseconds 500
  $cond = New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::ProcessIdProperty, $pid0)
  $wins = $root.FindAll([System.Windows.Automation.TreeScope]::Children, $cond)
  foreach ($w in $wins) {
    if ($w.Current.ClassName -ne 'FLUTTER_RUNNER_WIN32_WINDOW') { $found = $w }
  }
  if (-not $found) {
    foreach ($w in $wins) {
      $kids = $w.FindAll([System.Windows.Automation.TreeScope]::Children, [System.Windows.Automation.Condition]::TrueCondition)
      foreach ($k in $kids) { if ($k.Current.ControlType.ProgrammaticName -eq 'ControlType.Window') { $found = $k } }
    }
  }
}
if (-not $found) { "no dialog after 20 s" | Out-File $log -Encoding utf8; exit }
"dialog: name='$($found.Current.Name)' class='$($found.Current.ClassName)'" | Out-File $log -Encoding utf8
Start-Sleep 2
& $shot (Join-Path $out "${side}_B4_native_dialog.png") | Out-Null
$all = $found.FindAll([System.Windows.Automation.TreeScope]::Descendants, [System.Windows.Automation.Condition]::TrueCondition)
$names = @()
foreach ($e in $all) { if ($e.Current.Name) { $names += "$($e.Current.ControlType.ProgrammaticName -replace 'ControlType.',''):$($e.Current.Name)" } }
($names | Select-Object -First 80) -join ' | ' | Out-File $log -Append -Encoding utf8
$pdf = $all | Where-Object { $_.Current.Name -eq 'Microsoft Print to PDF' } | Select-Object -First 1
if ($pdf) {
  try { $pdf.GetCurrentPattern([System.Windows.Automation.SelectionItemPattern]::Pattern).Select(); "selected Microsoft Print to PDF" | Out-File $log -Append -Encoding utf8 } catch { "select failed: $_" | Out-File $log -Append -Encoding utf8 }
  Start-Sleep 1
  & $shot (Join-Path $out "${side}_B4_native_dialog_pdf.png") | Out-Null
} else { "Microsoft Print to PDF not in the dialog" | Out-File $log -Append -Encoding utf8 }
$h = [IntPtr]$found.Current.NativeWindowHandle
Add-Type 'using System; using System.Runtime.InteropServices; public static class W { [DllImport("user32.dll")] public static extern bool PostMessage(IntPtr h, uint m, IntPtr w, IntPtr l); [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h); }'
[W]::SetForegroundWindow($h) | Out-Null
Start-Sleep -Milliseconds 300
[System.Windows.Forms.SendKeys]::SendWait('{ESC}')
Start-Sleep 2
$still = $root.FindAll([System.Windows.Automation.TreeScope]::Children, (New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::ProcessIdProperty, $pid0))) | Where-Object { $_.Current.NativeWindowHandle -eq $found.Current.NativeWindowHandle }
if ($still) { [W]::PostMessage($h, 0x0010, [IntPtr]::Zero, [IntPtr]::Zero) | Out-Null; "ESC did not close it, WM_CLOSE sent" | Out-File $log -Append -Encoding utf8 } else { "closed with ESC" | Out-File $log -Append -Encoding utf8 }
