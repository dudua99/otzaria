## סיכום (hang-webview: #8462, #8340)

אין PR. לא נמצא באג פתוח ב-dev שאפשר להוכיח.

### #8462: חוט ה-UI ממתין ב-CopyResource של לכידת ה-WebView (WARP)

הגרסה של המדווח היא 0.9.98+99803, בנייה `463030539460` (תג 0.9.98.3). היא מצמידה את Otzaria/flutter_inappwebview ל-`4b3ed7333`. בגרסה הזו `TextureBridge` יוצר את ה-frame pool ב-`Direct3D11CaptureFramePool::Create`. pool כזה קשור ל-DispatcherQueue של החוט שיצר אותו, כלומר לחוט ה-UI. לכן ה-handler של FrameArrived וה-`CopyResource` שבתוכו רצים על חוט ה-UI. כך בדיוק נראית המחסנית בדוח: `DispatchMessageWorker → coremessaging → Direct3D11CaptureFramePool::FirePresentEvent → plugin → CopyResource → RtlEnterCriticalSection`. כשחוט ה-raster מחזיק את המנעול של WARP (בדוח הוא תקוע ב-`NtGdiDdDDIDestroyAllocation2` בתוך `validateShareHandle` של ANGLE), חוט ה-UI נתקע יחד איתו.

תוקן ב-dev ב-abb5a3b41 (9.12, "עדכון WebView לתיקון תקיעות לכידה ב־Windows (#6934)"), שמצמיד את הפורק ל-fece9ff3e (Otzaria/flutter_inappwebview#82, הקומיט b57058908). ה-pool נוצר עכשיו ב-`CreateFreeThreaded` עם handler מסוג agile, ולכן הפריימים מתקבלים בחוט עבודה. בפורק יש בדיקה `CaptureBridge.DeliversChangedAndResizedPixelsOffTheOwnerThread/Warp`, שבודקת שאף פריים לא מגיע לחוט הבעלים.

**מדידה** (windows-2025, WARP, 3 חזרות לכל מצב). חוט "raster" על מכשיר WARP שני פותח את ה-shared texture, מעתיק ממנו ומשחרר אותו בלולאה, כמו ANGLE:

| frame pool | פריימים | על חוט ה-UI | המתנה מרבית ב-handler | פער מרבי בלולאת ה-UI |
|---|---|---|---|---|
| `Create` (0.9.98.3) | 172–179 | כולם | 23–32 ms | 47–50 ms |
| `CreateFreeThreaded` (dev) | 176–180 | 0 | 0–3 ms | 25–28 ms (הבסיס) |

את התקיעה הארוכה (831 שניות, חוט ה-raster תקוע בקרנל) אי אפשר לשחזר ב-CI. המדידה מראה שבגרסת המדווח כל המתנה כזו נופלת על חוט ה-UI, וב-dev היא לא נופלת עליו.

**נשאר פתוח (לא שוחזר, לא תוקן):** ב-dev ה-handler בחוט העבודה מחזיק את `mutex_` של הגשר ואת `device_context_mutex` בזמן העתקת ה-D3D. אם ההעתקה תיתקע לזמן ארוך, קריאות מחוט ה-UI שלוקחות את `mutex_` או מחכות ל-gate עלולות להמתין. אלה `SetFpsLimit`, `ScheduleHiddenTrim` ו-`Shutdown` בסגירת הלשונית. אם זה יקרה, דוח התקיעה מ-dev יראה את שם ה-method שבביצוע (`OtzariaInAppWebViewCurrentCall`, f39cdf058).

### #8340: תקיעה של 8.7 שניות בטיפול בהודעת platform channel בפלאגין

זו דגימה אחת. הפריימים של `flutter_inappwebview_windows_plugin.dll` לא מפוענחים: הבנייה היא `-dirty` ואין לה PDB, והורדת קובצי ה-release חסומה בסביבה הזו. הזיכרון במחשב היה בעומס 89%. ב-dev (f39cdf058, 17.12) דוח התקיעה כבר כולל את קריאת ה-method מ-Dart שבביצוע ואת גרסת WebView2. דוח חדש מגרסה עדכנית יזהה את הקריאה בלי צורך בסמלים. אין תיקון בלי שחזור.

Refs #8462, #8340
