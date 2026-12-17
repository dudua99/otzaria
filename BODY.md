## מה השתנה
קובץ אחד: `test/navigation/reading_tab_strip_inline_drag_test.dart`. שתי בדיקות שבדקו את אותו מסלול אוחדו לבדיקה אחת (בדיקה אחת פחות, אף בדיקה לא אבדה).

נבדקו בסבב הזה 5 קבצי בדיקה חדשים ב-dev (40 מקרי בדיקה): `test/navigation/reading_tab_strip_inline_drag_test.dart`, `test/widgets/misc/link_preview_scrollbar_edge_test.dart`, `test/text_book/utils/reading_history_same_heading_test.dart`, ובנפרד גם שלושה קבצים חדשים של מסד התוספים ושל סרגל הלוח (נשארו כמות שהם). כל גופי הבדיקות נקראו והושוו לבדיקות האחיות של אותו קוד. בדיקה אחת אוחדה; כל השאר נשארו.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 0f65b648b | `test/navigation/reading_tab_strip_inline_drag_test.dart:188` (ב-dev), 'יציאה מהרצועה מחזירה את התצוגה הצפה ואת מקום הכרטיסיות' | `_TearOutGate` ו-`onLeave` / `_inStripShift` ב-`lib/navigation/view/reading_tab_strip.dart` — רצועת הכרטיסיות של המסך הראשי (`ReadingTabStrip` נבנית ב-`lib/navigation/view/` ובתצוגת הכרטיסיות האנכית) | אותו מסלול בדיוק כמו הבדיקה המקבילה: גרירת "0" לאזור הקריאה, המתנה של `kTabTearOutDelay`, `findsNWidgets(2)` ו-`movedTab` ריק אחרי השחרור. ההבדל היחיד: היא בדקה גם שהכרטיסיות שפינו מקום חוזרות למקומן | `test/navigation/reading_tab_strip_inline_drag_test.dart:292` 'משיכה רחוקה שנמשכת X מילישניות יוצאת מהרצועה' (בקבוצה של #7121) | אוחדה: הבדיקה שחזרת הכרטיסיות למקומן הועברה לבדיקה המקבילה, והכפולה הוסרה. מוטציה 1 — `onLeave` אינו מאפס את `_inStrip`: הבדיקה המקבילה נכשלת כבר ב-dev (וגם 3 בדיקות ב-`reading_tab_strip_mini_preview_test.dart`). מוטציה 2 — `_inStripShift` ממשיך להחזיר את ההזזה האחרונה אחרי היציאה מהרצועה: בקובץ של dev נכשלת רק הבדיקה שהוסרה; בענף הבדיקה המאוחדת נכשלת (`Actual: <550.0>`) |

## בדיקות
- `test/navigation` כולה (`flutter test`): ב-dev ‏752 עברו, 1 נכשלה; בענף 751 עברו, 1 נכשלה. ההפרש — בדיוק הבדיקה שאוחדה. הכישלון היחיד זהה בשניהם ואינו קשור: `navigation_repository_test.dart` 'מסד שאינו קריא נחשב ספרייה ריקה' משתמש ב-`chmod 000`, שאינו חוסם קריאה כשהבדיקות רצות כ-root בסביבת הבדיקה.
- כיסוי (`--coverage test/navigation`): אין שורת lib שכוסתה ב-dev ולא בענף; `lib/navigation/view/reading_tab_strip.dart` ‏604/621 בשניהם.
- `dart analyze` ו-`dart format --output=none --set-exit-if-changed` על הקובץ — נקיים.
- השינוי רק תחת `test/`.

<!-- SUITE -->
