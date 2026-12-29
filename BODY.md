## test/tools/calendar

## מה השתנה
שני קבצים שנוספו ב-#8312 (קישור לפרשת השבוע בלוח השנה): בכל אחד חוזקה בדיקה אחת, שהקלט או התנאי שלה לא בדקו בפועל את מה שהיא מתיימרת לבדוק. שום בדיקה לא הוסרה.

נבדקו: 4 קבצים חדשים, 22 בדיקות — `parasha_navigation_test.dart` (8), `calendar_times_footer_test.dart` (4), `calendar_weekly_parasha_test.dart` (3), ו-`test/tools/dictionary/laaz_load_at_need_test.dart` מ-#8314 (3). נשארו כמות שהן: 20. חוזקו: 2.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | f9b874665 | `test/tools/calendar/helpers/parasha_navigation_test.dart:26` "כל פרשה של הלוח נמצאת בשורה שלה בחומש (issue #8227)" | `parashaLine` (`lib/tools/calendar/helpers/parasha_navigation.dart:71`) — קורא אחד: `openWeeklyParasha` (`:110`), שנקרא מכפתור פרשת השבוע ב-`calendar_times_panel.dart:704` | הקלט כולל עלייה בשם "בראשית" עם ההערה "לעולם אינה יעד", אבל היא הייתה **אחרונה** ברשימה — אחרי השורש "בראשית" — ולכן הלולאה מצאה את השורש קודם, והתנאי `entry.parentId == null` לא הופעל אף פעם | אין (זו הבדיקה היחידה של `parashaLine`) | חוזקה: העלייה עברה לראש הרשימה, לפני השורשים. מוטציה: `parasha_navigation.dart:78` בלי `entry.parentId == null &&` — הבדיקה הישנה עוברת (8/8), החדשה נכשלת ("בראשית" ← 5 במקום 0) |
| 2 | 0bf1c78ff | `test/tools/calendar/widgets/calendar_times_footer_test.dart:87` "בשבת בלי פרשה נשאר רק הדף היומי, בתחתית" (עכשיו "בשבת בלי פרשה: כפתור הפרשה הבאה, בתחתית") | `weeklyParasha` (`parasha_navigation.dart:26`) דרך `_buildParashaButton` (`calendar_times_panel.dart:695`) — הקורא היחיד | הבדיקה בחרה מה לבדוק לפי מה שהוצג: `find.textContaining('פרשת השבוע').evaluate().isEmpty ? _daf() : ...` — כך היא עוברת גם כשכפתור הפרשה נעלם וגם כשהוא מוצג. בפועל, בשבת סוכות תשפ"ז (26.9.2026) ובשבת שמיני עצרת שאחריה אין פרשה, והכפתור מציג את "בראשית"; אף בדיקה אחרת לא בודקת דילוג על שתי שבתות רצופות בלי פרשה (המקרים בטבלה של `parasha_navigation_test` מדלגים על שבת אחת לכל היותר) | `calendar_times_footer_test.dart:76` "חלונית גבוהה: הכפתורים בתחתית החלונית" — אותה פריסה, בשבוע רגיל | חוזקה: בודקת את הכיתוב המדויק "פרשת השבוע: בראשית" ושהוא בתחתית החלונית; השם תוקן לפי מה שהקוד עושה. מוטציה: `parasha_navigation.dart:38` ‏`week < 4` ← `week < 2` — הבדיקה הישנה עוברת, החדשה נכשלת, וכל שאר `test/tools/calendar` עוברות (796 עברו, 12 דולגו, נכשלה רק הבדיקה הזו) |

נשארו בכוונה:
- `parasha_navigation_test.dart:55` "'וישלח' אינו 'שלח', ושם שאינו פרשה לא נמצא" — "וישלח" נבדק גם בבדיקה הראשונה, אבל הצורה בלי ניקוד "שלח לך" והתוצאה null ל"ראשון" נבדקות רק כאן.
- `calendar_weekly_parasha_test.dart` (3, עם issue #8227) — בודקות שהחלונית מעבירה את התאריך ואת ארץ ישראל/חו"ל ל-`weeklyParasha`; הטבלה ב-`parasha_navigation_test` בודקת את הפונקציה בלבד.
- `laaz_load_at_need_test.dart` (3) — כל אחת שומרת על שינוי אחר של #8314: חימום המילונים אינו קורא את לעזי רש"י, הערכים והקישורים נטענים במקביל, וכשל סינכרוני בטעינת הקישורים אינו משאיר שגיאה לא מטופלת.

## בדיקות
- `test/tools/calendar/helpers` + `test/tools/calendar/widgets` — בסיס upstream/dev f69e21f78: ‏396 עברו / 0 נכשלו / 0 דולגו; ענף: ‏396 / 0 / 0 (אין הסרות).
- כיסוי (`--coverage` על שתי התיקיות): ‏8725 שורות lib מכוסות בבסיס = 8725 בענף, ואותן שורות בדיוק (השוואה שורה-שורה של lcov); `parasha_navigation.dart` ‏25 = 25, `calendar_times_panel.dart` ‏412 = 412.
- `dart analyze` ו-`dart format --set-exit-if-changed` על שני הקבצים — נקיים.
- `git diff --stat upstream/dev...test/audit-ta4f`: שני קבצים תחת `test/`, ‎+8 −9; אין תגיות issue בשורות שהוסרו (תגית issue #8227 נשארה בשם); אף PR פתוח (58, 29.12 03:30Z) אינו נוגע בקבצים.

<!-- SUITE -->
