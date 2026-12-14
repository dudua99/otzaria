## מה השתנה
בקובץ `test/reports/qa_book_pre_close_test.dart` הוסרו 2 בדיקות כפולות (מתוך 4), ובקובץ `test/reports/qa_app_draft_database_test.dart` נוספה הסרה של בדיקה כפולה אחת. שאר הקבצים ללא שינוי. נבדקו 21 קבצי בדיקה בתיקייה `test/reports` (141 בדיקות אחרי השינוי).

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 7a9c26a8a | test/reports/qa_book_pre_close_test.dart:107 — QA pre-close persists a new book draft before its debounce fires | `BookReportDraftCubit` ורישום ה-flush ב-`PreCloseRegistry` (lib/reports/bloc/book_report_draft_cubit.dart:47); נפתח בדיאלוג דיווח הספר, נקרא ביציאה מהאפליקציה | אותו נתיב ואותו קלט: עדכון טופס, יציאה לפני שהטיימר מסתיים, קריאת השורה מה-DB. אין הצהרה ייחודית | test/reports/report_draft_pre_close_test.dart:115 — book exit persists partial text before the debounce fires (בודקת את כל הטופס והיעד) | הוסרה — כפילות. מוטציה: הסרת `PreCloseRegistry.register` בקוביט → הבדיקה :115 (וגם :170, :257) נכשלת; מוטציה: ריקון ה-target ב-payload → נכשלות בדיקות ב-link_target_report_dialog_test.dart |
| 2 | 7a9c26a8a | test/reports/qa_book_pre_close_test.dart:187 — QA pre-close exposes disk failure through the existing close registry | אותו קוביט + `PreCloseRegistry.runAll` (ניסיון חוזר אחד) | כשל שמירה ביציאה → `PreCloseFlushFailure` ו-`saveFailed`; הניסיון החוזר (2 ניסיונות) מוגדר ברישום עצמו | test/reports/report_draft_pre_close_test.dart:257 (כשל כתיבה אמיתי ב-SQLite + התאוששות), :235 (בדיקת שני הניסיונות) | הוסרה — כפילות. מוטציה: ביטול `saveFailed: true` בקוביט → :257 נכשלת |
| 3 | 27eb67c (והמשכו בקומיט שביטל שינויי עיצוב) | test/reports/qa_app_draft_database_test.dart:165 — untouched software form creates no database draft | `AppReportBloc` — שמירת טיוטה בסגירה רק כשיש תוכן (lib/app_report/bloc/app_report_bloc.dart:185, `_hasMeaningfulContent`); נפתח בדיאלוג דיווח התוכנה | פתיחה וסגירה של טופס ידני ריק עם השירות והמאגר האמיתיים, ובדיקה שהמאגר ריק — אותו נתיב ואותו קלט | test/reports/crash_report_draft_regression_test.dart:108 — untouched manual form stays empty (save=false); וגם test/reports/app_report_draft_lifecycle_test.dart:146 | הוסרה — כפילות. מוטציה: החלפת `if (!_hasMeaningfulContent(form))` ב-`if (false)` → נכשלות הבדיקות crash_report_draft_regression:108 (שתי הגרסאות) ו-app_report_draft_lifecycle:146 |

נשארו בקובץ: המתנה לשמירה אוטומטית בתהליך, והמתנה להשלמה מפורשת — לשתיהן שלב ייחודי (קריאה מאוחרת לאחר השלמה / עדכון אחרון בזמן כתיבה).

## בדיקות
- `test/reports` על הענף הבסיסי: 144 עברו, 0 נכשלו, 0 דולגו. על הענף: 141 עברו, 0 נכשלו, 0 דולגו. ההפרש הוא בדיוק שלוש הבדיקות שהוסרו.
- כיסוי (`--coverage` על התיקייה): אף שורה ב-lib שהייתה מכוסה בבסיס אינה לא-מכוסה בענף.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקי.
- השתנה רק קובץ אחד תחת test/.

<!-- SUITE -->
