## מה השתנה
בדיקות `test/app_report/`: הוסרו 2 בדיקות כפולות, חוזקה בדיקה חלשה אחת, ואוחד עותק מקומי של ספק מטמון בבדיקות השירות. נקראו כל הקבצים (כולל android_update); השאר נשארו.

| # | קובץ:בדיקה | הקוד הנבדק — מי משתמש בו | למה | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|
| 1 | view/app_report_image_viewer_test.dart — compact portrait at text1.3 fits | `AppReportImageViewer` (נפתח מ-app_report_images_section.dart:183) | רק `takeException` ב-360x800 | אותו קובץ, שורות 303-377: 360x400, שם ארוך, כל ערכות הנושא, גבולות מלבנים | הוסרה. מוטציה: `SizedBox(width: 900)` בשורת הפעולות — 21 בדיקות נכשלות |
| 2 | view/crash_prompt_dialog_test.dart — אל תשלח: הודעת התקיעה | `showCrashPromptDialog` (מסלול הסגירה אינו תלוי בסוג המועמד) | בודקת את אותה הודעה | אותו קובץ: "אל תשאל שוב" + אל תשלח, בודקת גם שלא נשלח דבר | הוסרה. מוטציה: החלפת ההודעה בהודעת שמירה — הבדיקה שנותרה נכשלת |
| 3 | view/app_report_images_section_test.dart — חריגה מהמכסה מציגה הודעה | `AppReportImagesSection` | השם מבטיח הודעה, נבדק רק מספר התמונות | אין | חוזקה: נבדק טקסט ההודעה. מוטציה: הסרת ה-snack — ישנה עוברת, חדשה נכשלת |
| 4 | app_report_service_test.dart — `_MemoryCacheProvider` מקומי | — | עותק של test/test_helpers/memory_cache_provider.dart | אין (אין שינוי בבדיקות) | הוחלף בספק המשותף |

קומיט פורמט נפרד ל-app_report_service_test.dart.

## בדיקות
- `flutter test -j 1 test/app_report` (Flutter 3.50.1): בענף 495 עברו, 0 נכשלו; בבסיס 04dd3bb51 — 497 עברו, 0 נכשלו (הפרש = 2 הבדיקות שהוסרו).
- dart analyze ו-dart format — נקיים. רק קבצי test/ שונו.
<!-- SUITE -->
