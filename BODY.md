## מה השתנה

סקירה של הבדיקות בתיקייה `test/plugins/services/` (שירותי התוספים), חלק שני: כל בדיקה שנבדקה נקראה במלואה והושוותה לבדיקות האחיות שלה על אותו קוד, ולכל שינוי הוכחה במוטציה על הקוד (בעותק עבודה נפרד, לא בענף). נוגעים ב-8 קבצים, ב-15 בדיקות, ב-9 קומיטים: 8 קומיטי תוכן (קובץ אחד וסוג שינוי אחד בכל קומיט) וקומיט פורמט אחד:

| סוג | בדיקות | קבצים |
|---|---|---|
| הסרה — כפילות | 2 | `plugin_text_normalization_service_test.dart` (1), `plugin_ignore_test.dart` (1) |
| חיזוק בדיקה חלשה | 13 | `plugin_path_safety_folder_test.dart` (7), `plugin_report_service_test.dart` (2), `webview2_creation_diagnostics_test.dart` (1 — בדיקה לא יציבה), `plugin_text_reader_registry_test.dart` (1), `reader_section_content_tracker_test.dart` (1), `plugin_manifest_validator_test.dart` (1) |
| פורמט בלבד | — | `plugin_text_reader_registry_test.dart` — הפורמטר הוסיף שורות ריקות בין קבוצות ה-import של הקובץ הקיים; נשמר בקומיט נפרד, כנדרש |

סך הכול הוסרו 2 בדיקות; כל שאר הבדיקות נשארו. לא שונה אף קובץ מחוץ ל-`test/`.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | cb62ea7 | `webview2_creation_diagnostics_test.dart:413` — record logged folder conflict adds a holders entry after it | `WebView2CreationDiagnostics.recordCreationFailure` — קורא אחד (`plugin_webview_failure_log.dart:36`) | הבדיקה מחכה `Future.delayed(Duration.zero)` אחרי הרצת התסריט, אך רישום הרשומה ל-`errors.txt` עובר עוד כמה תורי אירועים; על מכונה איטית `holdersAt` היה `-1` והקביעה נכשלה (קרה בריצת כיסוי) | אין | חוזקה: ממתינה (עד 2 שניות) עד שרשומת ה-Holders נכתבה ואז בודקת את הסדר. הוכחה: הוספת `await Future.delayed(100ms)` לפני `_redactLog` — הבדיקה הישנה נכשלת (אף שההתנהגות תקינה), החדשה עוברת |
| 2 | bb33a36 | `plugin_text_normalization_service_test.dart:26` — strict preserves text and grapheme boundaries | `PluginTextNormalizationService.normalize` — משמש את `PluginHighlightAnchorService` ואת שירות מיפוי הטקסט | מריצה את נתיב הזהות של פרופיל strict על קלט קצר, עם קביעות על הטקסט ועל גבולות ההתחלה; "strict keeps whitespace, marks and joined emoji as source graphemes" מריצה אותו נתיב על קלט רחב יותר עם אותן קביעות ובנוסף על גבולות הסוף | `plugin_text_normalization_service_test.dart:56` (וגם `:69` ו-`:106`) | הוסרה — כפילות. מוטציות: (א) `source.length` במקום `source.characters.length` בנתיב הזהות — הבדיקה שהוסרה נכשלת וכך גם 3 הנותרות; (ב) `generate(length, (i) => i)` במקום `i + 1` בגבולות הסוף — הבדיקה שהוסרה ממשיכה לעבור, 3 הנותרות נכשלות |
| 3 | e6186b1 | `plugin_ignore_test.dart:93` — החרגה מאוחרת גוברת על שלילה מוקדמת | `PluginIgnore` — קורא אחד בקוד (`plugin_packager.dart:160`) | כללים `['!keep.js', '*.js']` וקביעה יחידה על `ignores`; הבדיקה "החרגה שבאה אחרי ה-! מבטלת את ההחזרה" מריצה את אותה צורה (`['!help.md', '*.md']`) עם אותה קביעה ובנוסף על `reIncludes` | `plugin_ignore_test.dart:171` | הוסרה — כפילות. מוטציה: סריקה מההתחלה ב-`_lastMatch` (הכלל הראשון קובע) — הבדיקה שהוסרה נכשלת וכך גם 7 נותרות, בהן המקבילה |
| 4–10 | 6fcf23e | `plugin_path_safety_folder_test.dart:33, 45, 67, 91, 107, 129, 172` — שורש כונן נדחה; תיקיית הבית; תיקייה מוגנת (+תת-תיקייה); path-traversal; symlink; יעד חדש מתחת ל-symlink; נתיב הספרייה שהוזז | `pluginFolderRejectionReason` — 2 קוראים (`plugin_bridge_adapter.dart:5685, 7598`, בחירת תיקייה לתוסף); ההודעה מוצגת למשתמש | נבדק רק `isNotNull`, אף שלכל סיבת דחייה יש הודעה שונה (שורש כונן / תיקיית הבית / תיקיות המערכת / לא ניתן לפתור) | אין | חוזקו: כל בדיקה קובעת את ההודעה המתאימה. מוטציות: (א) הודעת שורש הכונן הוחלפה בהודעת התיקיות המוגנות; (ב) הודעת תיקיית הבית הוחלפה ב"לא ניתן לפתור" — הבדיקות הישנות עוברות, "שורש כונן נדחה" ו"תיקיית הבית עצמה נדחית" החדשות נכשלות |
| 11 | 546e8f4 | `plugin_text_reader_registry_test.dart:82` — native choice is per book tab… | `PluginTextReaderRegistry.bookPayload` — 2 קוראים (`plugin_text_reader_registry.dart:97`, `plugin_tab_page.dart:956`) | `expect(payload['bookUid'], isNotEmpty)` מתקבל מכל מחרוזת; הפונקציה אמורה להעביר את הזהות היציבה של הספר | אין | חוזקה: נבדק שערך `bookUid` שווה ל-`PluginBookIdentity.uidOf(book)`. מוטציה: הוספת `'bookUid': 'constant-uid'` אחרי הפיזור — הישנה עוברת, החדשה נכשלת |
| 12 | bedf82b | `reader_section_content_tracker_test.dart:36` — source change emits source-content with old and new hashes | `ReaderSectionContentTracker.recordSnapshot` — קורא אחד (`smart_text_widget.dart:833`) | השם מבטיח "old and new hashes" אך נבדק רק `isNotEmpty` ושההאשים שונים | אין | חוזקה: נבדק שההאשים שווים ל-sha256 של "old source" ו-"new source". מוטציה: `_hash('$sourceText.')` — הישנה עוברת, החדשה נכשלת |
| 13 | 02a0b62 | `plugin_manifest_validator_test.dart:252` — throws when the declared background entrypoint is missing | `PluginManifestValidator.validateManifest` — 5 קוראים (`plugin_dev_loader_service.dart:35`, `plugin_installer_service.dart:129`, `plugin_packager.dart:100`, `plugin_tab_page.dart:473`, `backup_service.dart:1686`) | `throwsA(isA<Exception>())` מתקבל מכל כשל ולידציה אחר | `plugin_manifest_validator_test.dart:49` (אותו מניפסט כשהקובץ קיים) | חוזקה: נבדקת הודעת "קובץ הרקע background.html לא נמצא בתיקייה". מוטציה: ההודעה הוחלפה בהודעת "חורג מגבולות" — הישנה עוברת, החדשה נכשלת |
| 14 | c8f1ba6 | `plugin_report_service_test.dart:138` — פירוט ריק נדחה, ומייל ריק מושמט מה-payload | `PluginReportService.buildRecord` — קורא אחד (`plugin_bridge_adapter.dart:8297`) | הדחייה נבדקה ב-`isA<Exception>()` בלבד | אין | חוזקה: נבדקת ההודעה `details required`. מוטציה: ההודעה הוחלפה ב-`unexpected failure` — הישנה עוברת, החדשה נכשלת |
| 15 | c8f1ba6 | `plugin_report_service_test.dart:251` — מצב לא-מקוון עם תור כבוי: נזרק ולא נשמר | `PluginReportService.submitReport` — קורא אחד (`plugin_bridge_adapter.dart:8307`) | אותה בעיה | אין | חוזקה: נבדקת ההודעה `offline and report queue is disabled`. מוטציה: ההודעה הוחלפה ב-`queue failed` — הישנה עוברת, החדשה נכשלת |

