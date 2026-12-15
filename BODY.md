## מה השתנה

הסרת כפילות (1). קבצים: test/tools/calendar/calendar_screen_responsive_test.dart.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | ראו היסטוריית הענף | calendar_screen_responsive_test.dart:186, 'מסך רחב: הפאנלים מופרדים אופקית' | CalendarWidget — נטען מ-lib/tools/tool_page_factory.dart:30 | אותה פריסה ואותה טענה כמו הבדיקה שלפניה | calendar_screen_responsive_test.dart:170, 'מסך רחב (≥840): שני הפאנלים זה-לצד-זה' | הוסרה. מוטציה: sideBySideMinWidth=9000 ב-lib/theme/layout_tokens.dart — הבדיקה הנשארת נכשלת |

## קוד מת (לא שונה ב-PR הזה)

לא נמצא.

## בדיקות

- ספירת בדיקות בקבצים שנגעו: בסיס → ענף: 8 → 7.
- `dart analyze` על הקבצים: ללא בעיות. `dart format --set-exit-if-changed`: נקי.
- ההבדל מול הבסיס נוגע רק בקבצים תחת test/.
- לא נמצאו בקבצים שנגעו תגיות מספר-בעיה שהוסרו.
- לא הורצה כיסוי קוד מלא.
- QA: מוטציה `sideBySideMinWidth = 9000` ב-lib/theme/layout_tokens.dart: הבדיקה שנשארה ('מסך רחב (≥840): שני הפאנלים זה-לצד-זה') נכשלת. הבדיקה שנשארה מוודאת שיש בדיוק פאנל אחד מכל סוג ושהמלבנים שלהם לא חופפים אופקית. זו טענה חזקה יותר מהפרש של יותר מ-100 בין הקצוות השמאליים.
- איחוד: המחלקות `_FakeNotificationService` ו-`_FakeGoogleCalendarService` הוחלפו ב-`support/calendar_cubit_fakes.dart`, שכבר קיים ב-dev ותוכנו זהה.
- test/tools/calendar (`flutter test -j 1`): ענף 598 עברו / 0 נכשלו / 12 דולגו; dev: ‏599 / 0 / 12. ההפרש הוא הבדיקה שהוסרה.

<!-- SUITE -->
