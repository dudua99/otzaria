## #7676 — הודעה אדומה אחרי "בנה אינדקס" (תשובת המדווח 21.12)

צילום המסך לא נקרא: otzaria.org חסום בסביבת הענן. לפני שממשיכים, צריך OCR מקומי של הצילום.

### ההודעות האדומות האפשריות (dev a1ec75174 לעומת 0.9.98.3 6be9c0acd)

| טקסט (0.9.98.3) | מתי | מקור | ב-dev |
|---|---|---|---|
| "פתיחת אינדקס החיפוש נכשלה — האינדוקס הושהה. נסה להפעיל מחדש את התוכנה" | לחיצה על "בנה אינדקס" (StartIndexing) כשהמנוע רץ על אינדקס זמני כי אינדקס הדיסק לא נפתח. גם החיפוש לא עובד. | `IndexingRepository` (בדיקת `isTempFallback`, ‏indexing_repository.dart ~403) ← `TantivyDataProvider._openTempFallbackEngine` | קיים. ההודעה כוללת את הנתיב והנחיה (`LibraryMessages.searchIndexOpenFailed`), והסיבה נרשמת ב-errors.txt בשם "Search Index Open Failure" (15579347f2) |
| "אינדקס לא קיים, לא ניתן לבצע חיפוש זה ללא אינדקס." | הרצת חיפוש כשהאינדקס מסומן כחסר | `search_dialog.dart` `_performSearch` (`LibraryMessages.searchIndexMissing`) | קיים. #7788 מונע שכשל בקריאת רשימת הספרים יוצג כאינדקס חסר |
| "איפוס אינדקס החיפוש נכשל…" | "אפס ובנה מחדש" שנכשל | `indexing_bloc.dart` (`searchIndexResetFailed`) | חדש ב-dev, לא קיים ב-0.9.98.3 |
| עדכון אינדקס של ספרים מוסתרים נכשל | אחרי אינדוקס, כשיש התאמה ממתינה של ספרים מוסתרים | `indexing_bloc.dart` (`hiddenBooksIndexUpdateFailed`) | קיים |

### רשת
לא נמצאה תלות ברשת באף מסלול של אינדקס או חיפוש מקומי.

### מה חסר כדי להכריע
1. טקסט ה-OCR של הצילום.
2. מהמדווח, אחרי עדכון ל-0.9.99:
   - errors.txt (רשומת "Search Index Open Failure" עם Index path ו-Error);
   - רשימת התיקיות ב-C:\ProgramData\otzaria;
   - האם נתיב האינדקס בהגדרות הספרייה הוא ברירת המחדל.

Refs #7676
