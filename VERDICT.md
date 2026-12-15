READY
QA בלתי תלוי ל-prbody/ta10-5-fix לפי notes/testaudit.md סעיף 4. אין קומיטים חדשים.
ענף: test/audit-tabs-ta10-5, ראש 154de6d97 (על 04dd3bb51; merge-tree מול upstream/dev 1b20b6096 נקי)
כותרת PR: בדיקות tabs: הסרת כפילויות ובדיקה ריקה
1. כל 3 ההסרות אומתו בקריאה. הבדיקה המקבילה מריצה אותו נתיב קוד עם טענות שוות או חזקות יותר, וההסרה השלישית לא בדקה דבר.
2. מוטציות, כולן נתפסו על ידי מה שנשאר:
   - SizedBox.shrink ל-PdfCommentatorsTab ב-reading_screen.dart: regression_test יצא ‎+1 -1
   - חלוקה ב-(n+1) ב-pdfImageCacheBytesForPanes: ‎+3 -3
   - תקרה של 2 חלוניות min(2,n): ‎+5 -1
   - clamp עליון 0.6 ב-minPaneRatioFor: ‎+19 -1
   כך ההסרה השלישית, שאצל המתקן הוכחה בקריאה בלבד, מוכחת עכשיו גם במוטציה.
3. הטבלה נבדקה מול הקוד: pdfImageCacheBytesForPanes נמצאת בפועל ב-lib/pdf_book/utils/pdf_rendering_policy.dart ולא ב-pdf_book_screen.dart (תוקן ב-BODY). השורות המצוטטות נכונות.
4. רק test/ השתנה. אף קובץ לא מופיע ב-testaudit-openprs.txt, ולא הוסרו תגי issue. ‏analyze ו-format נקיים.
בדיקות: ‏test/tabs בענף 971 עוברות, 0 נכשלות; בבסיס 974. ההפרש הוא בדיוק 3. בשלושת הקבצים: 28 מול 31.
התנגשויות: אין. מבין 89 ה-PR הפתוחים שעודכנו מאז 14.12, רק #7499 נוגע ב-pane_drop_geometry_test, בקטע אחר, ו-merge-tree נקי.
פתוח: רשומה ישנה ב-tool/ci/test_timings.json. לא מזיק, ונשאר מחוץ לתחום.
בדיקה חזותית: לא נדרשת, אין שינוי UI.
