READY
בדיקה עצמאית (QA) של הענף test/audit-navigation-tab-strip-ta8-1, ראש 0f65b648b (לא נוספו קומיטים). הבסיס upstream/dev 03ad28b55 הוא ה-dev העדכני — מתמזג נקי.
כותרת PR: בדיקות navigation: איחוד בדיקת יציאה כפולה מרצועת הכרטיסיות
נקראו הבדיקה שהוסרה והבדיקה המאוחדת: אותו מסלול (גרירה לאזור הקריאה, kTabTearOutDelay, findsNWidgets(2), movedTab ריק); הבדיקה הייחודית (חזרת הכרטיסיות למקומן) הועברה, עבור 1/2/3.
מוטציה 2 שוחזרה (_inStripShift ממשיך להחזיר את הגרירה האחרונה אחרי onLeave): בקובץ של dev נכשלת רק הבדיקה שהוסרה; בענף נכשלת הבדיקה המאוחדת (Actual 550.0).
מוטציה 1 שוחזרה (onLeave אינו מאפס את _inStrip): בענף נכשלת הבדיקה של #7121 ועוד 3 בדיקות ב-reading_tab_strip_mini_preview_test.dart.
"מי משתמש" אומת: buildTabsReadingTabStrip נקראת מ-custom_title_bar.dart:735 ומ-vertical_reading_tab_strip.dart:85.
test/navigation (עם --coverage): בסיס 752 עברו/1 נכשלה, ענף 751/1 — אותו כישלון בשניהם (chmod 000 כ-root ב-navigation_repository_test.dart).
כיסוי: 0 שורות lib שאבדו; reading_tab_strip.dart ‏604 שורות מכוסות בשניהם.
dart analyze ו-dart format נקיים; רק test/ שונה; אין תגיות issue שהוסרו (#7121 נשאר).
אף אחד מ-57 ה-PRs הפתוחים אינו נוגע בקובץ — אין התנגשות חדשה.
BODY.md: גוף ה-PR של המתקן, בלי שינוי (המספרים שוחזרו בדיוק).
