## מה חסר
ב-#4490 נשארו שלושה פריטי כיסוי אחרי הביקורת של yom-chadash (28.11). PR #6666 (מוזג 4.12) סגר את פריט 1. בשניים האחרים חסרו בדיקות:
- **רענון ידני מהמסכים.** כפתורי הרענון במסך הספרייה ובהגדרות הספרייה עוברים דרך `NavigationBloc.refreshLibrary`, ולא דרך `LibraryRuntimeRefreshService`. ב-0310ba16a (#6666) נוסף לשם טיפול בשחרור שנדחה: הודעה, ובלי בדיקת ספרייה. אף בדיקה לא כיסתה את הטיפול הזה.
- **FindRef אמיתי בזמן כתיבה.** הבדיקות של רענון שנכשל אחרי שמירת דלתא משתמשות בחריגה מבוקרת (`_ThrowingRefreshService`, ו-`refreshError` ב-BLoC). אף בדיקה לא הריצה worker אמיתי של FindRef באמצע חיפוש בזמן החלפת הספרייה.

אין שינוי בקוד המוצר. נוספו בדיקות בלבד.

## הבדיקות שנוספו
- `test/navigation/navigation_bloc_test.dart`: "רענון שנדחה מציג הודעה ברורה ומאפשר ניסיון חוזר".
  - ה-repository זורק `LibraryDbNotReleased`. הבדיקה מוודאת שמוצגת ההודעה `libraryRefreshDbBusy` ושבדיקת הספרייה לא רצה.
  - אחר כך ניסיון חוזר מצליח, ו-`CheckLibrary` רץ.
  - בלי הטיפול של 0310ba16a הבדיקה נכשלת: החריגה לא מטופלת.
- `test/library_update/library_runtime_refresh_service_test.dart`: "חיפוש FindRef שרץ בזמן החלפת הספרייה משחרר את המסד לפני הכתיבה ומתבטל".
  - worker אמיתי של FindRef באמצע אצוות תוכן עניינים, וכתיבה דרך `LibraryAccessGate`.
  - בתוך גוף הכתיבה ל-FindRef אין חיבור.
  - האצווה מתבטלת (`FindRefQueryCancelled`) ולא ממשיכה על המסד שהוחלף.
  - אחרי הרענון FindRef קורא את המסד החדש.
  - כשמסירים את ההשהיה של FindRef מ-`closeForExternalWrite`, הבדיקה נכשלת.

## מפת הכיסוי של #4490 ב-dev
| פריט | בדיקה |
|---|---|
| 1. שינוי נוסף וקריאה אחרי שליחת `lifecycleState`, ‏`mustClose`, ‏teardown באותו חלון | `db_read_worker_test.dart:1133`, `:1165`, `:1195` (מ-#6666) |
| 2. רענון ואיפוס תחת עומס | איפוס: `db_read_worker_test.dart:1261` (#6666). רענון אחרי עדכון: `library_runtime_refresh_service_test.dart:356`. רענון ידני מהמסכים: **חדש**, `navigation_bloc_test.dart:134` |
| 3. דלתא נשמרה והרענון נכשל | הודעת "העדכון נשמר": `library_update_bloc_test.dart:709`, ו-`library_update_repository_test.dart:745`. FindRef אמיתי בזמן הכתיבה: **חדש**, `library_runtime_refresh_service_test.dart:298` |

לא נבדק: המקרה שבו FindRef מסרב לשחרר. כדי לבדוק אותו, צעד בודד של FindRef צריך להימשך יותר מ-10 שניות (`_lifecycleCommandTimeout`, קבוע). זה לא קורה בפועל, כי ההשהיה נענית בין ספר לספר. הרענון עצמו (`resetLibraryRuntimeState`) לא ממתין ל-FindRef, ולכן FindRef פתוח לא מכשיל אותו.

Refs #4490

## בדיקות
- `flutter test -j 1` על `navigation_bloc_test`, `library_runtime_refresh_service_test`, `db_read_worker_test`, `library_update_bloc_test`, `app_runtime_reset_test`, `find_ref_toc_batch_worker_test`, `navigation_repository_test` ו-`library_replace_worker_busy_test`:
  - בענף: 217 עברו, נכשלה 1.
  - ב-dev: 215 עברו, נכשלה 1.
  - ההפרש הוא שתי הבדיקות החדשות.
  - הכישלון זהה בשניהם: `navigation_repository_test` "מסד שאינו קריא", שנכשל בסביבה שרצה כ-root. אין לו קשר לשינוי.
- הבדיקה של FindRef רצה 5 פעמים ברצף, ועברה בכל הפעמים.
- `dart analyze` ו-`dart format` נקיים. `ui_lint` לא השתנה: 86, כי lib לא שונה.
<!-- SUITE -->
