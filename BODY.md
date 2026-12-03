## מה היה שבור
כשה-WebView ב-Windows רץ במצב הנסיגה HWND (אחרי כשל ב-composition hosting), טולטיפ של Flutter שנפתח מעל ה-WebView נבלע מתחתיו: חלון ה-HWND יושב מעל Flutter ואינו נחתך סביב הטולטיפ. באפליקציה זה נראה כטולטיפ של הכרטיסיות בצד שנחתך בדיוק בקצה מסך התוסף (Otzaria/otzaria#6613; בדוח של המדווח מופיעות 33 שורות "Plugin WebView HWND fallback ... using HWND mode").

## הסיבה
ב-`_coveringRects` (`flutter_inappwebview_windows/lib/src/in_app_webview/custom_platform_view.dart`) יש דילוג על כל תת-עץ של `RenderIgnorePointer` מתעלם. הדילוג נוסף בקומיט 28e0b0f79 ("Fix HWND detachment and small Flutter overlays"), כשכל כיסוי עוד הסתיר את החלון כולו — ומטרתו הייתה שטולטיפ לא יסתיר את כל הדף. מאז b9d64efa4 כיסוי חלקי רק חותך מלבן מהחלון (SetWindowRgn), אבל הדילוג נשאר. הטולטיפ של Flutter עטוף תמיד ב-`IgnorePointer`, ולכן אף פעם לא נחשב ככיסוי. גם בלי הדילוג הוא לא היה נמצא, כי הזיהוי מבוסס על hit test ותוכן מתעלם אינו מתקבל בו.

## התיקון
בתוך תת-עץ מתעלם נספר ככיסוי `RenderDecoratedBox` שממלא את הקופסה שלו (צבע לא שקוף, gradient או תמונה) — זה הרקע של הטולטיפ (Tooltip של Flutter ו-TabThumbnailTooltip של אוצריא). המלבן שלו נחתך מהחלון, כמו כל כיסוי חלקי. שכבה שקופה, גם במסך מלא, אינה נספרת, וכך גם מסגרת בלבד או צל: הם מציירים רק בקצה הקופסה או מחוץ לה, ואילו נספרו, טבעת המיקוד ש-PaneCard מצייר באוצריא על כל חלונית בתצוגה מפוצלת (בתוך `IgnorePointer`) הייתה מסתירה את חלון התוסף כולו. כך נשמר הטעם של 28e0b0f79. מחוץ לתת-עץ מתעלם לא השתנה דבר.

## בדיקות
- `custom_platform_view_hwnd_mode_test.dart`:
  - בדיקה חדשה עם `Tooltip` אמיתי שנפתח מעל ה-WebView: נחתך בדיוק המלבן של הטולטיפ, והחיתוך מתבטל כשהטולטיפ נסגר.
  - התרחיש "an ignored tooltip" (ציפייה שלא ייחתך) הוחלף ב-"an ignored painted box" (נחתך).
  - נוספו שלושה תרחישים שהחלון אינו נחתך בהם ואינו מוסתר: "an ignored transparent fullscreen layer", וטבעת מיקוד על כל החלון בתוך IgnorePointer (שקופה וצבעונית).
- כל בדיקות `flutter_inappwebview_windows` (‏`flutter test -j 1 test/`, Flutter 3.47.9, Linux):
  - בפין d56dcc4:
    - הבסיס לבדו: ‏241 עוברות / 0 נכשלות.
    - הבסיס עם הבדיקות החדשות, בלי התיקון: ‏243 עוברות / 2 נכשלות (הטולטיפ, והקופסה המצוירת).
    - עם התיקון: ‏245 עוברות / 0 נכשלות.
  - על master ‏(3397be728) עם התיקון: ‏266 עוברות / 0 נכשלות.
- `dart analyze` על הקבצים שנגעו: אותן 4 הערות info שקיימות כבר בבסיס, אין חדשות. `dart format --set-exit-if-changed` נקי.

<!-- SUITE -->

Refs Otzaria/otzaria#6613
