# #8514: פענוח 18 הפריימים של app.so בלי קובץ הסמלים של ה-CI

## 1. הקוד המדויק של הבנייה
ה-commit `4c3b02908cee` לא נמצא בענפים, אבל דף ה-commit ב-github.com של המזלג נותן את ה-sha המלא, ואפשר להביא אותו לפי sha:
`4c3b02908ceef3bd30d33ee77da4ca017cd4fee4` — "Sync official Otzaria dev at 5d32e38bf254485f1ab2195203e0e97f8f275f2f" (בוט, 27.12.2026).
`git fetch origin 4c3b02908ceef3bd30d33ee77da4ca017cd4fee4` עובד.

## 2. בנייה מחדש של ה-AOT מאותו מקור
Flutter 3.50.1 (כמו ב-CI), `flutter pub get` לפי ה-lock של ה-commit, ואז בדיוק שני שלבי ה-AOT של `flutter build windows --release`:
1. kernel: `frontend_server_aot.dart.snapshot --sdk-root flutter_patched_sdk_product --target=flutter --aot --tfa --target-os windows -Ddart.vm.product=true -DOTZARIA_BUILD_COMMIT=4c3b02908cee` עם ה-plugin registrant (`--source .dart_tool/flutter_build/dart_plugin_registrant.dart`).
2. `gen_snapshot --deterministic --snapshot_kind=app-aot-elf --elf=app.so --strip --save-debugging-info=app.debug app.dill`.
ה-gen_snapshot הוא של linux-x64 (אין gen_snapshot של Windows שרץ כאן), ולכן הכתובות המוחלטות זזות מעט (מחסניות ה-FFI וה-stubs שונים), אבל גוף של פונקציית Dart טהורה זהה, ולכן **המרחק בין כתובות חזרה** של קורא ונקרא נשמר.

## 3. עוגנים (בדיקה שהשיטה נכונה)
| דוח | הבנייה שלי | מה |
|---|---|---|
| 0x13bfdca / 0x13bfe04 / 0x13bff4a | `_startMicrotaskLoop` (trampoline) → `_startMicrotaskLoop` → `_microtaskLoop` | לולאת ה-microtasks; אותו מרחק פנימי |
| 0x2d0b99e / 0x2d0bc4e | `stub InvokeDartCode` / `stub CallBootstrapNative` | הפרש 0x2b0 בדוח, 0x2a8 אצלי |
| 0x13fc0fa | `_RegExp._ExecuteMatch` | הפונקציה הנייטיבית שה-stub קורא לה |
| 0x2cf9334 | `_RegExp.firstMatch` | הפונקציה היחידה באזור שקוראת ל-`_ExecuteMatch` (הסטה ‎+0x40c0, כמו של ה-stubs) |
| 0x2cfb9ab | אשכול `_SuspendState` (ה-callback של `await`) | חידוש פונקציה אסינכרונית |

## 4. הפריימים של האפליקציה: לפי מרווחי כתובות החזרה
מהדיסאסמבלי של `app.so` שבניתי בניתי את גרף הקריאות הישירות (622,301 קריאות). חיפוש של שרשרת שבה A קוראת ל-`firstMatch`, B קוראת ל-A, C ל-B ו-D ל-C, עם
`ret(A) − ret(B) = 0x15077c0 − 0x15076b4 = 0x10c` ו-`ret(C) − ret(D) = 0x1fb7b3b − 0x1fb77d5 = 0x366` מהדוח:
- זוג A/B עם 0x10c: **`DateTime.parse` ← `DateTime.tryParse`** (התאמה יחידה מבין 141 הקוראים של `firstMatch`).
- מבין כל הקוראים של `DateTime.tryParse` ושל הקוראים שלהם, זוג C/D עם 0x366 בדיוק: **`PluginCalendarAdapter._fromPluginPayload` ← `PluginCalendarAdapter._load`** (יחיד).

המחסנית המלאה, מלמעלה:
```
CallBootstrapNative (stub) → _RegExp._ExecuteMatch → _RegExp.firstMatch → DateTime.parse → DateTime.tryParse
→ PluginCalendarAdapter._fromPluginPayload → PluginCalendarAdapter._load (חידוש אחרי await) → _SuspendState (then)
→ _Future._propagateToListeners … → _microtaskLoop → _startMicrotaskLoop → InvokeDartCode
```
וזה מתאים להקשר בדוח: `tab=plugin`.

## 5. מה עדיין לא מוכח
הפענוח לא נעשה עם קובץ הסמלים של הבנייה עצמה (artifact של ה-CI, חסום מכאן). שתי התאמות מרווח בלתי תלויות שכל אחת מהן יחידה, יחד עם העוגנים, הן ראיה חזקה, לא הוכחה. האימות הסופי: `llvm-symbolizer --obj=otzaria-dart-symbols-windows-x64.debug 0x15077bf 0x15076b3 0x1fb7b3a 0x1fb77d4` צריך להחזיר `DateTime.parse`, `DateTime.tryParse`, `PluginCalendarAdapter._fromPluginPayload`, `PluginCalendarAdapter._load`.

הסקריפטים: `wip/fix-regex8514` (`chain.py`, `chain2.py`).
