## מה השתנה

ב-`test/user_content_import/user_import_parser_test.dart` הוסרה בדיקה כפולה אחת.

| # | קומיט | בדיקה | הקוד הנבדק | למה כפולה | בדיקה מקבילה | פעולה (+מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 50269ead8 | 'סוג קישור שאינו מוכר נפסל בייבוא native' | parseNativeLinksJson (קורא יחיד בייצור: user_content_importer.dart:719) | אותו מסלול, אותה הודעת שגיאה | אותו קובץ:406 'סוג לא מוכר → שגיאת שורה, שורות תקינות נקלטות' — מוסיפה lineNumber וקליטת שורה תקינה | הוסרה — כפילות. מוטציה: דילוג על בדיקת הסוג — הבדיקה הנשארת נכשלת |

## בדיקות

- `test/user_content_import/user_import_parser_test.dart`, `flutter test -j 1`: בענף 49 עברו, 0 נכשלו; על upstream/dev 50 עברו, 0 נכשלו (ההפרש: הבדיקה שהוסרה).
- מוטציה (QA): `parseNativeLinksJson` מקבל סוג לא מוכר כ-commentary (`?? LinkTypes.commentary`) — הבדיקה שנשארה ('סוג לא מוכר → שגיאת שורה, שורות תקינות נקלטות') נכשלת בענף; בקובץ של dev נכשלות שתיהן.
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים. רק `test/` השתנה; תגי ה-issue בקובץ נשמרו (2 לפני, 2 אחרי). לא הורצה השוואת כיסוי lcov.

<!-- SUITE -->
