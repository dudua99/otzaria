## ארגון קוד: שלוש מתודות ארוכות מחולקות למתודות פרטיות (func37)

העברה בלבד, בלי שינוי בסדר הפעולות או בהתנהגות. כל מתודה חדשה פרטית. לא נוסף שם ציבורי ולא נעלם אף שם.

| קובץ | מתודה | שורות לפני → אחרי | מתודות חדשות |
|---|---|---|---|
| `lib/update/differential/update_package.dart` | `UpdatePackageManifest.fromJson` | 172 → 85 | `_parseEntry` (רשומת קובץ), `_parseRemoval` (רשומת הסרה) |
| `lib/tools/gematria/gematria_search_screen.dart` | `GematriaSearchScreenState._performSearch` | 165 → 118 | `_withoutDuplicates`, `_screenResults` (המרה ומיון לפי סדר התנ"ך) |
| `lib/migration/generator/generator.dart` | `DatabaseGenerator.createAndProcessBook` | 164 → 119 | `_updateExistingBook` (ענף של ספר שכבר קיים) |

ב-`generator.dart` יש commit פורמט נפרד: `dart format` מוסיף שורה ריקה בין קבוצות הייבוא, כי הקובץ ב-dev לא היה מפורמט.

## בדיקות
- בדיקות קשורות (עדכון דיפרנציאלי ואריזה, גימטריה, כלים, migration, ייבוא תוכן משתמש, קידוד טקסט), `-j 2`, עם zstd מותקן כדי שבדיקות החבילה ירוצו:
  - בענף: 1131 עברו, 3 דולגו, 3 נכשלו.
  - ב-dev: 1131 עברו, 3 דולגו, 3 נכשלו. אותם שלושה כשלים: בדיקות הרשאות קבצים שנכשלות כשרצים כ-root בקונטיינר.
- `flutter analyze` על כל הפרויקט: נקי. `dart format`: נקי בשלושת הקבצים. ui_lint: 0 הפרות חדשות, baseline.json לא השתנה.
- split_check: שמות ברמה העליונה 25 → 25. כל שורת MISSING היא לולאה או השמה שהפכו לקריאה או ל-`return`.

- בדיקה עצמאית (QA): 50 מניפסטים שגויים ותקינים (כל שדה חסר, שלילי או מסוג אחר, כפילויות, הסרה שגם נכתבת, שתי שגיאות באותו מניפסט) נותנים ב-dev ובענף אותה הודעה או אותה תוצאה בדיוק.
- QA הריץ שוב את הבדיקות הקשורות (`test/update`, `test/release`, `test/tools/gematria`, `test/migration`), `-j 1`: בענף 1354 עברו, 22 דולגו, 5 נכשלו; ב-dev בדיוק אותו דבר, ואותם חמישה כשלים (הרשאות קבצים כשרצים כ-root, וסקריפט ההעלאה של macOS).

<!-- SUITE -->
