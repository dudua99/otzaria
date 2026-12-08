## מה היה חסר
אחרי עדכון נתוני החיפוש החכם נשאר על הדיסק, ליד סט הוקטורים החדש, גם הסט הקודם (#2467). המנוע שומר את הדור הקודם כגיבוי עד ההתקנה הבאה, ומאז otzaria_search_engine 7.6.0 (שכבר מוצמד ב-dev) הוא מספק `retirePreviousOpenedSemanticGeneration`: פינוי הגיבוי רק אם הסשן של המנוע משרת את הדור החי, כשהשוואת הדור, אימות הבלוקים והפינוי נעשים תחת נעילת הסט. התוכנה מעולם לא קראה לפינוי (`grep -rn retirePrevious lib` ריק ב-dev).

גרסה מצומצמת של #6094 (שנשאר טיוטה ובקונפליקט עם dev), בנויה מחדש על dev הנוכחי, בלי הצמדת git למנוע.

## השינוי
- `SemanticEngineBackend.retirePreviousGeneration(vectorsDir, cancel:)` – מתודה בממשק; `OnnxSemanticEngineAdapter` קורא ל-`retirePreviousOpenedSemanticGeneration` עם token הביטול ומחזיר `retired`, עם מיפוי השגיאות הרגיל. `UnavailableSemanticEngineBackend` מחזיר "לא זמין".
- `SemanticSearchRepository`: התחזוקה ברקע (`_compactIfNeeded` / `_compact`), שכבר מסונכרנת עם התקנה, מחיקת נתונים והעברת ספרייה דרך `_stopCompaction`, מפנה גם את הגיבוי של הדור שהסשן הפתוח משרת:
  - מופעלת אחרי סיום החימום של פתיחה, ובסוף עדכון (כמו היום עבור האיחוד); אחרי איחוד – באותה ריצה.
  - פעם אחת לכל דור בסשן (`_retiredGeneration`); פתיחה חדשה מאפסת.
  - ההחלטה אם מותר לפנות נשארת במנוע: סשן שנפתח מהגיבוי (`recoveredFromPrevious`) או מנוע בלי הסשן – הגיבוי נשמר.
  - `VectorsBusy` או ביטול (התקנה/מחיקה/העברה עצרו אותה) – הדור לא מסומן, ונוסה שוב בעדכון הבא או בפתיחה הבאה; כשל אחר נרשם ביומן בלבד, בלי `_lastFailure` ובלי שינוי בממשק.
  - לא רצה בזמן מחיקת נתונים או העברת ספרייה, ולא בעליית התוכנה (רק מנתיב הפתיחה העצל ומסוף עדכון).
- בלי הגדרה חדשה.

Closes #2467

## בדיקות
- בדיקה חדשה `test/semantic_search/semantic_retire_previous_test.dart` (10 מקרים: פעם אחת לסשן; רק אחרי החימום; פתיחה מהגיבוי – המנוע לא מפנה; סט תפוס – ניסיון חוזר בעדכון הבא; התקנה בודקת מחדש; התקנה מבטלת פינוי ומנסה שוב אחרי כשל; מחיקה/העברה ממתינות לפינוי ומבטלות אותו; מחיקה והתקנה מחדש; כשל אחר נרשם בלבד). על dev: 9 מתוך 10 נכשלים.
- בדיקות מתאם ב-`onnx_semantic_engine_adapter_test.dart` (העברת הנתיב ו-token הביטול, מיפוי `vectorsBusy`).
- `flutter test -j 1 test/semantic_search`: בענף **663 עברו, 1 נכשל**; ב-upstream/dev (3c7da6fac) **651 עברו, 1 נכשל** (ההפרש: 12 הבדיקות החדשות). הכשל זהה בשניהם ונובע מהסביבה: `semantic_models_test` "מחיקה שנכשלה באמצע משאירה את סימן הבעלות" מצפה לכשל הרשאות, והבדיקות רצו כ-root.
- `test/semantic_search/semantic_results_source_test.dart` בדק ש*הקריאה האחרונה* למנוע היא הסימון; עכשיו הפינוי ברקע רץ אחרי הפתיחה, ולכן הבדיקה בודקת את קריאת הסימון עצמה (קומיט נפרד).
- כל הבדיקות (`flutter test -j 1`) בענף: 37,791 עברו, 267 דולגו, 19 נכשלו ב-14 קבצים. כל 14 הקבצים נכשלים גם על upstream/dev באותה סביבה (הרשאות root, רשת וחתימות; למשל `library_update_repository_test`, `app_paths_test`, `plugin_bridge_adapter_test`), ואף אחד מהם לא קשור לחיפוש החכם.
- `dart analyze` על `lib/semantic_search` ו-`test/semantic_search` – אין בעיות. `dart format` נקי בקבצים שנגעתי בהם; `dart tool/ui_lint_cli.dart` – אין הפרות ב-`lib/semantic_search`.
- PR פתוחים: `git merge-tree` מול כל 34 ה-PR הפתוחים – אין קונפליקט חדש ביחס ל-dev.

<!-- SUITE -->
