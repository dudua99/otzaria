# זמני (wincheck0101): תרחישים אמיתיים על NTFS עבור probe8485.exe.
param([string]$probe, [string]$out, [string]$tag = '')
$ErrorActionPreference = 'Continue'
New-Item -ItemType Directory -Force $out | Out-Null
$report = Join-Path $out 'p8485.txt'
function W($s) { $s | Tee-Object -FilePath $report -Append }
function Mk($path, $text) { New-Item -ItemType Directory -Force (Split-Path $path) | Out-Null; Set-Content -LiteralPath $path -Value $text -Encoding UTF8 }
function OldLib($root) {
  Mk "$root\books\seforim.db" 'OLD-DB'
  Mk "$root\books\version.txt" 'old'
  Mk "$root\books\files_manifest.json" '{}'
  Mk "$root\books\seforim.db-wal" 'wal'
  Mk "$root\books\תלמוד בבלי\ברכות.pdf" 'bavli-user-pdf'
  Mk "$root\books\meivin-qa491-onnx\model.onnx" 'model'
  Mk "$root\books\הספרים שלי\ספר א.txt" 'user book'
  Mk "$root\books\הספרים שלי\תת\עמוד.txt" 'nested'
  Mk "$root\books\notes.pdf" 'root user pdf'
  Mk "$root\books\readonly.txt" 'ro'
  Set-ItemProperty -LiteralPath "$root\books\readonly.txt" -Name IsReadOnly -Value $true
  Mk "$root\books\hidden.txt" 'hid'
  (Get-Item -LiteralPath "$root\books\hidden.txt").Attributes = 'Hidden'
}
function NewLib($root) {
  Mk "$root\staging\books\seforim.db" 'NEW-DB'
  Mk "$root\staging\books\version.txt" 'new'
  Mk "$root\staging\books\files_manifest.json" '{"new":1}'
  Mk "$root\staging\books\תלמוד בבלי\שבת.txt" 'new bavli'
}
function Tree($root) { Get-ChildItem -LiteralPath $root -Recurse -Force -ErrorAction SilentlyContinue | ForEach-Object { '  ' + $_.FullName.Substring($root.Length) + $(if ($_.PSIsContainer) { '\' } else { " = " + (Get-Content -LiteralPath $_.FullName -Raw -ErrorAction SilentlyContinue).Trim() }) } }
function Run($name, $root) {
  $log = Join-Path $out "$name$tag.inno.log"
  $p = Start-Process $probe -ArgumentList "/VERYSILENT","/SUPPRESSMSGBOXES","/ROOT=`"$root`"","/LOG=`"$log`"" -Wait -PassThru
  W "== $name$tag exit=$($p.ExitCode) outcome: $(Get-Content -LiteralPath "$root\outcome.txt" -Raw -ErrorAction SilentlyContinue)"
  Select-String -LiteralPath $log -Pattern 'P85|keeping|Could not|User files' | ForEach-Object { W "  log: $($_.Line)" }
  W (Tree $root | Out-String)
}
# S1: רגיל
$r = "C:\p85$tag\s1 עברית"; OldLib $r; NewLib $r; Run 's1-normal' $r
# S2: קובץ משתמש נעול ע"י תהליך אחר
$r = "C:\p85$tag\s2"; OldLib $r; NewLib $r
$lock = Start-Process powershell -ArgumentList '-NoProfile','-Command',"`$f=[IO.File]::Open('$r\books\הספרים שלי\ספר א.txt','Open','Read','None'); Start-Sleep 40; `$f.Close()" -PassThru
Start-Sleep 3
Run 's2-locked-dir-child' $r
$lock | Stop-Process -ErrorAction SilentlyContinue
# S3: קובץ משתמש נעול בשורש
$r = "C:\p85$tag\s3"; OldLib $r; NewLib $r
$lock = Start-Process powershell -ArgumentList '-NoProfile','-Command',"`$f=[IO.File]::Open('$r\books\readonly.txt','Open','Read','None'); Start-Sleep 40; `$f.Close()" -PassThru
Start-Sleep 3
Run 's3-locked-root-file' $r
$lock | Stop-Process -ErrorAction SilentlyContinue
# S4: PDF בשורש שקיים גם בחבילה החדשה
$r = "C:\p85$tag\s4"; OldLib $r; NewLib $r; Mk "$r\staging\books\notes.pdf" 'package pdf'; Run 's4-pdf-collision' $r
# S5: תיקיית משתמש בשם שקיים גם בחבילה החדשה
$r = "C:\p85$tag\s5"; OldLib $r; NewLib $r; Mk "$r\staging\books\הספרים שלי\חדש.txt" 'package'; Run 's5-dir-collision' $r
# S6: books הוא junction לתיקייה אחרת
$r = "C:\p85$tag\s6"; $real = "C:\p85$tag\s6-real"; OldLib $real; Move-Item "$real\books" "$real\data"; New-Item -ItemType Directory -Force $r | Out-Null
cmd /c mklink /J "$r\books" "$real\data" | Out-Null; NewLib $r; Run 's6-junction' $r
W "== s6 real target after:"; W (Tree $real | Out-String)
# S7: גיבוי קודם באותו שם כבר קיים
$r = "C:\p85$tag\s7"; OldLib $r; NewLib $r; Mk "$r\.otzaria-books-backup\old.txt" 'previous backup'; Run 's7-existing-backup' $r

# אבחון: אילו פריטים נחשבים "של התוכנה"
$diag = Join-Path (Split-Path $probe) 'diag8485.exe'
$r = "C:\p85$tag\d1"; OldLib $r
$log = Join-Path $out "diag$tag.inno.log"
Start-Process $diag -ArgumentList "/VERYSILENT","/SUPPRESSMSGBOXES","/ROOT=`"$r\books`"","/LOG=`"$log`"" -Wait | Out-Null
Select-String -LiteralPath $log -Pattern 'D85' | ForEach-Object { W "  diag: $($_.Line)" }
