## מה השתנה

בבדיקות של tabs: הוסרו 3 בדיקות — קובץ שלם של בדיקה אחת שכפל בדיקה חזקה ממנו, בדיקה שנובעת מערכים מדויקים בבדיקות אחרות, ובדיקה שלא בודקת דבר.

| # | קומיט | בדיקה | הקוד הנבדק | למה מיותרת | בדיקה מקבילה | פעולה (+מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 2e267f9c7 | reading_screen_combined_commentary_tab_test.dart (כל הקובץ) | ReadingScreen + PdfCommentatorsTabScreen | אותו מארז ו-finder (findsNWidgets(2)) | reading_screen_regression_test.dart:45, שמוסיפה בדיקות גיאומטריה | הוסרה — כפילות |
| 2 | 4cb6be2db | pane_memory_budget_test: 'התקציב יורד ככל שמתווספות חלוניות' | pdfImageCacheBytesForPanes (pdf_book_screen.dart) | נובע מהערכים המדויקים ל-1 ול-2 חלוניות ומלולאת 'התקציב הכולל נשמר' | אותו קובץ:22,26,30 | הוסרה — כפילות. חלוקה ב-(n+1): הבדיקות הנשארות נכשלות |
| 3 | 154de6d97 | pane_drop_geometry_test: 'הרצפה משאירה תמיד מקום לשתי חלוניות' | minPaneRatioFor | min<=1-min שקול ל-min<=0.5 (נבדק בבדיקה אחרת); extent*min>=0 תמיד נכון | אותו קובץ:'הרצפה לעולם אינה עולה על מחצית' | הוסרה — לא בודקת דבר. תקרה 0.6: הבדיקה הנשארת נכשלת |

הערה: tool/ci/test_timings.json עדיין מזכיר את הקובץ שנמחק; זה משמש רק לשקלול shards ואינו שובר דבר (מחוץ לתחום test/ ולכן לא שונה).

## בדיקות

הקבצים pane_memory_budget, pane_drop_geometry ו-reading_screen_regression עוברים (28 בדיקות בריצה המשולבת). dart analyze ו-format נקיים. לא הורצה השוואת כיסוי lcov.

<!-- SUITE -->
