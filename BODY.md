## test/plugins/services

### מה השתנה
שני קבצים, שתי בדיקות חוזקו (קובץ אחד וסוג שינוי אחד בכל קומיט). לא הוסרה אף בדיקה.
- `plugin_report_service_test.dart` — בדיקה אחת חוזקה (הקלט לא בדק את מה שהשם מבטיח).
- `bundled_plugin_seed_service_test.dart` — בדיקה אחת חוזקה (`isNotNull` → הערך המדויק).

נקראו כל הבדיקות שנוספו ל-dev אחרי הסקירה הקודמת בשמונה קבצים שכבר נסקרו (כ-55 בדיקות חדשות): `plugin_report_service_test` (‏29, קבוצת התמונות), `plugin_installer_service_test` (‏9, אמון קשור לארכיון), `bundled_plugin_seed_service_test` (‏5), `plugin_extended_validator_startup_test` (‏4), `plugin_update_check_service_test` (‏2), `plugin_archive_extractor_test` (‏2), `plugin_toolbar_registry_test` (‏1), `plugin_fs_service_test` (‏1). כל השאר נשארו כמו שהם.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | bf4d6a9d6 | `plugin_report_service_test.dart:760` «שליחה חוזרת של אותו מזהה אינה כופלת בין שני הסוגים» | `PluginReportService._enqueueIfNeeded` (‏`lib/plugins/services/plugin_report_service.dart:544`), שמחפש את המזהה בתור הטקסט ובתור התמונות יחד; נקרא מ-`submitReport` ו-`submitPendingReport` (שורות 181, 198, 208) — דיווח על תוסף מהגשר ומפאנל הדיווחים | השם מבטיח שאין כפילות בין תור הטקסט לתור התמונות, אבל הקלט שלח פעמיים דיווח עם תמונות — שניהם לאותו תור. אם החיפוש נעשה רק בתור של הסוג של הרשומה, הבדיקה עדיין עוברת. | «שליחה חוזרת של אותו דיווח לא יוצרת כפילות בתור» (:282) — תור הטקסט בלבד | עכשיו אותו מזהה נשמר קודם בתור הטקסט ואחר כך נשלח פעמיים עם תמונות, ונבדק שבתור יש `['i-1']` אחד. מוטציה: ב-`_enqueueIfNeeded` (:545) ‏`_rowIdsOf(…)` → `_reports.idsWhere(_kindFor(record), 'reportId', …)` — הישנה עוברת, החדשה נכשלת; שום בדיקה אחרת בקובץ לא נכשלת. |
| 2 | 4bea3d3eb | `bundled_plugin_seed_service_test.dart` «בלי קובץ לוואי: מותקן כרגיל, בלי סימון» | `BundledPluginSeedService.seedPending` (נקרא מ-`plugin_system_bloc.dart:304` בהפעלה) → `PluginInstallerService.finalizeInstall`, ששומר את הגרסה וה-SHA-256 של הארכיון (`plugin_installer_service.dart:332`) | בדקה רק `artifactOf('test.bundled')` ‏`isNotNull`, אף שהערך ידוע: גרסה 1.0.0 וה-SHA-256 של הארכיון המצורף. | «אסימון לוואי נשמר רק בסיום התקנה מוצלחת» (`plugin_installer_service_test.dart:276`) בודקת את הערך המדויק במסלול ההתקנה הידנית | נבדק הערך המדויק `PluginArtifact(version: '1.0.0', sha256: <SHA של הארכיון>)`. מוטציה: `plugin_installer_service.dart:332` ‏`sha256: pending.sha256.substring(1)` — הישנה עוברת, החדשה נכשלת. |

נשקלו ונדחו:
- «סקריפט אופליין כולל את התמונות» (`plugin_report_service_test.dart:1209`) נראתה כפולה של `test/services/plugin_report_offline_images_test.dart:170`, שמריצה את הסקריפט באמת. אבל המקבילה מדלגת על עצמה כשאין bash/curl/Python 3 (או PowerShell), והבדיקה הזו רצה תמיד — נשארה.
- «ביטול לפני הסיום אינו משנה דבר» (`plugin_installer_service_test.dart:310`) — נשארה. זו הבדיקה היחידה שקוראת ל-`cancelInstall` אחרי הכנת התקנה עם קובץ לוואי ובודקת את מאגר האמון: אם `cancelInstall` ירשום את הארכיון הממתין במאגר, רק היא נכשלת (כל `test/plugins` בלעדיה עובר).

### בדיקות
- `test/plugins/services`: בסיס (upstream/dev 52cd389b0) ‏2367 עברו / 0 נכשלו / 12 דולגו = ענף 2367 / 0 / 12 (חיזוק בלבד).
- כיסוי (`--coverage test/plugins/services`): 23392 שורות מכוסות בבסיס, 23529 בענף; 0 שורות אבדו. השורות שנוספו כולן ב-`lib/search/` וב-`data_providers` (מסלולי חיפוש שתלויים בתזמון ומשתנים בין ריצות), לא בקוד ששני הקבצים בודקים.
- כל מוטציה הורצה ב-worktree נפרד של upstream/dev והקוד שוחזר.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים — נקיים. רק קבצים תחת `test/` השתנו; אף PR פתוח לא נוגע בהם.

<!-- SUITE -->
