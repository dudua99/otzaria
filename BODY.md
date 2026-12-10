<!-- טיוטה בלבד — אין צורך ב-PR: הקיצור כבר קיים ב-upstream/dev -->
## issue #7067 — קיצור מקשים ללחצן "חיפוש כרטיסיות"

**הקיצור כבר קיים, ומוגדר כברירת מחדל: `Ctrl+Shift+A`.**

- הלחצן: `TabSearchButton` (`lib/navigation/view/tab_search_menu.dart`), החץ שבקצה רצועת הכרטיסיות (וגם בחלונית הכרטיסיות האנכיות). הלחצן פותח את `showTabSearchMenu`.
- הקיצור: מפתח ההגדרה `key-shortcut-search-tabs`, ברירת מחדל `ctrl+shift+a` (`lib/shortcuts/shortcut_validator.dart`, ‏`_defaultShortcuts`). ב-Mac אין לו החלפה.
- הטיפול: `lib/shortcuts/keyboard_shortcuts.dart`. במסך העיון הקיצור פותח את החלונית, ולחיצה שנייה סוגרת אותה. הוא לא נפתח מעל דיאלוג אחר.
- בהגדרות: הגדרות ← קיצורי מקשים ← "חיפוש כרטיסיות" (`shortcuts_settings_tab.dart`). שם אפשר לשנות אותו ולהגדיר מקש אחר. כלומר "האופציה להגדיר לו קיצור דרך" שהמדווח ביקש כבר קיימת.
- התכונה נוספה ב-e4df5a4cc (17.8.2026, "כרטיסיות אנכיות בצד + חלונית חיפוש כרטיסיות").

### למה המדווח לא ידע
ה-tooltip של הלחצן מציג רק "חיפוש כרטיסיות", בלי הקיצור. לעומת זאת, כפתורים אחרים בשורת הכותרת (היסטוריה, סימניות) מציגים את הקיצור ב-tooltip דרך `ShortcutHelper.formatShortcutForDisplay`. שיפור אפשרי, בלי הגדרה חדשה: להוסיף את הקיצור ל-tooltip של `TabSearchButton`, כמו בכפתורים האחרים. זה ממתין להחלטת הבעלים, ולא מומש.

## בדיקות
- `flutter test -j 1 test/shortcuts/keyboard_shortcuts_test.dart --plain-name "קיצור חיפוש הכרטיסיות"` על upstream/dev ‏2e78cbd90 (Flutter 3.50.1): ‏2 עברו, 0 נכשלו, 0 דולגו (הקיצור פותח את החלונית, לחיצה שנייה סוגרת אותה, ואינו נפתח מעל דיאלוג).

Refs #7067
<!-- SUITE -->
