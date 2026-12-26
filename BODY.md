## test/app_report
## מה השתנה
קריאה מלאה של 13 קובצי בדיקה בתיקיות `test/app_report/`, `test/personal_notes/` ו-`test/android_update/` שנוספו בהם בדיקות מאז הסקירה הקודמת (כ-230 בדיקות). השינוי נוגע בקובץ בדיקה אחד:
- בדיקה אחת חוזקה: היא בדקה רק שהאבחון והיומן בדיווח שנשלח אינם ריקים, אף שהתוכן ידוע.

כל שאר הבדיקות שנקראו נשארו: כל אחת בודקת מסלול או זרימה משלה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | `fb345b8ea` | `test/app_report/bloc/app_report_bloc_test.dart:177` — «דיווח ידני תקין נשמר ונשלח, עם שמירת המייל והסתרת מידע אישי» | `AppReportBloc._buildReport` (`lib/app_report/bloc/app_report_bloc.dart:638`–`:639`) — הדיווח שנשלח מחלון הדיווח (`app_report_dialog.dart:81`) מהצעת הדיווח אחרי קריסה (`crash_prompt_dialog.dart:139`) ומשליחת טיוטה שמורה (`report_drafts_section.dart:95`) | השורות `expect(report.diagnostics, isNotNull)` ו-`expect(report.errorLog, isNotNull)` עוברות גם כשהדיווח נשלח עם אבחון ריק או יומן ריק. התוכן ידוע: מה שהאיסוף החזיר (`{'appInfo': 'x'}` ויומן עם `Exception: boom`) | אין — בדיקת ההחרגה באותו קובץ בודקת רק את המקרה ההפוך (`null` כשמבטלים את הצירוף) | חוזקה: האבחון מושווה ל-`{'appInfo': 'x'}` והיומן חייב להכיל `Exception: boom`. מוטציות: אבחון `{}` במקום `form.diagnostics`, או יומן `''` במקום `form.errorLog` — בכל אחת הבדיקה הישנה עוברת והחדשה נכשלת |

## בדיקות
- `test/app_report/` כולה, Flutter 3.50.1 על Linux, בסיס upstream/dev ‏`f742cba60` מול הענף:
  - בסיס: 559 עברו, 0 דולגו, 0 נכשלו.
  - ענף: 559 עברו, 0 דולגו, 0 נכשלו.
- כיסוי (`--coverage` על `test/app_report/`, בסיס מול ענף): זהה — 0 שורות איבדו כיסוי ו-0 נוספו.
- שתי המוטציות בטבלה הורצו בעותק נפרד של הקוד.
- `dart analyze` ו-`dart format --output=none --set-exit-if-changed` על הקובץ: נקי.
- `git diff --stat upstream/dev...HEAD`: רק `test/app_report/bloc/app_report_bloc_test.dart`; אף PR פתוח לא נוגע בו.

<!-- SUITE -->
