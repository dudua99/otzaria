## מה היה שבור
בהתקנה חדשה (הפעלה ראשונה, אין גבולות חלון שמורים) החלון הראשי נפתח תמיד בגודל 1280x720 לוגי ואז ממורכז.
במסך קטן או עם קנה מידה גבוה, למשל מחשב נייד 1366x768 ב-125%, שטח העבודה הוא כ-1092x582 לוגי. החלון גדול ממנו.
המירכוז מחשב `top = workTop + (workHeight − 720) / 2`, וזה יוצא שלילי. ב-Windows המירכוז נעשה בקוד הנייטיבי `CenterWindowOnCursorMonitor`, ובשאר המערכות ב-`center()` של window_manager. החלון נפתח "כמעט על כל המסך", ופס הכותרת עם הכפתורים העליונים חורג מעל קצה המסך. זה בדיוק התיאור ב-#7688.

## שורש
`WindowPersistenceBinding.applyRestoredBounds` (`lib/core/window_persistence.dart`): בענף ההפעלה הראשונה יש `setSize(defaultSize)` ואחריו `center()`, בלי שום התאמה לשטח העבודה.
ההתאמות הקיימות (`_fitOverTaskbar`, `titleStripReachableOnAnyDisplay`) פועלות רק כשיש גבולות שמורים.
הקוד הזה נכנס ב-89dfcd89c (מסך פתיחה נייטיב), שהעביר את גודל ההתחלה ל-Dart כ-`setSize(1280, 720)` + `center()`.

## התיקון
גודל ברירת המחדל מוקטן לשטח העבודה של המסך ש-`center()` ממרכז עליו. זה אותו מסך שהמירכוז בוחר: המסך שתחת הסמן, ואם אין כזה, המסך הראשי. כך עובד גם `CenterWindowOnCursorMonitor` ב-Windows (`MonitorFromPoint(cursor, MONITOR_DEFAULTTOPRIMARY)`), וגם `calcWindowPosition` של window_manager. שטח העבודה מגיע מ-screen_retriever ביחידות לוגיות, אותן יחידות ש-`setSize` מקבל.
- במסך גדול מ-1280x720 אין שום שינוי.
- אם המידע על המסך לא זמין או לא תקין, נשאר גודל ברירת המחדל כמו היום.
- שחזור גבולות שמורים לא השתנה.

אין הגדרה חדשה. השינוי הוא פונקציה פרטית אחת (`_firstRunSize`) ושורה אחת בענף ההפעלה הראשונה.

## בדיקות
- בדיקה חדשה ב-`test/core/window_persistence_test.dart`, בקבוצה "הפעלה ראשונה במסך קטן (#7688)". היא עוברת דרך `applyRestoredBounds` האמיתי עם ערוץ screen_retriever מדומה. התרחיש: מסך חיצוני ראשי 1920x1080 ומחשב נייד 1092x614 (שטח עבודה 1092x582).
  - כשהסמן על המחשב הנייד, הגודל שמוחל הוא 1092x582. על upstream/dev מוחל 1280x720, והבדיקה נכשלת.
  - כשהסמן על המסך הגדול, נשאר 1280x720.
- בדיקות קשורות, `flutter test -j 1`: כל מה שמייבא את window_persistence או את screen_retriever. אלה `test/core/window_persistence_test.dart`, `window_persistence_metadata_test.dart`, `windowing/window_fullscreen_cubit_test.dart`, `windowing/app_window_controller_test.dart`, `windowing/multiview/view_window_opener_test.dart`, `windowing/multiview/view_window_deferred_destroy_test.dart`, `navigation/startup_reveal_waits_for_library_test.dart` ו-`design_system/responsive/panes_tabs_responsive_test.dart`.
  - בענף: 313 עברו, 0 נכשלו.
  - בבסיס (upstream/dev e9d50c3de עם קובץ הבדיקה החדש): 312 עברו ונכשלה אחת, הבדיקה החדשה.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים שנגעתי בהם: נקי.
- `dart tool/ui_lint_cli.dart`: אין הפרות חדשות, וה-baseline לא השתנה.

<!-- SUITE -->

<!-- REAL SHOTS NEEDED: בדיקה מקומית ב-Windows. פרופיל נקי (בלי גבולות חלון שמורים), מסך 1366x768 ב-125% או 150% (או חלון Windows Sandbox קטן). לפני התיקון ראש החלון מעל קצה המסך. אחרי התיקון החלון ממלא את שטח העבודה, ופס הכותרת והכפתורים גלויים. -->

Refs #7688
