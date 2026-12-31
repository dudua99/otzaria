## מה השתנה
פיצול של שני קבצים ארוכים לקבצים לפי נושא. רק העברת קוד: שום התנהגות לא השתנתה.

- `lib/widgets/text/rtl_text_field.dart` (1,191 שורות, עכשיו 604): שלושה קבצי `part` באותה תיקייה.
  - `rtl_text_field_hard_break_controller.dart`: המחלקה `_HardBreakController`, שמציגה בשדה רב-שורתי את הטקסט בלי תווי ה-CR שהעוקף מוסיף.
  - `rtl_text_field_context_menu.dart`: תפריט ההקשר (גזור, העתק, הדבק, בחר הכל).
  - `rtl_text_field_caret_navigation.dart`: ניווט הסמן בחיצים ובלחיצה בשורות RTL.
- `lib/tools/shamor_zachor/providers/shamor_zachor_progress_provider.dart` (1,205 שורות, עכשיו 807): שני קבצי `part`.
  - `shamor_zachor_mishnah_progress.dart`: כתיבת התקדמות המשנה בגרסה השמורה.
  - `shamor_zachor_column_writes.dart`: כתיבת העמודות, תאריכי ההשלמה ואירועי ההשלמה.

למה `part` עם `extension` פרטי: כל מה שעבר הוא מתודות פרטיות של מחלקה אחת, והן משתמשות בשדות הפרטיים שלה. מתודות ציבוריות נשארו במחלקה, כי בבדיקות יש מחלקות שיורשות מ-`ShamorZachorProgressProvider`, ו-extension הוא קריאה סטטית. אין ממשקים או שכבות חדשות.

שינויים שאינם העברה:
- שתי קריאות ל-`_logger` בתוך ה-extensions של שמור וזכור נכתבות עכשיו `ShamorZachorProgressProvider._logger`. ב-extension חובה לציין את שם המחלקה לפני שדה סטטי.
- ב-`tool/ui_lint/baseline.json` שתי רשומות של `rtl_text_field.dart` (`_showContextMenu`, `_buildMenuItem`) עברו לקובץ החדש ולשם ה-extension. הסך הכול לא השתנה.

לא נגעתי בקבצים ש-PR פתוח משנה, חוץ מ-`tool/ui_lint/baseline.json`. מול #8156 יש בו התנגשות של שורות סמוכות, שפתרונה לשמור את שני השינויים. גם הייבוא הציבורי לא השתנה: אין לקבצים החדשים ייבוא משלהם.

## בדיקות
- `scripts/split_check.py upstream/dev HEAD`: שמות ברמה העליונה 7 לפני ו-7 אחרי, אף שם לא נעלם. קוד חסר: רק שתי שורות ה-`_logger` שלמעלה, שנכתבו עם שם המחלקה.
- מספר ההופעות של כל שם שעבר (19 שמות) ב-lib ו-test זהה לפני ואחרי. `ShamorZachorProgressProvider` עולה ב-4: שתי כותרות `extension ... on` ושתי הקריאות ל-`_logger`.
- `flutter analyze` על כל הפרויקט: נקי. `dart format` נקי. `dart tool/ui_lint_cli.dart --check`: אין חריגות חדשות.
- כל הבדיקות ב-CI ‏(Flutter Tests) על הענף ועל dev ‏aa70ad07f, אותן תוצאות בכל job: shard 0 ‏7438 עברו ו-56 דולגו, shard 1 ‏8319/35, shard 2 ‏8256/22, shard 3 ‏8064/68, shard 4 ‏8442/14. Responsive ‏8504, Goldens ‏34, Test (Windows) ‏7, Analyze ‏224. אין כישלונות.
- האפליקציה עולה ב-Linux. מסך שמור וזכור נפתח, ושדה החיפוש שלו (`RtlTextField`) מקבל הקלדה, חיצים ותפריט הקשר. בענף וב-dev יצא אותו לוג, בלי שגיאות.

<!-- SUITE -->
