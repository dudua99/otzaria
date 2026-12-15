## מה השתנה

קובץ אחד: `test/plugins/utils/plugin_icon_resolver_test.dart` — בדיקה אחת חוזקה. אין שינוי ב-`lib/`. נבדקו בקריאה מלאה כל קובצי `test/plugins/utils/`; שאר הבדיקות נשארו.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה כיום לא בודקת | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | f35e53dec | `plugin_icon_resolver_test.dart:167` — פער מכוון: light נפתר ב-resolver ונדחה בוולידציה | `pluginIconFromName` — 27 שימושים ב-lib, העיקרי ב-`main_window_screen.dart:210` | `expect(pluginIconFromName('document_24_light'), isNotNull)` — נבדק רק שהערך אינו null, ולכן כל סמל שגוי היה עובר | אין | חוזקה: מושווית ל-`FluentIcons.document_24_light`. מוטציה: שורה 21 ב-`plugin_icon_resolver.dart` מחזירה תמיד `home_24_regular` לשם פלואנט — הבדיקה הישנה עוברת, החדשה נכשלת |

## בדיקות

- `flutter test -j 1 test/plugins/utils/`: בענף 199 עברו, 0 נכשלו. ב-dev ‏(8e7cad385) ‏199 עברו, 0 נכשלו. לא נוספו ולא הוסרו בדיקות.
- מוטציה (שורה 21 מחזירה `FluentIcons.home_24_regular` לכל שם פלואנט): הבדיקה הישנה עוברת, החדשה נכשלת (בתיקייה כולה 196 עוברות ו-3 נכשלות).
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקי.
- `git merge-tree` מול dev הנוכחי נקי; אף PR פתוח לא נוגע בקובץ.

<!-- SUITE -->