## קוד מת (לא שונה ב-PR הזה)

אין.

## בדיקות

- כל תיקיית `test/plugins/services/` (2,274 בדיקות כולל דילוגים):
  - בסיס (`upstream/dev`, 04dd3bb51): 2264 עברו, 12 דולגו, 0 נכשלו.
  - ענף: 2262 עברו, 12 דולגו, 0 נכשלו. ההפרש (2) הוא בדיוק הבדיקות שהוסרו.
- כיסוי (`--coverage` על אותה תיקייה, בסיס מול ענף, כל שורות `lib/`): בבסיס 21,976 שורות מכוסות, בענף 22,190; **אפס** שורות שמכוסות בבסיס ואינן מכוסות בענף. ריצת הכיסוי של הענף עברה במלואה (2262 עברו, 12 דולגו, 0 נכשלו).
- `dart analyze` ו-`dart format --output=none --set-exit-if-changed` על כל הקבצים שנגענו בהם — נקיים בראש הענף (עם קומיט הפורמט של `plugin_text_reader_registry_test.dart`).
- QA: כל 12 המוטציות שבטבלה הורצו מחדש על הקוד, עם הגרסה הישנה של כל קובץ בדיקה מול הגרסה החדשה. התוצאות זהות למה שכתוב בטבלה. בהסרות: (א) סריקה מההתחלה ב-`_lastMatch` מפילה 7 בדיקות שנשארו; (ב) `source.length` מפיל 3; (ג) `index` בגבולות הסוף מפיל 3. בחיזוקים: הבדיקה הישנה עוברת והחדשה נכשלת בכל אחת מ-9 המוטציות. בהשהיה של 100ms ב-webview2 הקובץ הישן נכשל (2) והחדש עובר.
- `git diff --stat upstream/dev...HEAD`: רק קבצים תחת `test/`; אף קובץ שנמצא בהצעות שינוי פתוחות לא נגוע; אין תג `issue #NNN` בשורות שהוסרו.

<!-- SUITE -->
