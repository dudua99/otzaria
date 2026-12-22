אין PR — NOT READY (WINDOWS-LOCAL-CHECK). חלק הלוח של #6938 תוקן ב-#6950; נשארה תמונת הגרירה שנתקעת מחוץ לחלון אחרי גרירה דרך שורת המשימות לחלון מבוסס Chromium.

## מה ידוע
- הבנייה של המדווח (0.9.98+99803, 8.12) קודמת ל-be50fbbb1 (#7771, 18.12), שהחליף את תמונת הגרירה: עד אז כרטיס 240x44 שצויר בלי devicePixelRatio; עכשיו טקסט הבחירה ב-DPR של המסך על רקע שקוף-למחצה. ההתנהגות של OLE (drag.rs) לא השתנתה מאז 28f97e07b/ac262fbae.
- התמונה נשארה גם אחרי שאוצריא נסגרה, ונעלמה בלחיצה. חלון שמחזיק מעמד אחרי סיום התהליך אינו של אוצריא — הוא נוצר בצד היעד (IDropTargetHelper של Explorer/שורת המשימות או של Chromium), כלומר היעד קיבל DragEnter ולא קיבל DragLeave/Drop עד הסוף.
- קוד חשוד אחד: `DataObject` מחזיר `GetAsyncMode = TRUE` תמיד (`packages/super_native_extensions/rust/src/win32/data_object.rs`, `IDataObjectAsyncCapability_Impl`). אובייקט נתונים של Chrome/Word מחזיר FALSE כברירת מחדל. זה הבדל ממשי בין גרירה מאוצריא לגרירה מדפדפן — אבל לא הוכח שזה הגורם.

## בדיקה מקומית ב-Windows (לפי הסדר; כל תוצאה מכריעה משהו)
א. בנייה מ-dev: לחזור על המסלול של המדווח (טקסט → שורת המשימות → כפתור Chrome/Edge → שחרור בתוך הדפדפן). לא משתחזר → נפתר ב-be50fbbb1 ואפשר לבקש מהמדווח לאשר בגרסה הבאה.
ב. כשהתמונה תקועה — להריץ ב-PowerShell את הסקריפט שלמטה. הבעלים `explorer`/`chrome`/`msedge` → צד היעד; `otzaria` → צד המקור (ואז הסגירה של אוצריא אמורה הייתה להעלים אותו — לבדוק שוב).
ג. אותו מסלול מ-Chrome ל-Chrome/Edge (ומ-Word ל-Chrome). נתקע גם שם → באג של Windows/Chromium; לסגור עם הסבר ועם העקיפה (לגרור ישירות בלי שורת המשימות).
ד. רק אם רק אוצריא נתקעת: בנייה זמנית עם `GetAsyncMode` שמחזיר `false` (שורה אחת ב-data_object.rs) — ייעלם → זה הגורם, ותיקון של שורה אחת עם בדיקה ידנית; לא ייעלם → לא זה.
ה. בנייה זמנית בלי `InitializeFromBitmap` (drag.rs) — אין חלון תקוע → התקלה היא במחזור תמונת ה-DragDropHelper בלבד.

```powershell
Add-Type @"
using System; using System.Text; using System.Runtime.InteropServices;
public class W { public delegate bool P(IntPtr h, IntPtr l);
 [DllImport("user32")] public static extern bool EnumWindows(P p, IntPtr l);
 [DllImport("user32")] public static extern int GetClassName(IntPtr h, StringBuilder s, int n);
 [DllImport("user32")] public static extern bool IsWindowVisible(IntPtr h);
 [DllImport("user32")] public static extern uint GetWindowThreadProcessId(IntPtr h, out uint pid); }
"@
[W]::EnumWindows({ param($h,$l) $s=New-Object Text.StringBuilder 256; [void][W]::GetClassName($h,$s,256)
 if ($s.ToString() -match 'Drag' -and [W]::IsWindowVisible($h)) { $p=0; [void][W]::GetWindowThreadProcessId($h,[ref]$p)
  "{0} {1} pid={2} {3}" -f $h,$s,$p,(Get-Process -Id $p).ProcessName }; $true }, [IntPtr]::Zero) | Out-Null
```

## עוד בדיווח
- הדבקת תמונה מהיסטוריית הלוח — תוקן ב-#6950 (06cedaefa).
- גרירה בין שני חלונות אוצריא כשבאחד פתוח תוסף: התוסף נתקע ונטען מחדש — צריך את יומן התוסף/WebView2 מהדוח המלא כדי לדעת מה קרס.
