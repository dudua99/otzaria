## מה השתנה

ב-`test/plugins/services/`, בשישה קבצי בדיקות: 8 בדיקות הוסרו (5 שלא בודקות דבר, 3 כפילויות) ו-3 בדיקות חוזקו. שאר הבדיקות בקבצים אלה נשארו כמות שהן.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | 95b3cb419 | bundled_plugin_seed_service_test.dart, `במצב "ללא גישה לאינטרנט" אינו מותקן, בלי בקשת רשת` | `BundledPluginSeedService` — 5 שימושים ב-lib, העיקרי ב-`plugin_system_bloc.dart` | לא הוזרק `isSiteReachable`, ולכן בסביבת הבדיקות הבקשה האמיתית נכשלת בכל מקרה והבדיקה עוברת גם בלי בדיקת מצב "ללא גישה לאינטרנט" | אין | חוזקה: `MockClient` שעונה 200 + בדיקה שלא נשלחה בקשה. מוטציה: ביטול בדיקת `keyOfflineMode` ב-`_otzariaSiteReturnsOk` — הישנה עוברת, החדשה נכשלת |
| 2 | 0bce3fa07 | plugin_extended_validator_test.dart, `flags hardcoded font-size in px outside variable definition` | `PluginExtendedValidator` — 7 שימושים ב-lib (מנגנון בדיקת תוספים בהתקנה) | אותו מסלול של כלל font-size-px עם סלקטור שאינו פס הכותרת (`body {font-size: 14px}`) | `plugin_extended_validator_test.dart` — `font-size ב-px מותר בסלקטור פס הכותרת בלבד` (חצי ה-flagged: `.card` עם 18px) | הוסרה — כפילות. מוטציה: ביטול בדיקת ה-px ב-lib — הבדיקה שנשארה נכשלת |
| 3 | e40fcaf89 | plugin_fs_workspace_test.dart, `listDir אינו חושף נתיב מוחלט` | `listWorkspaceDir` — 4 שימושים ב-lib (גשר התוספים) | בודקת שנתיב הרשומה יחסי; נבדק כבר במלואו | `listDir שומר מיון, גדלים ותאריכים בתת-תיקייה מעורבת` (השוואת `toJson` מלאה) ו-`listDir מפרט תיקיות לפני קבצים` | הוסרה — כפילות. מוטציה: `path: entity.path` ב-`_entryOf` — שלוש בדיקות שנשארו נכשלות |
| 4 | e40fcaf89 | plugin_fs_workspace_test.dart, `listDir מחוץ לשורש נדחה` | אותו `listWorkspaceDir`; כל הפעולות עוברות דרך `_resolve` יחיד | `'..'` נבדק ב-`resolveWithinRoot` ובלולאת הנתיבים הלא-חוקיים של listDir | `listDir דוחה יעד מוחלט, UNC ומעבר דרך קישור`; `resolveWithinRoot — ".." נדחה` | הוסרה — כפילות. מוטציה: החלפת `_resolve` ב-`p.join` ב-listWorkspaceDir — `listDir דוחה יעד מוחלט…` נכשלת |
| 5 | cf415fbc1 | plugin_keyboard_focus_test.dart, `מופע רקע אינו מקבל פוקוס` (חזרה ממיזעור) | `restoreKeyboardFocusAfterWindowRestore` — `main_window_screen.dart` | הקריאה לא העבירה `instanceId`, ולכן כוונה למופע הקדמי הלא-רשום ולא הגיעה לשער "רקע" | `מופע רקע — לעולם לא` (בקשה ישירה; לא מכסה את נתיב ההחזרה ממיזעור) | חוזקה: הקריאה מכוונת ל-`PluginInstanceIds.background`. מוטציה: `isBackground: false` בשתי הקריאות לשערים — הישנה עוברת, החדשה נכשלת |
| 6 | 0745dc55f | plugin_report_service_test.dart, `PluginReportRecord serializes to json and back` | `PluginReportRecord` — 26 שימושים, העיקרי בשירות הדיווחים ובלוח הדיווחים | הושוו רק 6 שדות; `pluginName`, `pluginVersion`, `appVersion`, `platform` לא נבדקו | בדיקות golden בחבילת הדיווחים בודקות רק את הכיוון `fromJson`→`toApiPayload` | חוזקה: השוואת `toJson()` מלא. מוטציה: `platform: ''` ב-`fromJson` — הישנה עוברת, החדשה נכשלת |
| 7 | 340478778 | plugin_runtime_dispatcher_test.dart, קבוצת `background-preference selection` (5 בדיקות) | `PluginRuntimeDispatcher` — המנגנון המרכזי של התוספים | הבדיקות קוראות רק לפונקציה `selectTargets` שהוגדרה בתוך הקבוצה על מפות מחרוזות — אין קריאה לקוד האפליקציה | `event routing policy` באותו קובץ — `dedicated work broadcast is delivered to background` ועוד | הוסרו — לא בודקות דבר. מוטציה: ביטול ענף אירועי הרקע בבחירת היעדים — `dedicated work broadcast is delivered to background` נכשלת |

## בדיקות

הרצה של כל `test/plugins/services` (122 קבצים):
- בסיס (dev): 2263 עברו, 12 דולגו, 1 נכשלה (`webview2_creation_diagnostics_test.dart` — קובץ שלא נגענו בו).
- ענף: 2256 עברו, 12 דולגו, 0 נכשלו.
- ההפרש: בדיוק 8 הבדיקות שהוסרו. אין כשלים חדשים.
- כיסוי (`lcov`): אף שורה בקבצי lib של התוספים לא אבדה. נמצאו שורות שהיו מכוסות בבסיס ולא בענף בקבצים שאינם קשורים (`tantivy_data_provider.dart`, `search_engine_gateway.dart`, `search_repository.dart`, `attached_library_registry.dart`) — הרצות בלתי-דטרמיניסטיות של אותם קבצים, לא קשורות לשינוי.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים שנגענו — נקי.
- ה-diff מול dev: רק קבצים תחת `test/`.

<!-- SUITE -->
