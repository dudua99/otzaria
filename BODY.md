## מה המשתמש עושה

בחלונית הספרייה החדשה (5acf9a271, "ספרייה, איתור וחיפוש כחלוניות בצד") המשתמש מקליד בשדה החיפוש. אחרי שהתוצאות הגיעו, האות הבאה שהוא מקליד בנתה מחדש את כל רשימת התוצאות הישנה, לפני שהחיפוש החדש בכלל נשלח. הרשימה לא השתנתה, ולכן כל הבנייה הזו מיותרת.

## למה זה קרה

- `_onSearchBooks` ב-`LibraryBloc` שומר את `selectedMatchFilters` כתוצאה של `intersection(...)`. זו קבוצה חדשה, גם כשהיא ריקה.
- `_onUpdateSearchQuery`, שרץ באות הבאה, מחליף אותה ב-`const {}`.
- ה-`buildWhen` של תוכן החלונית השווה `p.selectedMatchFilters != c.selectedMatchFilters`. אצל `Set` זו השוואה לפי זהות האובייקט.
- לכן קבוצה ריקה שהוחלפה בקבוצה ריקה אחרת נחשבה שינוי, וכל הרשימה נבנתה מחדש.

## מה שונה

ההשוואה ב-`buildWhen` נעשית עכשיו לפי תוכן הקבוצה: גודל ו-`containsAll`. התצוגה תלויה רק בתוכן המסננים, ולכן כשהתוכן שונה הרשימה נבנית בדיוק כמו קודם. נמנעת רק בנייה שבה המסננים זהים.

שורות ב-lib: ‎+3 / ‎-1.

## מספרים (ספירה דטרמיניסטית)

| פעולה | לפני | אחרי |
|---|---|---|
| אות נוספת אחרי שהתוצאות הגיעו (200 ספרים בתוצאות, החלונית ברוחבה הרגיל) | 46 שורות `LibraryRow` נבנות מחדש | 0 |

הספירה נעשתה עם `debugOnRebuildDirtyWidget`, בבדיקה `test/library/view/library_results_rebuild_test.dart`. הבדיקה נכשלת על dev (‏46) ועוברת בענף (‏0). היא בודקת גם שהחיפוש השני נשלח כרגיל.

Refs #1692

## בדיקות

- `flutter test test/library test/navigation/side_panels test/design_system/responsive/library_setup_responsive_test.dart`: בענף 946 עוברות (945 של dev ועוד הבדיקה החדשה); ב-dev 945 עוברות. אין כישלונות.
- `flutter test test/navigation test/search test/core/focus_repository_library_home_test.dart`: בענף 2630 עוברות, 5 מדולגות ו-3 נכשלות; ב-dev אותו דבר בדיוק: 2630 עוברות, 5 מדולגות ו-3 נכשלות. שלוש הבדיקות שנכשלות זהות בשניהם: `navigation_repository_test` (קובץ מסד שאינו קריא) ושתיים ב-`library_index_life_test` (תיקייה שאי אפשר למחוק). הן נכשלות כי הסביבה רצה כ-root, ו-root קורא ומוחק גם קבצים שאמורים להיות חסומים. לא קשור לשינוי.
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים על הקבצים שנגעתי בהם. `ui_lint` בלי הפרות חדשות.
- `git merge-tree` מול כל 62 ה-PRים הפתוחים: אין התנגשות חדשה.

<!-- SUITE -->
