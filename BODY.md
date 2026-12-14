## מה השתנה
הוסרו שלוש בדיקות כפולות בשני קבצים בתיקייה `test/reports`:
- `test/reports/qa_book_pre_close_test.dart` — 2 מתוך 4 בדיקות הוסרו; נשארו שתי הבדיקות שיש להן שלב ייחודי (המתנה לשמירה אוטומטית שכבר כותבת לדיסק, והמתנה להשלמה מפורשת).
- `test/reports/qa_app_draft_database_test.dart` — בדיקה אחת הוסרה.

לא שונה קוד מחוץ ל-`test/`, ולא הוסרו בדיקות שמסומנות במספר issue.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה (+ הוכחה במוטציה) |
|---|---|---|---|---|---|---|
| 1 | 7a9c26a8a | qa_book_pre_close_test.dart:107 — QA pre-close persists a new book draft before its debounce fires | `BookReportDraftCubit` ורישום השמירה ב-`PreCloseRegistry` (lib/reports/bloc/book_report_draft_cubit.dart:47); משמש את דיאלוג דיווח הטעות בספר, ונקרא ביציאה מהאפליקציה | אותו נתיב ואותו תרחיש: עדכון הטופס, יציאה לפני שהטיימר מסתיים, קריאת השורה מהמסד בלי לסגור את הקוביט. אין בה הצהרה שלא קיימת בבדיקה המקבילה | report_draft_pre_close_test.dart:115 — book exit persists partial text before the debounce fires (משווה את כל הטופס ואת היעד) | הוסרה — כפילות. מוטציה: ביטול `PreCloseRegistry.register` בקוביט → נכשלות report_draft_pre_close_test.dart:115 ועוד 4 בדיקות |
| 2 | 7a9c26a8a | qa_book_pre_close_test.dart:187 — QA pre-close exposes disk failure through the existing close registry | אותו קוביט + `PreCloseRegistry.runAll` | כשל כתיבה ביציאה → `PreCloseFlushFailure` ו-`saveFailed`. הניסיון החוזר (2 ניסיונות) מוגדר באופן כללי ב-`PreCloseRegistry.runAll` (lib/core/pre_close_registry.dart:57), לא בקוביט | report_draft_pre_close_test.dart:257 (כשל כתיבה אמיתי ב-SQLite, כולל התאוששות); מספר הניסיונות נבדק ב-:235 דרך דיווח התוכנה | הוסרה — כפילות. מוטציה: הסרת `saveFailed: true` בקוביט → נכשלת :257 |
| 3 | 27eb67cf3 (+ c52c45eee שהחזיר שינויי עיצוב מקריים; השינוי נטו הוא הסרת 6 שורות) | qa_app_draft_database_test.dart:165 — untouched software form creates no database draft | `AppReportBloc` — שמירת טיוטה רק כשיש תוכן (lib/app_report/bloc/app_report_bloc.dart, `_hasMeaningfulContent`); משמש את דיאלוג דיווח התוכנה | פתיחה וסגירה של טופס ידני ריק עם השירות והמאגר האמיתיים, ובדיקה שהמאגר ריק — אותו נתיב ואותו קלט | crash_report_draft_regression_test.dart:108 — untouched manual form stays empty (בשתי גרסאות); וגם app_report_draft_lifecycle_test.dart:146 | הוסרה — כפילות. מוטציה: `if (!_hasMeaningfulContent(form))` ← `if (false)` → נכשלות שלוש הבדיקות המקבילות |

## בדיקות
- `test/reports`: בסיס 144 עברו, 0 נכשלו, 0 דולגו; ענף 141 עברו, 0 נכשלו, 0 דולגו. ההפרש הוא בדיוק שלוש הבדיקות שהוסרו.
- כל אחת משלוש המוטציות למעלה נתפסת על ידי הבדיקות שנשארו.
- כיסוי: לפי בדיקת המחבר, אף שורה ב-lib שהייתה מכוסה בבסיס לא הפכה ללא מכוסה (ההסרות הן כפילויות של נתיבים שנבדקים במקום אחר).
- `dart analyze` נקי בשני הקבצים. `dart format` נקי ב-qa_book_pre_close_test.dart; ב-qa_app_draft_database_test.dart יש סטייה בעיצוב שקיימת כבר ב-dev, והיא לא נגעה בה.

<!-- SUITE -->
