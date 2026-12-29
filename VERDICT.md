NOT READY
ALREADY FIXED (#8462): abb5a3b41 (9.12, app dev; pin -> Otzaria/flutter_inappwebview#82 fece9ff3e, commit b57058908 "קבלת פריימי ה-WebView מחוץ לחוט ה-UI", #6934). המדווח על 0.9.98.3 (463030539) = pin 4b3ed7333, לפני התיקון.

| issue | סיבה מוכחת | תוקן ב-dev? | תיקון | מה עוד פתוח |
|---|---|---|---|---|
| #8462 | ב-pin של 0.9.98.3 ה-frame pool נוצר ב-`Direct3D11CaptureFramePool::Create` (texture_bridge.cc:121), ולכן FrameArrived ו-CopyResource רצים על חוט ה-UI (תואם למחסנית: coremessaging→DispatchMessage→FirePresentEvent→CopyResource). כל המתנה של WARP נופלת על ה-UI | כן, abb5a3b41 (CreateFreeThreaded + handler agile) | אין צורך | אחרי התיקון חוט ה-UI יכול עדיין להמתין ל-mutex_ של הגשר או ל-gate (SetFpsLimit, ScheduleHiddenTrim, Shutdown בסגירת הלשונית) אם handler בחוט עבודה תקוע ב-D3D. לא שוחזר; לא תוקן (כלל 3). ב-dev דוח תקיעה כזה כבר יציג את שם ה-method (OtzariaInAppWebViewCurrentCall, f39cdf058) |
| #8340 | לא פוענח: דגימה אחת, 8.7 שניות, הפלאגין בלי סמלים (בנייה -dirty, אין PDB). הורדת ה-release חסומה מכאן (403) | לא ידוע | אין | ב-dev (f39cdf058, 17.12) דוח התקיעה כולל את קריאת ה-method שבביצוע ואת גרסת WebView2. דוח חדש מגרסה עדכנית יזהה את הקריאה. הזיכרון במחשב היה בעומס 89% |

מדידה אמיתית: windows-2025, מכשיר WARP, run 52561156114. 3 חזרות לכל מצב: frame pool מ-Create (0.9.98.3) מול CreateFreeThreaded (dev). חוט "raster" על מכשיר WARP שני פתח ושחרר את ה-shared handle בלולאה, כמו validateShareHandle של ANGLE (כ-10,500 פעולות):
- Create: 172–179 פריימים, כולם על חוט ה-UI. ה-handler המתין עד 23–32 ms, והפער הארוך בלולאת ה-UI היה 47–50 ms.
- CreateFreeThreaded: 176–180 פריימים, 0 על חוט ה-UI. ה-handler המתין 0–3 ms, והפער בלולאת ה-UI היה 25–28 ms (הבסיס הוא Sleep(10) + pump).
מקור המדידה והתוצאות: wip/fix-hang-webview (m/warpstall.cpp, m/RESULTS.txt). מקרה A (נעילת ID3D11Multithread בחוט אחר) לא חסם, כי WGC עצמו לא מייצר פריימים כשהנעילה מוחזקת. המדידה הזו לא משמשת כראיה.
את התקיעה של 831 שניות (חוט ה-raster תקוע בקרנל ב-DestroyAllocation2) אי אפשר לשחזר ב-CI. ב-dev חוט ה-UI כבר לא זה שממתין במסלול הזה.
ניקוי: לא ניתן למחוק מכאן את tmp/hang-webview-1798560618 (403). ה-workflow הוסר ממנו (ad2344de2), והמתאם מתבקש למחוק אותו.
לא נגעתי ב-crash8447. אין שינוי קוד, אין ענף תיקון ואין PR.
