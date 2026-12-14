READY
QA עצמאי לתוצאת ta9-4. ענף test/audit-library-view-ta9-4, ראש 2b67f5989 (נוסף קומיט QA אחד).
כותרת PR: בדיקות library/view: הסרת כפילויות בחלונית המצב הריק וחיזוק בדיקת הרמז
- הסרות 1-2 (library_empty_state_widget_test): אומתו ב-3 מוטציות — בכל אחת בדיקה שנשארה נכשלת.
- הסרה 3 (library_empty_state_navigation_test:31) הייתה שגויה לפי כלל "שם מול קלט": השם מבטיח את קשר הרמז↔שמירת החיפוש (library_browser.dart, showSearchElsewhereHint: keepSearch) שקיים ב-lib ולא נבדק בשום מקום. מוטציה !keepSearch / true עוברת בסוויטה הישנה.
  תיקון: קומיט 2b67f5989 מוסיף בדיקת ווידג'ט LibraryBrowser (2 מקרים) ב-library_search_results_grid_test.dart שנכשלת עם המוטציה. ההסרה נשארת, כי הטבלה עצמה נבדקת ב-:6/:13/:20.
- test/library/view: בסיס 593/0 (~1), ענף 592/0 (~1). כיסוי lib/library זהה (3733/3733).
- analyze/format נקיים; רק test/; לא הוסרו תגיות issue; הקבצים לא ברשימת ה-PRים הפתוחים; merge-tree מול upstream/dev נקי.
