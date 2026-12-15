## מה השתנה

סקירה של הבדיקות בתיקייה `test/plugins/services/` (שירותי התוספים): כל בדיקה שנבדקה נקראה במלואה והושוותה לבדיקות האחיות שלה על אותו קוד, ולכל שינוי הוכחה במוטציה על הקוד (בעותק עבודה נפרד, לא בענף). נוגעים ב-8 קבצים, ב-15 בדיקות, ב-9 קומיטים נפרדים (כל קומיט — קובץ אחד וסוג שינוי אחד):

| סוג | בדיקות | קבצים |
|---|---|---|
| הסרה — כפילות | 5 | `plugin_extended_validator_test.dart` (3), `plugin_page_launcher_new_instance_test.dart` (1), `reader_selection_service_test.dart` (1) |
| הסרה — לא בודקת דבר | 1 | `plugin_correction_cookbook_flow_test.dart` |
| חיזוק בדיקה חלשה | 5 | `plugin_extended_validator_test.dart` (1), `plugin_file_download_service_test.dart` (2), `plugin_deep_link_policy_test.dart` (1), `plugin_packager_test.dart` (1) |
| איחוד בדיקות חוזרות | 4 | `plugin_installer_service_test.dart` |

סך הכול הוסרו 6 בדיקות; כל שאר הבדיקות נשארו. לא שונה אף קובץ מחוץ ל-`test/`.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | 9443c07 | `plugin_extended_validator_test.dart:818` — regex literals containing `//` do not blow away the rest of the line | `PluginExtendedValidator.validate` — 3 קוראים בקוד (טעינת תוסף פיתוח, התקנה, אריזה); הניקוי עצמו `_stripCommentsForScan` נקרא מפנים הוולידטור | הקלט `/https?:\/\/example/` מכיל לוכסנים מוסלשים, ולכן גם מסיר הערות נאיבי לא היה חותך אותו; והקביעה היא "אין אזהרה על `library.findBooks`" — מצב שמתקבל גם אם הקריאה נבלעה בטעות | `plugin_extended_validator_strip_test.dart:28` (בודק את פלט הניקוי המדויק) | הוסרה — כפילות. מוטציה: כיבוי הענף של regex ב-`_stripCommentsForScan` — הבדיקה עוברת כמו קודם, וחמש בדיקות ב-strip_test נכשלות |
| 2 | 9443c07 | `plugin_extended_validator_test.dart:893` — regex with character class containing `/` is handled | כנ"ל | אותה בעיה: קביעה "אין אזהרה" בלבד | `plugin_extended_validator_strip_test.dart:28` ו-`:88` | הוסרה — כפילות. אותה מוטציה |
| 3 | 9443c07 | `plugin_extended_validator_test.dart:957` — string literals containing `//` (URLs/regex) are not mistakenly cut | כנ"ל | הקריאה הנבדקת בשורה נפרדת מה-URL, כך שגם חיתוך שגוי של מחרוזת (עד סוף השורה) לא פוגע בה | `plugin_extended_validator_strip_test.dart:16` ו-`:21` | הוסרה — כפילות. מוטציה: כיבוי הטיפול במחרוזות — הבדיקה עוברת כמו קודם, ו-3 בדיקות ב-strip_test נכשלות |
| 4 | 8efbc44 | `plugin_extended_validator_test.dart:845` — regex literal containing `Otzaria.call` is NOT treated as a real call | כנ"ל | הקלט כתב `Otzaria\.call\(...)` (עם לוכסנים הפוכים), שאינו תואם את תבנית הסריקה גם כשה-regex לא מוסר — הבדיקה עברה תמיד | `plugin_extended_validator_strip_test.dart:28` | חוזקה: הקלט שונה ל-`/(Otzaria.call('inside.regex'))/g`. מוטציה: `if (false && c == _slash && ...)` ב-`_stripCommentsForScan` — הבדיקה הישנה עוברת, החדשה נכשלת |
| 5 | 69b2572 | `plugin_page_launcher_new_instance_test.dart:168` — סגירת הכרטיסיה לפני ה-boot מנקה את האירוע הממתין | `PluginPageLauncher.markPageClosed` — 2 קוראים (`plugin_runtime_dispatcher.dart:646`, `plugin_tab_page.dart:647`) | פותחת מופע אחד וסוגרת אותו; הבדיקה שאחריה מבצעת את אותה קריאה על מופע ממתין ומסיימת באותה קביעה, ובנוסף בודקת שסגירת מופע אחד לא מוחקת של אחר | `plugin_page_launcher_new_instance_test.dart:249` — סגירת מופע אחד לפני ה-boot אינה מוחקת את האירוע של מופע אחר | הוסרה — כפילות. מוטציה: הסרת `_pendingByInstance.remove(key)` מ-`markPageClosed` — 6 בדיקות נכשלות, וביניהן המקבילה |
| 6 | 0c20c7c | `plugin_file_download_service_test.dart:211` — זורק שגיאה בקוד סטטוס שאינו 2xx | `PluginFileDownloadService` — נוצר ב-`plugin_bridge_adapter.dart:833` (גשר ההורדות של התוספים) | `throwsA(isA<Exception>())` מתקבל מכל חריגה (למשל מניעת קובץ הרצה), והקריאה בכלל לא הייתה ממתינה (`expect` על פונקציה בלי `await`) | `plugin_file_download_service_test.dart:348` | חוזקה: ממתינה ובודקת שההודעה כוללת את `404`. מוטציה: `${response.statusCode + 1}` בהודעה — הבדיקה הישנה עוברת, החדשה נכשלת |
| 7 | 0c20c7c | `plugin_file_download_service_test.dart:348` — downloadToPath זורק בקוד סטטוס שאינו 2xx | כנ"ל | אותה קביעה חלשה | `plugin_file_download_service_test.dart:211` | חוזקה — אותו שינוי, אותה מוטציה |
| 8 | 7f80b4b | `plugin_deep_link_policy_test.dart:51` — פתיחת ספר מותרת | `PluginDeepLinkPolicy.resolveDispatchUri` — קורא אחד (`dispatchUriForUserNavigation`, שנקרא מ-`plugin_tab_page.dart:748`) | `isNotNull` מתקבל מכל כתובת; הפונקציה אמורה להחזיר את הכתובת המנורמלת עצמה | `plugin_deep_link_policy_test.dart` — בדיקות `dispatchUriForUserNavigation` | חוזקה: נבדק שהכתובת שחוזרת שווה לכתובת הקישור. מוטציה: `return Uri.parse('otzaria://open/book/1')` במקום `normalized` — הבדיקה הישנה עוברת, החדשה נכשלת |
| 9 | dcbe64e | `plugin_packager_test.dart:322` — throws when entrypoint uses ./ prefix into a skipped dir | `PluginPackager.packDirectory` — קורא אחד בקוד (`plugin_packager_cli.dart:72`) | נבדק רק סוג החריגה, שמתקבל מכל כשל באריזה; שתי הבדיקות הסמוכות (node_modules, .git) בודקות גם את ההודעה | `plugin_packager_test.dart:277`, `:302` | חוזקה: נבדקת גם ההודעה (התיקייה ו"מוחרגת"). מוטציה: "מוחרגת"→"חסומה" בהודעה ב-`plugin_packager.dart:169` — הבדיקה הישנה עוברת, החדשה נכשלת |
| 10 | c8ce61d | `plugin_correction_cookbook_flow_test.dart:509` — מפתח ההתנגשות חד-משמעי גם כשהטקסט מכיל מפרידים | `PluginCorrectionSessionService` — 16 קבצים בקוד משתמשים בו; הבדיקה אינה נוגעת בו | הבדיקה פועלת רק על `_CookbookStore` ו-`_conflictKey` שהוגדרו בתוך הקובץ (העתק של המתכון ב-`COOKBOOK.md`); אינה קוראת לשירות ואינה קוראת את המסמך — לא יכולה להיכשל בשום שינוי באפליקציה | אין | הוסרה — לא בודקת דבר. מוטציה: `listDrafts` של השירות מחזיר `[]` — ארבע בדיקות אחרות בקובץ נכשלות, והבדיקה שהוסרה ממשיכה לעבור |
| 11–14 | fe3cc66 | `plugin_installer_service_test.dart:170, 198, 238, 288` — prepareInstall accepts app.user_email.read / rejects invalid toolTab icon / rejects malformed startup fields / tolerates pre-release | `PluginInstallerService.prepareInstall` — 3 קוראים (`plugin_system_bloc.dart:566, 675`, `bundled_plugin_seed_service.dart:188`) | ארבע בדיקות בנו בעצמן ארכיון zip באותן 12 שורות, למרות שהעוזר `_writeArchive` בקובץ עושה זאת; בכל אחת גם `expect(zipData, isNotNull)` — `ZipEncoder().encode` מחזיר `List<int>` לא nullable, הקביעה לא יכלה להיכשל | `plugin_installer_service_test.dart:355` (משתמשת ב-`_writeArchive`) | אוחדו: הבנייה עברה לעוזר; כל מניפסט וכל קביעה נשארו (חוץ מה-`isNotNull`). בלי מוטציה — אין שינוי התנהגות |
| 15 | 911162d | `reader_selection_service_test.dart:197` — ממפה קיצור חוזר לשם המקור המתאים לפי מיקום הבחירה | `ReaderSelectionService.buildFromRenderedSelection` — 3 קבצים בקוד משתמשים בו | בוחרת "ה'" האחרון מתוך חמישה "יהוה" ובודקת את המקור המתאים; הבדיקה שאחריה (`:247`) מריצה את אותה קריאה על אותו טקסט עם `<b>` בתחילתו ועם אותן שתי קביעות | `reader_selection_service_test.dart:247` — מיפוי בחירה לאחר שם בתוך תגיות HTML נשאר מדויק | הוסרה — כפילות. מוטציות: (א) מחיקת `delta += ...` בלולאת ההחלפות — 4 בדיקות סמוכות נכשלות, כולל `:247`; (ב) ביטול בחירת ההתאמה הקרובה ב-`_nearestMatchStart` — 9 בדיקות נכשלות, כולל `:247` |

