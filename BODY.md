# QA לריבייס של PR #7669

הענף `feat/commentary-marker-spacing-4394f` עבר ריבייס על `upstream/dev` `e34af2750` (ראש חדש `b0a3055b5`, לפני כן `829dd9c8e`). גוף ה-PR עצמו לא צריך שינוי: התוכן של הענף לא השתנה.

## מה נבדק
- `git range-diff`: 25 מתוך 28 קומיטים זהים. בשניים (12, 17) השתנה רק ההקשר, בגלל הערה חדשה של dev ב-`smart_text_css.dart`. בקומיט 14 הייתה ההתנגשות היחידה, ב-`lib/printing/view/printing_screen.dart`.
- ההתנגשות: dev (#8108) העביר את שורות הספר בהדפסה לזרימת פסקאות. המבנה של dev נשמר כמו שהוא, ו-`turSeifLettersOnly(...)` עוטף את `stripBookNotesForExport(...)` כמו לפני הריבייס. ההפרש של הענף מול dev זהה, שורה בשורה, להפרש הקודם מול הבסיס הישן. ההבדל היחיד הוא ההזחה במקום ההתנגשות.
- `git merge-tree` מול `upstream/dev`: נקי. `pubspec.yaml` ו-`pubspec.lock` לא נגעו.

## בדיקות
- `dart analyze` על 33 הקבצים של הענף: אין בעיות. `dart format --set-exit-if-changed`: אין שינויים. `dart tool/ui_lint_cli.dart`: יציאה 0.
- `flutter test -j 1` על 18 קבצי הבדיקה של הענף ועל `test/printing`: 761 עברו, 0 נכשלו.
- אותם קבצי בדיקה על dev בלי השינוי: 91 עברו, 36 נכשלו. `test/printing` על dev: 463 עברו, 3 נכשלו, וכל השלושה בקבצים שהגיעו מהענף.
- `flutter test -j 1 test/text_book test/widgets test/book_common` על הענף: 7,373 עברו, 1 מדולג (היה מדולג גם קודם), 0 נכשלו.

<!-- SUITE -->
