## מה היה שבור

כשמצב התצוגה מוגדר "לפי המערכת" והמערכת עוברת לכהה (או לבהיר), האפליקציה עצמה מתחלפת, אבל התוספים נשארים בצבעים הקודמים. רק החלפה ידנית של מצב התוכנה מעבירה אותם.

## הסיבה

האירוע `theme.changed` לתוספים נשלח רק מה-`BlocListener` של `SettingsBloc` ב-`MainWindowScreen`, כלומר רק כשהגדרה משתנה. כשהמערכת מתהפכת אף הגדרה לא משתנה: `MaterialApp` מתחלף לבד (`ThemeMode.system`), ואף אחד לא מודיע לתוספים.
זה לא רגרסיה. כך זה היה מאז שנוסף האירוע במערכת התוספים (c9f7c23ac). גם e071846b8, שבנה את ה-payload מבהירות המערכת, קרא אותה רק ברגע שהגדרה משתנה.

## התיקון

`MainWindowScreen` שומר את בהירות המערכת האחרונה (`MediaQuery.platformBrightnessOf`) ב-`didChangeDependencies`. כשהיא משתנה והתצוגה "לפי המערכת", נשלח `theme.changed` דרך `_dispatchThemeChanged` הקיים, ובאותה צפיפות שנשלחה לאחרונה. במצב ידני לא נשלח כלום, כי הצבעים לא השתנו.

Closes #6575

## בדיקות

- בדיקה חדשה `test/navigation/main_window_plugin_system_theme_test.dart`:
  - במצב "לפי המערכת", מעבר המערכת לכהה שולח `theme.changed`. נכשלת על upstream/dev ועוברת אחרי התיקון.
  - במצב ידני, מעבר המערכת לכהה לא שולח כלום.
- `flutter test -j 1` על `test/navigation`, על `plugin_bridge_adapter_theme_test`, על `plugin_runtime_dispatcher_test` ועל כל הבדיקות שמייבאות את `main_window_screen.dart`:
  - בענף: 850 עברו, 1 נכשלה, 0 דולגו
  - בבסיס: 848 עברו, 1 נכשלה, 0 דולגו (בלי הקובץ החדש)
  - הכישלון היחיד הוא `navigation_repository_test`: "מסד שאינו קריא נחשב ספרייה ריקה". הוא נכשל גם בבסיס, כי הבדיקות רצות כ-root וקובץ בלי הרשאת קריאה עדיין קריא.
- `dart analyze` נקי על הקבצים ששונו. `dart format` נקי על השורות שנוספו. `tool/ui_lint_cli.dart` מחזיר אותן תוצאות כמו בבסיס.

<!-- SUITE -->
