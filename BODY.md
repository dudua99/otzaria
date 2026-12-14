## מה השתנה
בקובץ `test/reports/qa_book_pre_close_test.dart` הוסרו 2 בדיקות כפולות (מתוך 4). שאר הקובץ ללא שינוי. נבדקו 21 קבצי בדיקה בתיקייה `test/reports` (142 בדיקות אחרי השינוי).

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 7a9c26a8a | test/reports/qa_book_pre_close_test.dart:107 — QA pre-close persists a new book draft before its debounce fires | `BookReportDraftCubit` ורישום ה-flush ב-`PreCloseRegistry` (lib/reports/bloc/book_report_draft_cubit.dart:47); נפתח בדיאלוג דיווח הספר, נקרא ביציאה מהאפליקציה | אותו נתיב ואותו קלט: עדכון טופס, יציאה לפני שהטיימר מסתיים, קריאת השורה מה-DB. אין הצהרה ייחודית | test/reports/report_draft_pre_close_test.dart:115 — book exit persists partial text before the debounce fires (בודקת את כל הטופס והיעד) | הוסרה — כפילות. מוטציה: הסרת `PreCloseRegistry.register` בקוביט → הבדיקה :115 (וגם :170, :257) נכשלת; מוטציה: ריקון ה-target ב-payload → נכשלות בדיקות ב-link_target_report_dialog_test.dart |
| 2 | 7a9c26a8a | test/reports/qa_book_pre_close_test.dart:187 — QA pre-close exposes disk failure through the existing close registry | אותו קוביט + `PreCloseRegistry.runAll` (ניסיון חוזר אחד) | כשל שמירה ביציאה → `PreCloseFlushFailure` ו-`saveFailed`; הניסיון החוזר (2 ניסיונות) מוגדר ברישום עצמו | test/reports/report_draft_pre_close_test.dart:257 (כשל כתיבה אמיתי ב-SQLite + התאוששות), :235 (בדיקת שני הניסיונות) | הוסרה — כפילות. מוטציה: ביטול `saveFailed: true` בקוביט → :257 נכשלת |

נשארו בקובץ: המתנה לשמירה אוטומטית בתהליך, והמתנה להשלמה מפורשת — לשתיהן שלב ייחודי (קריאה מאוחרת לאחר השלמה / עדכון אחרון בזמן כתיבה).

## בדיקות
- `test/reports` על הענף הבסיסי: 144 עברו, 0 נכשלו, 0 דולגו. על הענף: 142 עברו, 0 נכשלו, 0 דולגו. ההפרש הוא בדיוק שתי הבדיקות שהוסרו.
- כיסוי (`--coverage` על התיקייה): אף שורה ב-lib שהייתה מכוסה בבסיס אינה לא-מכוסה בענף.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקי.
- השתנה רק קובץ אחד תחת test/.

<!-- SUITE -->
