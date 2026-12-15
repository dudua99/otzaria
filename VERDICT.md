READY
QA בלתי תלוי ל-ta14-2 (notes/testaudit.md סעיף 4). אין קומיטים חדשים — הענף נשאר כפי שהוא.
ענף: test/audit-app-report-ta14-2 @ 11aed73a1 (5 קומיטים על upstream/dev 04dd3bb51; רק קבצי test/app_report).
כותרת: בדיקות app_report: הסרת כפולות וחיזוק בדיקה חלשה
הסרה 1 (צופה תמונות, 360x800 text1.3): הבדיקות המקבילות (360x400/420x400/1200x900 × עריכה × 3 ערכות, text1.3, שם ארוך) מחמירות יותר — אותו רוחב, גובה קטן יותר, ובצופה אין ענף פריסה לפי גובה/כיוון. מוטציה (SizedBox(width: 900) בשורת הפעולות): 21 בדיקות נכשלות בקובץ — שוחזר.
הסרה 2 (crash dialog, "אל תשלח" לתקיעה): _dismiss/listener אינם תלויים בסוג המועמד (crash_prompt_dialog.dart:158,184-193). מוטציה (הודעת השלכה → הודעת שמירה): "אל תשאל שוב + אל תשלח" נכשלת — שוחזר.
חיזוק 3 (חריגה מהמכסה): מוטציה (הסרת UiSnack ב-tooMany): הבדיקה הישנה עוברת, החדשה נכשלת — שוחזר.
איחוד 4: ה-helper המשותף test/test_helpers/memory_cache_provider.dart זהה, פרט ל-getValue שמחזיר ברירת מחדל בסוג לא תואם במקום לזרוק — לא משנה בדיקות.
עמודות "מי משתמש" והבדיקות המקבילות נבדקו ב-git grep — נכונות (AppReportImageViewer נפתח מ-app_report_images_section.dart).
אף קובץ מ-notes/testaudit-openprs.txt; לא הוסרו תגי issue.
בדיקות (Flutter 3.50.1, -j 1, test/app_report): ענף 495/0 כשל; בסיס 04dd3bb51 — 497/0 (ההפרש = 2 שהוסרו). הבסיס הורץ בפועל.
dart analyze test/app_report נקי; dart format --set-exit-if-changed נקי (3.50.1) על כל הקבצים שנגעו.
merge-tree מול upstream/dev הנוכחי (8e7cad385) נקי; 60 PRs פתוחים — אין קונפליקט חדש.
אין שינוי ממשק — אין צורך בבדיקה ויזואלית.
