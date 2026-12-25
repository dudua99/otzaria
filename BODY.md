## test/plugins/services

### מה השתנה
שלושה קבצים, 3 קומיטים (קובץ אחד וסוג שינוי אחד בכל קומיט): שתי בדיקות חוזקו ובדיקה אחת אוחדה לתוך בדיקה קיימת (‏-1 בדיקה).
- `plugin_report_service_test.dart` — בדיקה אחת חוזקה (הקלט לא בדק את מה שהשם מבטיח).
- `plugin_installer_service_test.dart` — «ביטול לפני הסיום אינו משנה דבר» אוחדה לתוך «אסימון לוואי נשמר רק בסיום התקנה מוצלחת».
- `bundled_plugin_seed_service_test.dart` — בדיקה אחת חוזקה (`isNotNull` → הערך המדויק).

נקראו כל הבדיקות שנוספו ל-dev אחרי הסקירה הקודמת בשמונה קבצים שכבר נסקרו (כ-55 בדיקות חדשות): `plugin_report_service_test` (‏29, קבוצת התמונות), `plugin_installer_service_test` (‏9, אמון קשור לארכיון), `bundled_plugin_seed_service_test` (‏5), `plugin_extended_validator_startup_test` (‏4), `plugin_update_check_service_test` (‏2), `plugin_archive_extractor_test` (‏2), `plugin_toolbar_registry_test` (‏1), `plugin_fs_service_test` (‏1). כל השאר נשארו כמו שהם.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | bf4d6a9d6 | `plugin_report_service_test.dart:760` «שליחה חוזרת של אותו מזהה אינה כופלת בין שני הסוגים» | `PluginReportService._enqueueIfNeeded` (‏`lib/plugins/services/plugin_report_service.dart:544`), שמחפש את המזהה בתור הטקסט ובתור התמונות יחד; נקרא מ-`submitReport` ו-`submitPendingReport` (שורות 181, 198, 208) — דיווח על תוסף מהגשר ומפאנל הדיווחים | השם מבטיח שאין כפילות בין תור הטקסט לתור התמונות, אבל הקלט שלח פעמיים דיווח עם תמונות — שניהם לאותו תור. אם החיפוש נעשה רק בתור של הסוג של הרשומה, הבדיקה עדיין עוברת. | «שליחה חוזרת של אותו דיווח לא יוצרת כפילות בתור» (:282) — תור הטקסט בלבד | עכשיו אותו מזהה נשמר קודם בתור הטקסט ואחר כך נשלח פעמיים עם תמונות, ונבדק שבתור יש `['i-1']` אחד. מוטציה: ב-`_enqueueIfNeeded` (:545) ‏`_rowIdsOf(…)` → `_reports.idsWhere(_kindFor(record), 'reportId', …)` — הישנה עוברת, החדשה נכשלת (`['i-1', 'i-1']`); שום בדיקה אחרת בקובץ לא נכשלת. |
| 2 | ce9b463a6 | `plugin_installer_service_test.dart:310` (בבסיס) «ביטול לפני הסיום אינו משנה דבר» | `PluginInstallerService.prepareInstall` (רושם את האסימון כממתין, שורה 187) ו-`cancelInstall` (שורה 380); נקראים מ-`plugin_system_bloc.dart` (התקנה, 5 קריאות ל-`cancelInstall`) ומ-`bundled_plugin_seed_service.dart:206` | הבדיקה מכינה התקנה עם אסימון לוואי, מבטלת, ובודקת שמאגר האמון ריק. אבל `cancelInstall` אינו נוגע במאגר האמון — המאגר ריק כבר אחרי ההכנה, וזה בדיוק מה שהבדיקה המקבילה בודקת באמצע. ביטול שאינו מסיר את הרשומה הממתינה לא נתפס גם על ידי הבדיקה הזו. | «אסימון לוואי נשמר רק בסיום התקנה מוצלחת» (:276) — אותה הכנה, בודקת שהמאגר ריק לפני הסיום ומלא אחריו | אוחדה: הטענה הייחודית `latestIatOf(id) == null` עברה לבדיקה המקבילה אחרי ההכנה. מוטציה 1: `prepareInstall` שומר את האסימון כבר בהכנה (`recordInstall` אחרי שורה 191) — הבדיקה שנשארה נכשלת. מוטציה 2: מחיקת `_pendingArtifacts.remove` ב-`cancelInstall` (שורה 381) — אף בדיקה לא נכשלת, גם לא זו שאוחדה. |
| 3 | 4bea3d3eb | `bundled_plugin_seed_service_test.dart` «בלי קובץ לוואי: מותקן כרגיל, בלי סימון» | `BundledPluginSeedService.seedPending` (נקרא מ-`plugin_system_bloc.dart:304` בהפעלה) → `PluginInstallerService.finalizeInstall`, ששומר את הגרסה וה-SHA-256 של הארכיון (`plugin_installer_service.dart:332`) | בדקה רק `artifactOf('test.bundled')` ‏`isNotNull`, אף שהערך ידוע: גרסה 1.0.0 וה-SHA-256 של הארכיון המצורף. | «אסימון לוואי נשמר רק בסיום התקנה מוצלחת» (`plugin_installer_service_test.dart:276`) בודקת את הערך המדויק במסלול ההתקנה הידנית | נבדק הערך המדויק `PluginArtifact(version: '1.0.0', sha256: <SHA של הארכיון>)`. מוטציה: `plugin_installer_service.dart:332` ‏`sha256: pending.sha256.substring(1)` — הישנה עוברת, החדשה נכשלת. |

נשקל ונדחה: «סקריפט אופליין כולל את התמונות» (`plugin_report_service_test.dart:1209`) נראתה כפולה של `test/services/plugin_report_offline_images_test.dart:170`, שמריצה את הסקריפט באמת ובודקת שהתמונות מגיעות כלשונן. אבל המקבילה מדלגת על עצמה כשאין bash/curl/Python 3 (או PowerShell), והבדיקה הזו רצה תמיד — נשארה.

### בדיקות
- `test/plugins/services`: בסיס (upstream/dev 52cd389b0) ‏2367 עברו / 0 נכשלו / 12 דולגו ← ענף 2366 / 0 / 12 (‏-1 = הבדיקה שאוחדה).
- כיסוי (`--coverage test/plugins/services`): 23390 שורות מכוסות בבסיס, 23484 בענף; 0 שורות אבדו. 94 השורות שנוספו כולן ב-`lib/search/` וב-`tantivy_data_provider.dart` (מסלולי חיפוש שתלויים בתזמון), לא בקוד ששלושת הקבצים בודקים.
- כל מוטציה הורצה ב-worktree נפרד של upstream/dev והקוד שוחזר.
- `dart analyze` ו-`dart format --set-exit-if-changed` על שלושת הקבצים — נקיים. רק קבצים תחת `test/` השתנו; אף PR פתוח לא נוגע בהם.

<!-- SUITE -->
