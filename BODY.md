## מה השתנה

בקובץ `test/empty_library/library_space_estimate_test.dart` הוסרה בדיקה אחת שהייתה תת-קבוצה של בדיקה אחרת באותו קובץ. שאר הבדיקות נשארו.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה (+ הוכחה) |
|---|---|---|---|---|---|---|
| 1 | 8b683d559 | library_space_estimate_test.dart:175 — DB של 4.5GB נחסם | `exceedsFat32FileLimit` (lib/empty_library/services/library_space_estimate.dart:269) — משמשת את `EmptyLibraryBloc` ואת `volumeCanHoldLibrary` | `expect(exceedsFat32FileLimit(4500000000), isTrue)` — אותה פונקציה ואותו סוג קלט (גודל מעל הסף) כמו בבדיקה המקבילה, שבודקת גם את הגבול המדויק; הערך 4500000000 נבדק גם בבדיקת `volumeCanHoldLibrary` | library_space_estimate_test.dart:170 — ה-DB הנוכחי (>4GiB) אינו נתמך ב-FAT32 | הוסרה — כפילות. הוכחה: הסף ב-`exceedsFat32FileLimit` הועלה ב-150MB — שתי בדיקות שנשארו נכשלות |

## בדיקות

- test/empty_library: בסיס 250 עברו / 1 נכשלה / 0 דולגו; ענף 249 עברו / 1 נכשלה / 0 דולגו. הבדיקה שנכשלת זהה בשניהם ואינה קשורה (library_package_import_bloc_test: "כשל ניקוי גיבוי לאחר commit", נכשלת בהרצה כ-root בסביבת הבדיקה); ההפרש הוא בדיוק הבדיקה שהוסרה.
- כיסוי: 0 שורות ב-lib שכוסו בבסיס ואינן מכוסות בענף.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ — נקיים.
- שינוי בקובץ אחד תחת test/ בלבד; אין בו תגיות issue.

<!-- SUITE -->
