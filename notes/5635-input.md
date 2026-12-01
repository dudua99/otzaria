# #5635 שדרוג Flutter: 3.50.0 עדיין לא בטוח (קריסה ב־Windows); שלב ביניים ל־3.47.9 ומפת דרכים ל־3.50
filed: 2026-11-20 by Y-PLONI | labels:  | assigned: palmoni5 | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

## תקציר

בדקנו אם אפשר לשדרג מ־Flutter 3.47.7 לגרסה היציבה העדכנית, 3.50.0, שיצאה ב־11.11.2026.

**המסקנה: עדיין לא לשדרג ל־3.50.** בגרסה יש באג פתוח בחומרה הגבוהה ביותר (P0): האפליקציה קורסת ב־Windows תוך שניות. התיקון שלו לא נכנס גם ל־3.50.1.

**מה כן כדאי לעשות כבר עכשיו:** לשדרג ל־3.47.9. הגרסה כוללת את תיקון האבטחה של 3.47.8, אבל לשם כך צריך לבנות מחדש את מנוע ה־Windows המתוקן.

ההמלצות מבוססות על:
- הרצה של הפרויקט על 3.50.0 בתיקייה נפרדת: `pub get` ו־`flutter analyze`. טסטים לא הורצו, כי יש שגיאות קומפילציה.
- מעבר על דף השינויים השוברים, על ה־release notes ועל באגים שדווחו על 3.50.
- השוואה של קוד המקור של Flutter בתגים 3.47.7 ו־3.50.0.

---

## 1. מה חוסם את השדרוג ל־3.50

### 1.1 קריסה ב־Windows בזמן פענוח תמונות ([flutter#196618](https://github.com/flutter/flutter/issues/196618), בחומרה P0, פתוח)

- **מה קורה:** אם תמונה מפוענחת בזמן שהמסך מצייר, האפליקציה קורסת תוך שניות, עם heap corruption או access violation.
  - המקור הוא שינוי בשכבת ANGLE: ה־thread שמצייר וה־thread שמעלה תמונות ניגשים במקביל ל־D3D11.
  - הקריסה קורית ב־debug, ב־profile וב־release.
- **למה זה פוגע בנו ישירות:** pdfrx מעלה כל עמוד PDF בדרך הזו (`ImageDescriptor.raw`). גם `Image.memory`, `Image.file` ו־`toImage` עוברים בה.
  - **כיבוי Impeller לא מונע את הקריסה**, כך שההגדרה שלנו ב־`windows/runner/main.cpp` לא מגינה.
