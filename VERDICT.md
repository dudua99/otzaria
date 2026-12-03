NOT READY
NEEDS REPORT: בדוח 2a5116f5 (דיאגנוסטיקה/errors) לחפש את השורה "Plugin WebView HWND fallback" ("WebView composition hosting failed at <stage> (HRESULT ...); using HWND mode") — היא מאשרת שה-WebView של התוספים אצל המדווח רץ במצב HWND.
התיקון שייך לפורק Otzaria/flutter_inappwebview ולא לריפו האפליקציה.
ממצאים (נבדקו בקוד, לא ניחוש):
- ב-Windows ה-WebView רץ כמרקם (composition) — שם טולטיפ של Flutter מצויר מעליו ואינו יכול להיחתך. החיתוך בגבול מסך העיון אפשרי רק במצב הנסיגה HWND, שבו חלון native יושב מעל Flutter.
- במצב HWND הפורק מחשב מה מכסה את ה-WebView ב-_coveringRects (flutter_inappwebview_windows/lib/src/in_app_webview/custom_platform_view.dart, בפין d56dcc4 שורה ~1287): `if (object is RenderIgnorePointer && object.ignoring) return;` — כל תוכן עם IgnorePointer מדולג.
- הטולטיפ של Flutter עטוף ב-IgnorePointer (raw_tooltip.dart:887; ב-Tooltip רגיל ignorePointer = message != null; ב-TabThumbnailTooltip של dev ‏ignorePointer: true). לכן החלון אינו נחתך סביב הטולטיפ והטולטיפ "נבלע" בדיוק בקצה התוסף — רק בתוספים, כמו בדיווח.
- הדילוג הוכנס בקומיט הפורק 28e0b0f79 (21.10.2026, "Fix HWND detachment and small Flutter overlays") וקיים גם בפין של גרסת המדווח (4b3ed73, 0.9.98.3) וגם בפין הנוכחי של dev.
- "מסך לבן בזמן פופאפ" שהמדווח מזכיר תואם אותו מצב HWND (הסתרת החלון/תמונת כיסוי בזמן כיסוי).
מה צריך: אישור מהדוח שמדובר במצב HWND, ואז תיקון בפורק — לספור תוכן IgnorePointer שמצויר (טולטיפים) ככיסוי ב-_coveringRects בלי להסתיר את החלון בגלל שכבות שקופות גדולות; בדיקה דורשת Windows במצב HWND (יש test hook ‏forced). אין לי הרשאה לריפו הפורק מהסשן הזה.
לא נוצר ענף קוד; אין שינוי באפליקציה. ענף: fix/side-tab-tooltip-6613 לא נדחף.
