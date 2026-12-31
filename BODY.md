## test/plugins/services/

## מה השתנה
קובץ אחד: test/plugins/services/plugin_installed_archive_prover_test.dart — חוזקה בדיקה אחת שלא הייתה נכשלת אילו ההתנהגות שבשמה נשברה (הבדיקה הפכה לקבוצה של שני מקרים). נקראו במלואם שני הקבצים של test/plugins/services שנוספו או השתנו ב-dev מאז 31.12 בבוקר (plugin_installed_archive_prover_test החדש, ושלוש הבדיקות החדשות ב-plugin_trust_store_test), והושוו לבדיקות האחיות שמשתמשות באותו קוד — כל השאר נשארו. לא שונה קוד ב-lib/.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | cae83f2c7 | test/plugins/services/plugin_installed_archive_prover_test.dart:210 'קישור סימבולי בתיקיית ההתקנה → אין סימון' | `PluginInstalledArchiveProver._filesOf` (plugin_installed_archive_prover.dart:137-140, השורה `if (entity is Link) return null;`) — נקרא מ-`_sameFiles`, ו-`prove` נקרא מ-plugin_updates_cubit.dart:178 (השלמת רישום ארכיון להתקנה בלי ארכיון רשום) | הקישור החליף את js/app.js, ולכן רשימת הקבצים בתיקייה שונה מהארכיון גם אילו קישורים היו מדולגים בשקט — השורה שדוחה קישור לא נבדקה; קישור נוסף שמצביע מחוץ לתיקייה היה מקבל סימון | אין — שאר הבדיקות בקובץ לא יוצרות קישור | חוזקה: קבוצה של שני מקרים — קישור במקום קובץ של הארכיון (המקרה הקיים), וקישור נוסף ליד כל קובצי הארכיון; בשניהם נבדק גם שההורדה קרתה (`downloads` באורך 1), כדי ש"אין סימון" לא יגיע מעצירה מוקדמת. מוטציה: plugin_installed_archive_prover.dart:140 `return null;` ← `continue;` — הבדיקה הישנה (8 מתוך 8 בקובץ) עוברת, המקרה החדש נכשל |

## בדיקות
- test/plugins/services, בסיס upstream/dev 7c7efc06c מול הענף: עברו 2471 / דולגו 12 / 0 נכשלו → עברו 2472 / דולגו 12 / 0 נכשלו (+1 — המקרה החדש של הקישור).
- כיסוי (`--coverage test/plugins/services`): plugin_installed_archive_prover.dart ‏54 = 54 שורות, plugin_trust_store.dart ‏196 = 196. בסך הכול 24715 בבסיס ← 24708 בענף: 7 השורות (core/error_log_file.dart 265-267, reports/report_queue_flush.dart 33-37) אינן מורצות כלל על ידי הקובץ ששונה (0 שורות שלהן בכיסוי של הקובץ לבדו, בבסיס ובענף) — אלה טיימרים ברקע של קבצי בדיקה אחרים.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקי.
- רק test/ השתנה; אף PR פתוח לא נוגע בקובץ; לא הוסרו שורות עם תג issue.

<!-- SUITE -->
