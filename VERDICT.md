NOT READY
NEEDS REPORT: בדוח f5098538-dfdb-4300-a99d-2ccee79106df — לחפש ב־errors/diagnostics את הודעת השגיאה של האינדוקס עצמו (Tantivy / search index / "אינדקס" — הודעה, stack ושעה), את מצב האינדקס (הושלם/נעצר/נפגם, אחוז) ואת צילום המסך של ההודעה שהופיעה; וכן אם יש שגיאות נוספות מאותו יום מלבד checkForUpdate.
סיבה: לפי כלל "אין ניחושים". הלוג שצורף לדיווח (מ־3.11, והמדווח עצמו כתב להתעלם מהשעה) הוא רק כשל DNS ל־api.github.com בבדיקת עדכוני ספרייה — לא שגיאת אינדוקס.
את מקרה ה־DNS הקוד ב־upstream/dev כבר מטפל: lib/library_update/bloc/library_update_bloc.dart:343-362 (_checkFailureState, נוסף ב־5471c2a4b) ממפה שרת עדכונים שאינו נגיש ל־LibraryUpdateStatus.disconnected ולא לשגיאה; קיימות בדיקות לכך (test/library_update/library_update_bloc_test.dart). כך שאין כאן באג קוד מוכח.
"אינדקס עם הודעת שגיאה" — ההודעה עצמה לא צורפה; ללא נתוני הדוח אין דרך לשחזר או לאתר את הגורם.
הסוגיה פתוחה (נבדק 1.12), אין PR פתוח עליה. לא נוצר ענף תיקון.
