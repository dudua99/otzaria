READY
QA עצמאי לתוצאת ta9-12. ענף test/audit-empty-library-ta9-12, ראש 8b683d559 (לא נוספו קומיטים).
כותרת PR: בדיקות empty_library: הסרת בדיקה כפולה של סף FAT32
- ההסרה אומתה: הערך 4500000000 עצמו נבדק גם דרך volumeCanHoldLibrary באותו קובץ.
- 2 מוטציות: סף +150MB → 2 בדיקות שנשארו נכשלות; חסימה רק מתחת ל-4.45GB (פוגעת רק בערך שהוסר) → "כרטיס FAT32 בבורר המיקום" נכשלת.
- test/empty_library: בסיס 250/1, ענף 249/1 (בסיס 2db9730de). הכשל הקיים זהה בשניהם (library_package_import_bloc_test, ריצה כ-root) — לא קשור.
- כיסוי זהה (4448/4448). analyze/format נקיים; רק test/; אין תגיות issue; הקובץ לא ברשימת ה-PRים הפתוחים; merge-tree מול upstream/dev נקי.