- **מצב התיקון:**
  - התיקון [#196897](https://github.com/flutter/flutter/pull/196897) מוזג ל־master ב־19.11.
  - הבקשה להכניס אותו לגרסה היציבה, [#196991](https://github.com/flutter/flutter/pull/196991), עדיין בבדיקה.
  - הוא **לא נכלל ב־3.50.1**. רשימת התיקונים ל־3.50.1 נסגרה לפני כן (ה־tracker: [#196743](https://github.com/flutter/flutter/issues/196743)), ולכן הוא צפוי ב־3.50.2 לכל המוקדם.
- **באג דומה ללא תיקון:** [flutter#196846](https://github.com/flutter/flutter/issues/196846), קריסה בדרייבר של NVIDIA תוך דקות מההפעלה. לפי המדווח, 3.47.9 תקינה. סביר שזה אותו שורש, אבל זה עוד לא אומת.

### 1.2 צריך לבנות מחדש את מנוע ה־Windows המתוקן

הגרסאות שאנחנו משחררים ל־Windows מחליפות את `flutter_windows.dll` בבנייה מהענף `otzaria-3.47.7` ב־palmoni5/flutter (ה־release הוא [`otzaria-3.47.7-a11y.1`](https://github.com/palmoni5/flutter/releases/tag/otzaria-3.47.7-a11y.1)). הפעולה `.github/actions/patched-flutter-engine` נכשלת בכוונה כשגרסת המנוע של Flutter שונה מזו שה־DLL נבנה עבורה.

ה־fork נושא ארבעה קומיטים, **ואף אחד מהם לא נכלל ב־Flutter הרשמי**, גם לא ב־3.50.0:

| קומיט ב־fork | מה הוא מתקן | PR במעלה הזרם |
|---|---|---|
| `b207278eda` | AccessibilityBridge נשאר שמיש אחרי nested reparenting ([#175041](https://github.com/flutter/flutter/issues/175041)) | [#195448](https://github.com/flutter/flutter/pull/195448), פתוח |
| `2f3076b1ab` | מדידת אורך טקסט בלי המרה ל־UTF-16 ([#196183](https://github.com/flutter/flutter/issues/196183)) | [#196185](https://github.com/flutter/flutter/pull/196185), פתוח |
| `b3667ab814` | `GetVisibleRanges` בזמן ריצה לינארי במקום ריבועי, כדי למנוע את התקיעות ב־UI Automation ([#196183](https://github.com/flutter/flutter/issues/196183)) | [#196185](https://github.com/flutter/flutter/pull/196185), פתוח |
| `78b942eaf6` | קישור מטמון אורך הטקסט להתנהגות של embedded objects ([#196183](https://github.com/flutter/flutter/issues/196183)) | [#196185](https://github.com/flutter/flutter/pull/196185), פתוח |

**לכן כל שדרוג Flutter, גם לגרסת תיקון כמו 3.47.9, מחייב לבנות את המנוע מחדש.** בדקנו את ה־diff של ה־fork (13 קבצים, 895 שורות) מול הקוד של 3.50.0 עם `patch --dry-run`, והוא מוחל בלי קונפליקטים.

גרסאות המנוע שצריך לבנות עבורן:

| Flutter | engine revision |
|---|---|
| 3.47.7 (היום) | `deb287481e3ce9468f3434937ced4240a70539ca` |
| 3.47.9 | `89c39edfdfae2949f6806e4a315c0c08522238b7` |
| 3.50.0 | `371f77202a73e8dff57a8b3bff75bca55c090aee` |

---

## 2. השלב הבא שמוצע: 3.47.9

- **3.47.8:** תיקון אבטחה ([GHSA-frr6-h895-5pxp](https://github.com/dart-lang/sdk/security/advisories/GHSA-frr6-h895-5pxp)).
  - BoringSSL ב־Dart חוסם תעודות ביניים של eMudhra שנפרצו.
  - ב־Android 14 ומעלה, `dart:io` משתמש במאגר תעודות השורש המתעדכן של המערכת.
  - Flutter ממליצים לבנות מחדש איתה אפליקציות Android, ‏Windows ו־Linux.
- **3.47.9:** תיקונים לכלי ה־CLI. הוא גם מוסיף את `ContextMenuButtonKind`, ואין בו שינויים שוברים.

**מה צריך:**
1. @palmoni5 — לבנות את המנוע המתוקן על 3.47.9 (release בשם `otzaria-3.47.9-a11y.1`, ל־x64 ול־arm64).
2. לעדכן את `.github/actions/patched-flutter-engine/action.yml`: ‏`ENGINE_REVISION`, ‏`ENGINE_RELEASE_URL`, ‏`ENGINE_SHA256_X64` ו־`ENGINE_SHA256_ARM64`.
3. להחליף את `3.47.7` ב־`3.47.9` בכ־20 קבצי workflow:
   - `flutter-version`
   - `git clone --branch` ב־`build-and-announce.yml`
   - ה־dart-defines של ה־probes
4. לעדכן מסמכים וכלים:
   - `AGENTS.md`: שם ה־release וה־GUID של קבצי ה־PDB.
   - `docs/design-system/CI_ENFORCEMENT.md`
   - `tool/perf_probe/run_installed_plugin_windows.ps1` ו־`tool/perf_probe/run_installed_plugin_android.py` (בודק `frameworkVersion == "3.47.7"`).

---

## 3. מה יידרש כשנעבור ל־3.50

### 3.1 שגיאות קומפילציה: ה־API של ריבוי החלונות שינה שמות

ה־API הפנימי של windowing שינה שמות ב־[#189363](https://github.com/flutter/flutter/pull/189363) וב־[#189061](https://github.com/flutter/flutter/pull/189061), בלי שם חלופי לשמות הישנים:

| 3.47 | 3.50 |
|---|---|
| `RegularWindowController` | `WindowController` |
| `RegularWindowControllerDelegate` | `WindowControllerDelegate` (‏`onWindowCloseRequested` מקבל עכשיו `WindowController`) |
| `RegularWindow` | `Window` |
| `createRegularWindowController` | `createWindowController` |
| `.sizedToContent` | `.shrinkWrap` |
| — | getter מופשט חדש ב־`BaseWindowController`: ‏`bool get isDestroyed` |

**מקומות לתיקון:**
- `lib/core/windowing/multiview/multiview_flag.dart`: שורות 112, 116, 241, 254, 262
- `test/test_helpers/fake_view_window.dart:15`
- `test/core/windowing/multiview/multi_view_host_test.dart:109`

כאן גם צריך לממש את `isDestroyed`.

**שינוי התנהגות ב־Windows וב־macOS:**
- ב־3.50 ה־controller קורא ל־`notifyListeners()` בזמן ההריסה, **לפני** `onWindowDestroyed`.
- באותו רגע `ViewWindowScope._onWindowChanged` (‏`view_window_scope.dart:87-100`) קורא את `isMinimized` ואת `isActivated`, ו־`markDestroyed` עוד לא נקרא.
- התוצאה: `StateError('Window has been destroyed.')` נרשם כ־FlutterError בכל סגירת חלון. גם `logicalContentSize` (‏`multiview_flag.dart:129`) לא מוגן מזה.
- **התיקון:** לבדוק `_destroyed || _controller.isDestroyed` לפני הקריאות.
- ב־Linux הסדר הפוך, ולכן שם אין בעיה.

**רשימת הבדיקה ב־`docs/multi-window.md`:** סעיפים 1–4 ו־7 עדיין נכונים ב־3.50.0. סעיף 5 נכון, אבל שני קבצי הטסט שלמעלה צריכים תיקון. את סעיף 6 צריך לבדוק בהרצה.
- **הערה שהתיישנה:** ב־3.50 `MaterialApp` כבר לא עוטף ב־`WindowManager`, ו־`showDialog` לא פותח חלון dialog. לכן צריך לעדכן את ההערה ב־`multiview_flag.dart:74-75`.

### 3.2 `package:flutter/material.dart` מסומן deprecated

- ב־3.50 הספריות `material.dart` ו־`cupertino.dart` כולן מסומנות `@Deprecated`, לטובת החבילות [`material_ui`](https://pub.dev/packages/material_ui) ו־`cupertino_ui`. כך גם `GlobalMaterialLocalizations` ו־`GlobalCupertinoLocalizations`.
- **התוצאה אצלנו:** ‏1,504 הודעות `deprecated_member_use`, בכ־1,400 קבצים: ‏445 ב־lib, ‏946 ב־test, והשאר ב־integration_test, ב־tool וב־`packages/otzaria_context_menu`.
  - `flutter analyze` נכשל על הודעות info כברירת מחדל, ולכן ה־job ‏Analyze וה־pre-commit hook ייכשלו מיד.
- **המעבר הוא יותר מהחלפת import.** ב־`material_ui` הטיפוסים הם מחלקות אחרות, וחלק מהתלויות שלנו עדיין על Material הישן: flutter_inappwebview, ‏flutter_quill, ‏flutter_markdown_plus, ‏printing, ‏window_manager, ‏sentry_flutter, ‏flutter_colorpicker, ‏`otzaria_context_menu` ועוד.
  - יש מקומות שבהם אנחנו מעבירים טיפוס Material לתלות כזו:
    - `SpinBox(decoration: InputDecoration(...))`
    - `MarkdownStyleSheet.fromTheme(ThemeData)`
    - ה־`ThemeExtension` של `otzaria_context_menu`
- **באגים פתוחים בכלי המעבר:**
  - `dart fix` מייצר `ambiguous_import` ([#196914](https://github.com/flutter/flutter/issues/196914)).
  - `MaterialUiCompatibilityBridge` שובר routes עם "No MaterialLocalizations found" ([#196915](https://github.com/flutter/flutter/issues/196915)).
  - gen-l10n מייצר קוד deprecated ([#196770](https://github.com/flutter/flutter/issues/196770)).
- **הצעה:** שני PRs נפרדים.
  1. שדרוג ה־SDK. בינתיים להשתיק זמנית את האזהרה: `--no-fatal-infos`, או `deprecated_member_use: ignore` עם תנאי הסרה כתוב.
  2. מעבר ל־`material_ui` יחד עם `otzaria_context_menu` והפורקים.
- **בשלב 2:**
  - לעדכן את `tool/ui_lint/ast_helpers.dart:84`, שמזהה prefix של import רק לפי `package:flutter/`. אחרת קריאות כמו `m.AlertDialog(...)` יחמקו מהכללים.
  - צפוי שינוי ב־goldens, כי `material_ui` 1.11.1 שונה מהקוד שהוקפא ב־Flutter.

### 3.3 כלי בנייה ותלויות

- **Android:**
  - AGP 9.1.1 (‏`android/settings.gradle:26`) בדיוק במינימום של 3.50, ויוצג warning. מומלץ 9.3.1.
  - Gradle 9.5.0, ‏KGP 2.4.21 ו־Java 17 תקינים.
- **Android ב־3.50.0:** ‏`applicationIdSuffix` ב־buildType גורם לכשל configure כשיש פלאגינים ([#196412](https://github.com/flutter/flutter/issues/196412), [#196696](https://github.com/flutter/flutter/issues/196696)).
  - אצלנו זה פוגע ב־installed-probe (‏`applicationIdSuffix ".installedprobe"`).
  - תוקן ב־3.50.1.
- **pubspec.lock:** ‏flutter_test של 3.50 נועל `test_api 0.7.14`, ולכן `pub get` מעלה את `test` ל־1.32.0. צריך להעלות גם את `test: ^1.32.0` ב־`pubspec.yaml`, אחרת ה־Lockfile Guard ייכשל.
- **iOS ו־macOS:** אין שינוי בדרישות.
- **Windows ו־Linux:** אין שינוי ב־CMake או ב־Visual Studio.
  - ב־Windows המנוע עובר ל־OpenGL ES 3 דרך ANGLE כשזה נתמך ([#191516](https://github.com/flutter/flutter/pull/191516)). כדאי לבדוק על מכונות חלשות ועל VM.

### 3.4 שינויי התנהגות לבדיקה

- **מקף רך (U+00AD) מוצג עכשיו כמקף בשבירת שורה** ([מסמך השינוי](https://docs.flutter.dev/release/breaking-changes/soft-hyphen-rendering)).
  - יש באג ידוע שבו המקף מוצג גם בלי שבירה ([#195210](https://github.com/flutter/flutter/issues/195210), לא יתוקן ב־3.50).
  - בספרייה נמצאו כ־90 קבצי מקור עם התו, רובם מ־BeitAharonVeYisrael.
  - כדאי להסיר את התו בעיבוד הטקסט, או להשתמש ב־`hyphens: Hyphens.hidden`.
- **Escape סוגר tooltip פתוח ונבלע** ([#193192](https://github.com/flutter/flutter/pull/193192)). למשל, סגירת דיאלוג כשמוצג tooltip תדרוש לחיצה שנייה.
- **WidgetSpan בטקסט RTL מסודר עכשיו בסדר החזותי הנכון** ([מסמך השינוי](https://docs.flutter.dev/release/breaking-changes/widgetspan-rtl-bidi-order)). העקיפות שלנו לא נשברות, כי הן לא משתמשות ב־WidgetSpan. אפשר יהיה לפשט אותן.
- **Linux Wayland:** האפליקציה עלולה לקפוא בהפעלה כשיש אנימציה מהפריים הראשון ([#196529](https://github.com/flutter/flutter/issues/196529)). העקיפה: `GDK_BACKEND=x11`.
- **Impeller GLES** (Linux, ו־Android כשהוא נופל ל־GLES): גרדיאנטים רחבים "קופצים" לצבע הסופי ([#196865](https://github.com/flutter/flutter/issues/196865)). זה קוסמטי.
- **Android Vulkan:** ‏`toImage` ואחריו `toByteData` מחזיר לפעמים תמונה ריקה ([#196627](https://github.com/flutter/flutter/issues/196627)). רלוונטי לשיתוף עמוד במובייל.

### 3.5 מה יתאפשר אחרי השדרוג

- **הסרת שתי עקיפות שהתיקון שלהן נכנס ל־3.50.0** (אומת מול התג):
  - **ההריסה הנדחית של חלונות ב־Linux** ([#192873](https://github.com/flutter/flutter/issues/192873), תוקן ב־[#193268](https://github.com/flutter/flutter/pull/193268)):
    - `_defersDestroy`, ‏`onRetire` ו־`_destroyAfterFrames` ב־`multiview_flag.dart`
    - `view_window_registry.dart` ו־`view_window_opener.dart:408`
    - `test/core/windowing/multiview/view_window_deferred_destroy_test.dart`
  - **`windows/runner/phantom_mouse_button_filter.{h,cpp}`** ([#190029](https://github.com/flutter/flutter/pull/190029)).
    - הפילטר שלנו רחב יותר מהתיקון במעלה הזרם, ולכן כדאי לבדוק מגע על מכשיר אמיתי לפני ההסרה.
    - את `comctl32` ב־CMake צריך להשאיר, כי `shift_key_normalizer.cpp` משתמש בו.
- **לא להסיר:** הסתרת החלון הראשי (view 0 עדיין לא ניתן להריסה), ‏`hasRealPlatformDispatcher`, ‏`MultiViewSupport.swift`.
- **pdfrx 3.x** דורש Flutter 3.50.
- **Dart 3.14** מתקן קריסת AOT ב־x64 ([dart-lang/sdk#64887](https://github.com/dart-lang/sdk/issues/64887)). הקריסה קיימת ב־Dart 3.13 שלנו, ולא יהיה לה backport.

---

## 4. מתי לשדרג ל־3.50

אחרי שכל התנאים האלה מתקיימים:
- [ ] יצאה גרסת 3.50.x עם התיקון ל־[#196618](https://github.com/flutter/flutter/issues/196618) (‏CP ‏[#196991](https://github.com/flutter/flutter/pull/196991)).
- [ ] יש תשובה ל־[#196846](https://github.com/flutter/flutter/issues/196846) (‏NVIDIA).
- [ ] המנוע המתוקן נבנה על אותה גרסה.
- [ ] הוחלט איך מטפלים ב־deprecation של `material.dart` בשלב הראשון.

## משימות

- [ ] לבנות את המנוע המתוקן על 3.47.9 (`89c39edf…`), עם ארבעת הקומיטים מהטבלה.
- [ ] לשדרג ל־3.47.9 (סעיף 2).
- [ ] לעקוב אחרי 3.50.2, ואחר כך לבנות את המנוע על אותה גרסה.
- [ ] PR לשדרוג ל־3.50 (סעיפים 3.1, 3.3, 3.5, והשתקה זמנית של 3.2).
- [ ] PR נפרד למעבר ל־`material_ui` (סעיף 3.2).
- [ ] לטפל במקף הרך בטקסט הספרים (סעיף 3.4).

## Comments
**Y-PLONI** 2026-11-20T09:03:
https://github.com/flutter/flutter/issues/196846#issuecomment-7033720655

**yom-chadash** 2026-11-28T18:52:
### עדכון הבדיקה מול המצב הנוכחי — 3.47.9 בוצע, והמעבר ל־3.50 עדיין דורש טיפול נפרד

בדקתי את ה־HEAD הנוכחי (`48c441b`) ואת העדכונים במעלה הזרם. כמה מהתנאים שבגוף ה־issue כבר השתנו:

| נושא | המצב שאומת |
| --- | --- |
| שדרוג ל־3.47.9 | [PR #6113](https://github.com/Otzaria/otzaria/pull/6113) מוזג ב־27.11; ה־workflows וה־probes משתמשים בגרסה זו. [מניפסט מנועי Windows](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/.github/otzaria-engine/releases.json#L1-L49) מוצמד ל־`89c39edf…`, עם ארטיפקטים ו־SHA-256 ל־x64 ול־arm64. |
| pdfrx | [PR #6126](https://github.com/Otzaria/otzaria/pull/6126) כבר מוזג. ארבע החבילות מוצמדות יחד ל־fork `0ec79a92…`, המאפשר pdfrx 3.2.0 על 3.47.9; [החזרה ל־pub נשארה מותנית במעבר ובאימות Windows](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/pubspec.yaml#L181-L203). |
| ההגנה על D3D11 | [Flutter PR #196991](https://github.com/flutter/flutter/pull/196991) מוזג ב־24.11. הקוד מפעיל `ID3D10Multithread::SetMultithreadProtected(TRUE)` על ה־immediate context המשותף. ההמתנה למיזוג ה־CP כבר אינה תנאי פתוח. |
| דיווח NVIDIA | [המדווח אישר](https://github.com/flutter/flutter/issues/196846#issuecomment-7033720655) שקומיט התיקון ב־master פתר אצלו את הקריסה. זו עדות על המחשב והתרחיש שלו, ולא בדיקת אוצריא או כל כרטיסי NVIDIA. |
| הסיכון שנותר ב־ANGLE | [Flutter #197238](https://github.com/flutter/flutter/issues/197238) עדיין מפריד במפורש בין הגנת D3D לבין מצב משותף בתוך ANGLE. תיקון ה־CP אינו מסנכרן את כל מצב ANGLE. זהו מעקב ההמשך הרלוונטי, אף שה־issue המקורי #196618 נסגר. |

**מיזוג של CP אינו אישור שגרסת SDK מסוימת בטוחה עבור אוצריא.** יש לבדוק את תג ה־SDK ואת `engineRevision` של הארטיפקט שבאמת יופץ, ואת תרחישי PDF/תמונות המקבילים. לא הצלחתי לקבל כאן את מניפסט חבילות ה־stable, ולכן איני קובע שהפצה מסוימת של 3.50.x כבר כוללת את התיקון.

### כשל התאימות של החלונות עדיין נמצא במסלול הנוכחי

מעבר לשינוי השמות ב־API, בדקתי את סדר ההריסה מול קוד Flutter **3.50.0**. ב־[`WindowControllerWin32`](https://github.com/flutter/flutter/blob/3.50.0/packages/flutter/lib/src/widgets/_window_win32.dart#L549-L556) הבקר מסמן `_destroyed=true`, מודיע למאזינים, ורק אחר כך קורא ל־delegate. באוצריא [`_onWindowChanged`](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/core/windowing/multiview/view_window_scope.dart#L88-L100) קורא באותו שלב את `handle.isMinimized` ו־`handle.isActivated`; [העוטף](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/core/windowing/multiview/multiview_flag.dart#L126-L172) בודק רק את הדגל המקומי, המתעדכן מאוחר יותר ב־[`_detach`](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/core/windowing/multiview/view_window_registry.dart#L204-L215).

הרצתי fixture ב־Dart עם גופי ה־getters וה־guard המקוריים, ועם סדר האירועים הזה. שתי הקריאות זורקות `Window has been destroyed.` כאשר הבקר כבר נהרס וה־delegate טרם עדכן את העוטף. בקרת חלון חי ובקרה לאחר עדכון ה־delegate עברו. בדיקה מוצעת של דגל ההריסה של הבקר מונעת את שתי הקריאות. הקריאות לפלטפורמה הוחלפו במתאמים; **זו בדיקת חוזה החיים, לא פתיחה וסגירה של חלון Windows על SDK 3.50**.

**טיפול נכון במעבר:** לעדכן יחד את שמות ה־API, את ה־stubs ואת חוזה ההריסה של העוטף. על כל גישה לבקר שכבר נהרס להסתמך גם על `controller.isDestroyed`, כולל גאומטריה ופעולות, ולא להמתין רק ל־delegate. יש לבדוק סגירה יזומה וסגירת מערכת, מאזיני שינוי, שמירת גאומטריה והריסה חוזרת. אין צורך להחיל באוצריא מעקף ל־D3D מתוך Dart; זהו תיקון של המנוע, שחייב להיות תואם לגרסתו.

### יתר סעיפי המעבר

השינוי ב־Material אינו חסם ריצה שנצפה על 3.47.9: הוא חלק ממעבר התלויות. אימתתי שהספרייה [מסומנת deprecated בתג 3.50.0](https://github.com/flutter/flutter/blob/3.50.0/packages/flutter/lib/material.dart#L17-L21), וש־[#196914](https://github.com/flutter/flutter/issues/196914) ו־[#196915](https://github.com/flutter/flutter/issues/196915) עדיין פתוחים. לכן החלפת imports אוטומטית בלבד אינה משלימה את המעבר; יש לבחון יחד את הטיפוסים המועברים לתלויות ואת ה־routes. אין כאן אישור לספירת 1,504 ההודעות על ה־HEAD הנוכחי, משום ש־analyze על 3.50 לא הורץ מחדש.

שאר הדוגמאות בגוף ה־issue — build type של Android, מקף רך, Wayland, גרדיאנטים וקריאת תמונה ב־Vulkan — הן בדיקות ממוקדות לגרסת היעד ולפלטפורמה המתאימה. רעננתי את מעקבי המקור; סגירת issue במעלה הזרם אינה לבדה הוכחה שהתיקון נמצא בגרסת היעד. בפרט [דיווח קריאת התמונה ב־Vulkan](https://github.com/flutter/flutter/issues/196627) עדיין פתוח. אין להסיק מהן שכשל זה משתחזר כיום באוצריא על 3.47.9, ואין להסיר מעקפים קיימים לפני אימות על המנוע המוצמד.

**רגרסיה וקבלת השדרוג:** בנייה ו־analyze עם ה־lockfile של גרסת היעד; חלונות ו־UI Automation; פתיחה/גלילה/סגירה של PDF תוך פענוח תמונות; טקסט עברי עם U+00AD ו־WidgetSpan; Android installed-probe ושיתוף תמונה; Linux לפי backend; ובדיקות release/AOT עבור [מקרה הקומפיילר שצוין](https://github.com/dart-lang/sdk/issues/64887). זו רשימת בדיקות ממוקדת לסיכונים שתועדו, ולא טענה שבדיקות אלה הורצו כאן.

**רמת הוכחה:** מצב PRs ו־issues, ה־pins הנוכחיים וקוד המקור אומתו; בדיקת חוזה החיים המבודדת הורצה. לא נבנתה כאן אוצריא עם 3.50, לא נבדק GPU של Windows, ולא נבדקו מחדש ריצות ה־CI שעליהן דיווחו בעלי ה־PRs. שלב 3.47.9 שבמשימה כבר הושלם; יתר המשימה נשאר מעבר נפרד ולא באג ששוחזר בגרסה הנוכחית.

<!-- otzaria-issue-audit:2026-11-28:5635 -->

