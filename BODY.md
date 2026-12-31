## מה השתנה

ניקוי קוד, סבב שני (המשך של dead31). שני עותקים זהים של אותה פונקציה, ושלושה פרמטרים שכל הקוראים מעבירים באותו ערך. אין שינוי בהתנהגות. commit אחד לכל פריט, כדי שאפשר יהיה להשמיט כל אחד בנפרד.

| מה | איפה | שורות |
|---|---|---|
| `_windowsLogPath`: עותק זהה של `windowsPublicationPath` | `lib/core/error_log_file.dart` | ‎-10 ‎+2 |
| `_windowsPath`: עותק זהה נוסף של אותה פונקציה | `lib/utils/file/zip_entry_io.dart` | ‎-13 ‎+4 |
| `isOfficialSeforimBook` הופיעה גם במודול הקורא וגם בדיאלוג "הוספת ספרים למעקב" של שמור וזכור. עכשיו היא כתובה פעם אחת, ב-`shamor_zachor_data_provider.dart` | `reader_shamor_zachor_actions.dart`, `add_books_to_tracking_dialog.dart` | ‎-25 ‎+16 |
| הפרמטר `barrierDismissible` לא הועבר מאף קורא | `calendar_settings_panel.dart` | ‎-2 |
| הפרמטר `safeMode` היה תמיד `false` | `safe_mode_controls.dart` | 5 שורות שונו |
| הפרמטר `isUserBook` היה תמיד `false` | `semantic_results_bloc.dart` | ‎-1 |

סך הכול: 9 קבצים, ‏61 שורות נמחקו ו-32 נוספו.

- **הנתיב הארוך ב-Windows:** שלושת העותקים זהים תו בתו. ההבדל היחיד הוא `win32.MAX_PATH` במקום `260`, ו-`MAX_PATH` שווה 260 ב-win32 6.4.0. נשארה `windowsPublicationPath`, שהיא כבר ציבורית ונמצאת בשימוש. הקובץ שלה כבר נטען בדרך של `main.dart`, ולכן לא נוסף ייבוא כבד לעלייה.
- **שמור וזכור:** המתודה שהייתה ב-mixin לא נקראה מחוץ לקובץ שלה, גם לא בבדיקות.
- **הפרמטרים:** לכל פונקציה יש קורא אחד או שניים, וכולם פרטיים. ב-`_fullSnapshot` שני הקוראים כבר יוצאים קודם אם הספר אישי.

## בדיקות

<!-- SUITE -->
- `flutter analyze` על כל הפרויקט: נקי. `dart format`: נקי. ‏ui_lint: אין הפרות חדשות, ו-baseline.json לא השתנה.
- בדיקות קשורות (113 קבצים שמזכירים את הקבצים שנגעו בהם), ‏`-j 1`: בענף 2,941 עברו, 17 דולגו, 6 נכשלו. ב-dev ‏df9820af5 אותו דבר בדיוק, 2,941/17/6, ואותם שמות. ששת הכשלים הם בדיקות של תיקייה מוגנת מכתיבה (app_paths_test, ‏library_update_repository_test), והן נכשלות כי המכונה רצה כ-root.
- `git merge-tree` מול ה-PRs הפתוחים: אין קונפליקט חדש. גם מול dead31 (`refactor/dead-3112`), ענפי הפיצול split31a-e וענפי הביצועים של 31.12 אין קונפליקט.
