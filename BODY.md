## מה חסר

תוסף שמשמש קורא טקסט ברירת מחדל (`DEFAULT_TEXT_READER`) יכול להעביר כרטיסיית ספר אחת לקורא המובנה עם `reader.openBook({...identity, index, reader: 'native'})`, אבל לא הייתה דרך להחזיר את אותה כרטיסייה לקורא התוסף. הדרך היחידה הייתה `reader.setDefaultTextReader({enabled: true})`, ששולחת חזרה לתוסף את **כל** הכרטיסיות.

המסלול `'native'` ו-`PluginTextReaderRegistry.useNative(tab)` נוספו ב-9576bfe12 ‏(SDK: embed plugin text readers in native book tabs) בלי הכיוון ההפוך. זו לא רגרסיה אלא יכולת שחסרה.

## השינוי

- `PluginTextReaderRegistry.usePlugin(tab)`: מסיר מהכרטיסייה את הסימון "קורא מובנה" ומודיע למאזינים. על כרטיסייה שלא סומנה זה לא עושה כלום.
- `reader.openBook` עם `reader: 'plugin'` עובר במסלול של `'native'` בדיוק: אותן בדיקות זהות והרשאה, וגם אותו כלל — השינוי חל על הכרטיסייה שנפתחה ועל כל כרטיסייה פתוחה של **אותו ספר** (`PluginBookIdentity.uidOf`). כרטיסיות של ספרים אחרים לא משתנות.
- רק התוסף שהוא קורא הטקסט הפעיל רשאי לבקש `'plugin'`. אחרת מוחזר `error.forbidden`, כמו בשאר פעולות קורא הטקסט.
- `'native'` וכל קריאה קיימת לא השתנו. אין הגדרה חדשה.
- תיעוד: `docs/plugin-sdk/DEFAULT_TEXT_READER.md` ו-`docs/plugin-sdk/API_REFERENCE.md` (השדה `reader` לא היה מתועד שם עד עכשיו).

Closes #6760

## בדיקות

- בדיקות חדשות:
  - `plugin_text_reader_registry_test.dart`: מעבר מובנה ← תוסף בכרטיסייה אחת, והשנייה נשארת בקורא המובנה; אין הודעה למאזינים כשהכרטיסייה לא סומנה; חזרה למובנה.
  - `plugin_bridge_adapter_test.dart`: `openBook` עם `'plugin'` ואז `'native'` (מובנה ← תוסף ← מובנה) לספר התואם בלבד. כרטיסייה של אותו מזהה ממקור אחר לא משתנה, ותוסף שאינו הקורא הפעיל מקבל `error.forbidden`.
  - שתיהן נכשלות על upstream/dev ועוברות בענף.
- 165 קובצי בדיקה (`test/plugins/bridge`, ‏`test/plugins/services` וכל בדיקה שמייבאת את הקבצים ששונו), `flutter test -j 1`:
  - בענף: 3467 עברו, 13 דולגו, 1 נכשלה.
  - ב-upstream/dev: 3465 עברו, 13 דולגו, 1 נכשלה.
  - הכישלון זהה בשניהם ולא קשור לשינוי: `fs user files … כשל באמצע הכתיבה אינו פוגע בקובץ הקיים`. סביר שהוא נגרם מהרצה כ-root בסביבה.
- `dart analyze` נקי. `dart format`: אין שינוי פורמט חדש לעומת הבסיס. `tool/ui_lint_cli.dart`: אין הפרות חדשות.

<!-- SUITE -->
