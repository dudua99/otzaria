## מה השתנה

קובץ אחד: `test/plugins/utils/plugin_icon_resolver_test.dart` — בדיקה אחת חוזקה. אין שינוי ב-`lib/`. נבדקו בקריאה מלאה כל קובצי `test/plugins/utils/`; שאר הבדיקות נשארו.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה כיום לא בודקת | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | f35e53dec | `plugin_icon_resolver_test.dart:167` — פער מכוון: light נפתר ב-resolver ונדחה בוולידציה | `pluginIconFromName` — 27 שימושים ב-lib, העיקרי ב-`main_window_screen.dart:210` | `expect(pluginIconFromName('document_24_light'), isNotNull)` — הערך המדויק ידוע ונבדק רק שאינו null, כך שכל סמל שגוי היה עובר | אין | חוזקה: מושווית ל-`FluentIcons.document_24_light`. מוטציה: שורה 21 ב-`plugin_icon_resolver.dart` מחזירה תמיד `home_24_regular` לשם פלואנט — הבדיקה הישנה עוברת, החדשה נכשלת |

## בדיקות

- `flutter test test/plugins/utils/` על הענף: כל הבדיקות עוברות (אותו מספר בדיקות כמו בבסיס; לא הוסרו בדיקות).
- `dart format --set-exit-if-changed` על הקובץ: נקי.

<!-- SUITE -->