## קוד מת (לא שונה ב-PR הזה)

- `PluginExtendedValidator.stripCommentsForScan` — עטיפה ציבורית (`@visibleForTesting`) סביב `_stripCommentsForScan`; אין לה קורא בקוד האפליקציה (רק בדיקות), ולכן היא קיימת רק בגלל `plugin_extended_validator_strip_test.dart`. נשארה.
- `PluginInBookSearchService` ו-`PluginExternalSearchService` מכילים העתק זהה של `register` / `removePlugin` / ניהול בעלות על ספקים; הבדיקות של כל אחד נשארו, כי כל מחלקה נבדקת בנפרד (אין קוד משותף שבדיקה אחת מכסה את שניהם).

## בדיקות

- כל תיקיית `test/plugins/services/` (2,276 בדיקות כולל דילוגים):
  - בסיס (`upstream/dev`, 04dd3bb51): 2264 עברו, 12 דולגו, 0 נכשלו.
  - ענף: 2258 עברו, 12 דולגו, 0 נכשלו. ההפרש (6) הוא בדיוק הבדיקות שהוסרו.
- כיסוי (`--coverage` על אותה תיקייה, בסיס מול ענף, כל שורות `lib/`): בבסיס 21,976 שורות מכוסות, בענף 22,073; **אפס** שורות שמכוסות בבסיס ואינן מכוסות בענף. בריצת הכיסוי של הענף (איטית יותר) נכשלה בדיקה אחת שלא נגענו בה — `webview2_creation_diagnostics_test.dart` — "record logged folder conflict adds a holders entry after it" — בגלל קביעה שרצה לפני שהכתיבה האסינכרונית הסתיימה (`Future.delayed(Duration.zero)`); בריצה הרגילה של הענף ובבסיס היא עוברת. זו בדיקה לא יציבה שקיימת גם בבסיס.
- `dart analyze` ו-`dart format --output=none --set-exit-if-changed` על כל הקבצים שנגעו בהם — נקיים. לא נדרש קומיט פורמט נפרד (הפורמטר לא שינה שורות שלא נגענו בהן).
- `git diff --stat upstream/dev...HEAD`: רק קבצים תחת `test/`; אף קובץ שנמצא בהצעות שינוי פתוחות לא נגוע; אין תג `issue #NNN` בשורות שהוסרו.

<!-- SUITE -->
