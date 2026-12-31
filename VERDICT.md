READY
ענף: test/flaky-3112 @ 15f5714f5 (שני commits על upstream/dev aa70ad07f, בבדיקות בלבד).
כותרת PR: תיקון: הבדיקה מחכה לכתיבת errors.txt שהיא עצמה גרמה לפני מחיקת תיקיית הנתונים
הקובץ הפתוח: <dataRoot>/logs/errors.txt. LibraryBloc רושם בו את שגיאת הקטלוג שהבדיקה השנייה מזריקה, דרך ErrorLogFile.appendInBackground (isolate).
ההמשך של הכתיבה רשום ב-fake zone של testWidgets ולא מסתיים לעולם, ולכן tearDownAll מחק את התיקייה בלי לחכות לכתיבה. ב-Windows, עם write-through איטי, זה errno 32.
הוכחה דטרמיניסטית: ב-dev flushPending ב-tearDownAll ממתין תמיד את כל ה-timeout (3/3). בענף הוא חוזר מיד.
commit 1 (בדיקה בלבד) נכשל על dev, ו-commit 2 (flushErrorLog) מתקן.
אין retry ואין try/catch: מי שמחזיק את הקובץ הוא הקוד שלנו.
בדיקות דומות: 89 קבצים עם תיקיית נתונים זמנית ו-testWidgets נבדקו עם מונה מקומי. רק הקובץ הזה השאיר כתיבה תלויה.
test/navigation עם -j 1: בענף 839 עברו ו-1 נכשל, ב-dev אותו דבר. הכישלון זהה ולא קשור (navigation_repository_test, הרצה כ-root).
Windows: windows-latest בפורק, run 52941537502, 30 עותקים עם -j 4. בענף 120/120. ב-dev גם 120/120 (לא שוחזר ב-30). התוצאות בענפים tmp/flaky31-out-*.
analyze/format נקיים, ui_lint ללא הפרות חדשות. אין קונפליקט מול dev. אף PR פתוח (54) לא נוגע בקבצים.
Refs #5216 (issue המעקב של בדיקות flaky). אין שינוי חזותי.
