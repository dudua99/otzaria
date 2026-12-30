# #8514 — תקיעה של 33 שניות (0.9.99+99900, ci-52081562296): פענוח המחסנית

לא נפתח PR ואין תיקון: אין שחזור, ושמות פונקציות ה-Dart חסרים. מה שנבדק ומה שהוכח:

## 1. איזה מנוע: native.2 (התאמה מדויקת)
הורדתי את `flutter_windows-windows-x64-release.zip` משני השחרורים של palmoni5/flutter:

| שחרור | PDB GUID / age |
|---|---|
| otzaria-3.50.1-native.1 | `0FA329D3-53E8-4D76-9C7C-EB9A46743AF7` / 1 |
| **otzaria-3.50.1-native.2** | **`566DEC81-E1AB-4280-938F-A1AD25DEF69E` / 1** = ה-PDB שבדוח |

כלומר הבנייה של המדווח רצה על המנוע של dev (native.2, עם תיקוני הנגישות של #8100).

## 2. פריימי flutter_windows.dll מפוענחים
`llvm-symbolizer --obj=flutter_windows.dll` (ImageBase 0x180000000, כתובת חזרה פחות 1), מלמעלה למטה:

| היסט | פונקציה | מקור |
|---|---|---|
| +0x902d87 | `dart::RawMatch` (inlined ב-`IrregexpInterpreter::MatchInternal`) | vm/regexp/regexp-interpreter.cc:1060 / 1189 |
| +0x9025bc | `IrregexpInterpreter::Match` | regexp-interpreter.cc:1153 |
| +0x9048e7 | `IrregexpInterpreter::MatchForCallFromRuntime` | regexp-interpreter.cc:1262 |
| +0x916634 | `RegExpStatics::Interpret` | vm/regexp/regexp.cc:515 |
| +0x7f6844 | `dart::ExecuteMatch` | lib/regexp.cc:160 |
| +0x7f4e22 | `BootstrapNatives::DN_RegExp_ExecuteMatch` | lib/regexp.cc:164 |
| +0x841eb5 | `NativeEntry::BootstrapNativeCallWrapper` | vm/native_entry.cc:150 |
| app.so × 18 | קוד Dart של האפליקציה (לא מפוענח) | |
| +0x81f3ad | `DartEntry::InvokeFunction` | vm/dart_entry.cc:173 |
| +0x81faff / +0x81ff9f | `DartEntry::InvokeCallable` / `InvokeClosure` | dart_entry.cc:308 / 333 |
| +0xde5430 | `Dart_InvokeClosure` | vm/dart_api_impl.cc:4787 |
| +0x74f6ba | `tonic::DartMicrotaskQueue::RunMicrotasks` | tonic/dart_microtask_queue.cc:77 |
| +0x72b313 | `RuntimeController::FlushMicrotaskQueue` | runtime/runtime_controller.h:685 |
| +0xe1ee8 | `EmbedderEngine::RunTask` | embedder_engine.cc:299 |
| +0xd7307 | `FlutterEngineRunTask` | embedder.cc:3397 |
| +0x1b937 | lambda ב-`FlutterWindowsEngine` (task runner) | flutter_windows_engine.cc:175 |
| +0x33e36 / +0x35e05 / +0x35f1b | `TaskRunner::ProcessTasks` / `TaskRunnerWindow::ProcessTasks` / `HandleMessage` | task_runner.cc:57, task_runner_window.cc:181/222 |

**מסקנה מוכחת:** ה-thread הראשי היה בתוך התאמה של `RegExp` של Dart (מפרש ה-bytecode של irregexp), שנקראה מתוך microtask (המשך של `await` / `Future.then` / `scheduleMicrotask`) על ה-isolate הראשי.
- **לא** נגישות: אין אף פריים של `ax_*` / UIA / `GetVisibleRanges` (ההשערה של הטריאז' האוטומטי נשללת לדגימה הזאת).
- **לא** GC: אין פריים של marker / sweeper / scavenger; הראש הוא `RawMatch`.
- 18 הפריימים של app.so ביניהם הם הקוד שלנו שהריץ את הביטוי, ורק הם יכולים לומר איזה ביטוי ועל איזה טקסט.
- 63ms CPU מתוך 250ms ו-21,121 page faults אינם סותרים: לולאת התאמה היא עבודת CPU טהורה, ואחרי 13.7 שעות של אפליקציה שקטה חלק מהזמן הלך כנראה על החזרת דפים מהדיסק. זו הערה, לא הוכחה.

## 3. למה שמות ה-Dart חסרים
- build-id `f436e35de38069fdc956b7648b907371`, commit `4c3b02908cee`: ה-commit אינו בשום ענף של Otzaria/otzaria (52 ענפים), בראשי ה-PR ‏83xx–85xx, ובשום ענף קוד של dudua99/otzaria (377 ענפים). גרסת 0.9.99+99900 אינה בשום pubspec של הענפים האלה.
- הוורקפלו מעלה את סמלי ה-Dart כנכס של release רק כשיש release; בריצה בלי release הם רק artifact בשם `otzaria-dart-symbols-x64` (build-and-announce.yml:1043), שזמין רק דרך ה-API (חסום בענן).
- בדקתי את שיטת הפענוח על הסמלים של 0.9.98.3+809 (נכס release): הקובץ הוא ELF עם DWARF, `.text` ב-0x1040000, וההיסטים של app.so מתפענחים ישירות ב-`llvm-symbolizer --obj=<debug> <היסט-1>` (שם פונקציה + קובץ:שורה). ההיסטים של #8514 נמצאים בטווח הזה. עם הסמלים של build-id שבדוח זו פקודה אחת (VERDICT שורה 2).

## 4. מה לא נעשה, ולמה
- לא בניתי מחדש: ה-commit לא נמצא, ובנייה של commit אחר נותנת היסטים אחרים (ההוראה: לא לנחש שמות).
- לא תיקנתי "ביטוי חשוד": סרקתי את lib/ לביטויים עם כמתים מקוננים (18 מועמדים, למשל `^===\s+(.*?)\s+(\S+)\s+===\s*$` של errors.txt), אבל מי שמפענח את errors.txt רץ ב-`Isolate.run` ולא ב-isolate הראשי, ואף אחד מהמועמדים לא הוכח קשור. בלי הפענוח זה ניחוש.
- הקשר הדוח (`tab=plugin`, `busy=libraryUpdate`, שתי הורדות עדכון שפג זמנן 30 שניות קודם) מצביע איפה לחפש אחרי הפענוח, לא יותר.

## 5. מה ישלים את זה
1. להוריד את ה-artifact `otzaria-dart-symbols-x64` של הריצה 52081562296 (אם עוד לא פג תוקפו) ולהריץ את הפקודה שבשורה 2 של VERDICT.md. השם העליון אחרי `_ExecuteMatch` ייתן את הביטוי; השמות שמתחתיו ייתנו מי קרא לו.
2. אחרי זה: לשחזר עם הטקסט שהגיע לשם (מספרים בלבד: אורך, סוג תווים), בדיקה שנכשלת לפני ועוברת אחרי, ותיקון בביטוי או העברה ל-isolate.
3. לעתיד (לא שינוי באפליקציה): לשמור את סמלי ה-Dart של כל בנייה של CI שמגיעה למשתמשים במקום שהטריאז' קורא לפי build-id, ולא רק בשחרור. רשומת התקיעה עצמה כבר מספיקה (build-id + היסטים); אין שורה זולה מחוץ ל-UI thread שתוסיף כאן מידע (ה-watcher לא יכול לקרוא אובייקטי Dart בזמן התקיעה).
