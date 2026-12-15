## מה השתנה

בדיקות כלי מדידת הביצועים (perf_probe): הוסרה בדיקה כפולה אחת, ושתי בדיקות שחזרו על אותו תרחיש אוחדו לאחת. רק שני קבצים תחת `test/` השתנו: `test/tool/perf_probe/installed_plugin_pdf_macos_test.dart`, `test/tool/perf_probe/android_startup_fixture_test.dart`.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | ab0fb3b57 | installed_plugin_pdf_macos_test.dart:83, 'hashes bundled files while Apple images may live in shared cache' | `installedPdfMacosModuleErrors` ב-tool/perf_probe/src/installed_pdf_macos_contract.dart — נקרא מ-integration_test/support/installed_plugin_pdf_macos.dart ומ-installed_pdf_runtime_contract.dart | אותו קלט בדיוק (`_images()`, ש-CoreGraphics נטען בו ואינו ברשימת הקבצים המגובבים) ואותה טענה (אין שגיאות); הטענה הנוספת בודקת את נתוני הבדיקה עצמם, לא את הקוד | installed_plugin_pdf_macos_test.dart:68, 'accepts loaded framework owners and hashes without Windows DLLs' | הוסרה. מוטציה: החוזה דורש גיבוב גם של CoreGraphics (ספריית מערכת) → 2 בדיקות שנשארו נכשלות, כולל :68 |
| 2 | 8f5fed8cb | android_startup_fixture_test.dart:294, 'startup does not create a missing user-state database' | `AndroidStartupFixture.openForMeasurement` ב-integration_test/support/android_startup_fixture.dart — משמש את integration_test/android_webview_startup_probe_test.dart | אותו תרחיש כמו הבדיקה הראשונה בקובץ (פתיחה למדידה בלי user_state.db), רק על נתיב אחד; הייחוד היחיד — גם פתיחה חוזרת (`reused`) | android_startup_fixture_test.dart:66, 'measured opens do not create a missing user state database' (הבדיקה הראשונה, שהורחבה בפתיחה החוזרת) | אוחדה: הבדיקה הראשונה בודקת עכשיו את שני הנתיבים גם אחרי פתיחה חוזרת. מוטציה: יצירת user_state.db רק בפתיחה החוזרת — בבסיס רק הבדיקה שהוסרה נכשלת, בענף הבדיקה המאוחדת נכשלת |

## קוד מת (לא שונה ב-PR הזה)

לא נמצא.

## בדיקות

| קובץ | בסיס (`dev`) | ענף |
|---|---|---|
| `android_startup_fixture_test.dart` | 15 עברו | 14 עברו |
| `installed_plugin_pdf_macos_test.dart` | 22 עברו | 21 עברו |

0 נכשלו בשני הצדדים; ההפרש — הבדיקה שהוסרה והבדיקה שאוחדה. `dart analyze` ו-`dart format --set-exit-if-changed` נקיים. ההבדל מול `dev` נוגע רק בשני קבצים תחת `test/`.

<!-- SUITE -->
