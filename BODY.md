## הבעיה
בלינוקס, כשמקלידים עברית בשדה טקסט בתוך WebView (למשל בתוסף "המשיב"), נכנסות אותיות ערביות (#74).

## הסיבה
`getX11Keysym()` ב-`flutter_inappwebview_linux/lib/src/in_app_webview/key_mappings.dart` החזיר את נקודת הקוד עצמה כ-keysym לכל תו בטווח `0x00a0..0xffff`. זה נכון רק ל-Latin-1. לכל תו אחר ה-keysym הוא `0x01000000 + codepoint` (`keysymdef.h`, החלק "Unicode characters").
אותיות עבריות `U+05D0..U+05EA` נפלו כך לבלוק הישן של הערבית (`0x05ac..0x05f2`, למשל `0x05d4` = `XK_Arabic_ha`), ו-WebKit הכניס אות ערבית. אותה בעיה הייתה בקירילית, ביוונית ובכל כתב אחר מחוץ ל-Latin-1. גם ה-fallback של `keyLabel` בסוף הפונקציה עבד באותה שיטה שגויה.

## התיקון
- פונקציה אחת, `_unicodeKeysym`, משמשת גם לתו וגם ל-`keyLabel`:
  - Latin-1 (`0x20..0x7e`, `0xa0..0xff`) נשאר כמו שהוא.
  - כל תו אחר מקבל `0x01000000 | codepoint`.
  - תו מחוץ ל-BMP נקרא לפי rune ולא לפי חצי זוג.
  - תו בקרה לא מקבל keysym ועובר למיפוי המקשים בעלי השם.
- המקשים בעלי השם (Backspace, Enter, חצים, F1–F24, numpad) לא השתנו.
- בצד ה-native לא צריך שינוי. `SendKeyEvent` מעביר את הערך כמו שהוא ל-WPEPlatform, ל-WPE הישן ול-IME של GTK (כ-`keyval`). GDK משתמש באותה שיטת `0x01000000`.

Fixes #74

## בדיקות
- `test/key_mappings_test.dart` חדש, 5 מבחנים:
  - עברית (א, ה, ת).
  - ASCII ו-Latin-1 (a, רווח, é, NBSP, ÿ).
  - קירילית, יוונית, € ו-😀.
  - Backspace, Delete, Enter, Tab, חץ שמאלה, F1 ו-F12.
  - fallback של keyLabel.
- על הבסיס 221e46ed: 2 מבחנים עוברים ו-3 נכשלים. עם התיקון: 5/5.
- יחד עם `custom_platform_view_keyboard_test.dart` הקיים: 14/14 (Flutter 3.50.1).
- `dart analyze`: אין הודעות חדשות.

לא נבדק: הקלדה אמיתית ב-WebView עם פריסה עברית בלינוקס. המדווח בדק את אותה המרה על התקנה אמיתית (Ubuntu 26.04, פריסת il), ועברית עבדה, וגם אותיות לטיניות, Backspace ו-Delete.
