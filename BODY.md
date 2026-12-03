## מה היה שבור
כשה-WebView ב-Windows רץ במצב הנסיגה HWND (אחרי כשל ב-composition hosting), טולטיפ של Flutter שנפתח מעל ה-WebView נבלע מתחתיו: חלון ה-HWND יושב מעל Flutter ואינו נחתך סביב הטולטיפ. באפליקציה זה נראה כטולטיפ של הכרטיסיות בצד שנחתך בדיוק בקצה מסך התוסף (Otzaria/otzaria#6613; בדוח של המדווח מופיעות 33 שורות "Plugin WebView HWND fallback ... using HWND mode").

## הסיבה
ב-`_coveringRects` (`flutter_inappwebview_windows/lib/src/in_app_webview/custom_platform_view.dart`) יש דילוג על כל תת-עץ של `RenderIgnorePointer` מתעלם. הדילוג נוסף בקומיט 28e0b0f79 ("Fix HWND detachment and small Flutter overlays"), כשכל כיסוי עוד הסתיר את החלון כולו — ומטרתו הייתה שטולטיפ לא יסתיר את כל הדף. מאז b9d64efa4 כיסוי חלקי רק חותך מלבן מהחלון (SetWindowRgn), אבל הדילוג נשאר. הטולטיפ של Flutter עטוף תמיד ב-`IgnorePointer`, ולכן אף פעם לא נחשב ככיסוי. גם בלי הדילוג הוא לא היה נמצא, כי הזיהוי מבוסס על hit test ותוכן מתעלם אינו מתקבל בו.

## התיקון
בתוך תת-עץ מתעלם נספר ככיסוי `RenderDecoratedBox` שמצייר משהו (צבע לא שקוף, gradient, תמונה, מסגרת או צל) — זה הרקע של הטולטיפ (Tooltip של Flutter ו-TabThumbnailTooltip של אוצריא). המלבן שלו נחתך מהחלון, כמו כל כיסוי חלקי. שכבה שקופה, גם במסך מלא, אינה נספרת, כך שהטעם של 28e0b0f79 נשמר. מחוץ לתת-עץ מתעלם לא השתנה דבר.

קובץ אחד, ‎+18/-7.

## בדיקות
- `custom_platform_view_hwnd_mode_test.dart`: בדיקה חדשה עם `Tooltip` אמיתי שנפתח מעל ה-WebView — נחתך בדיוק המלבן של הטולטיפ ומתבטל עם סגירתו. התרחיש "an ignored tooltip" (ציפייה שלא ייחתך) הוחלף ב-"an ignored painted box" (נחתך) ונוסף "an ignored transparent fullscreen layer" (אינו נחתך ואינו מסתיר).
- כל בדיקות `flutter_inappwebview_windows` (‏`flutter test -j 1 test/`, Flutter 3.50.1, Linux):
  - בפין d56dcc4: לפני ‏241 עוברות; עם הבדיקות החדשות בלי התיקון ‏241 עוברות / 2 נכשלות; עם התיקון ‏243 עוברות / 0 נכשלות.
  - על master ‏(3397be728): עם הבדיקות החדשות בלי התיקון ‏262 עוברות / 2 נכשלות; עם התיקון ‏264 עוברות / 0 נכשלות.
- `dart analyze` על הקבצים שנגעו: אותן 4 הערות info שקיימות כבר בבסיס, אין חדשות. `dart format --set-exit-if-changed` נקי.

<!-- SUITE -->

Refs Otzaria/otzaria#6613
