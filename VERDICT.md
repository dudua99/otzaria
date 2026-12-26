READY
QA בלתי תלוי (T3) של prbody/ta10b-g-fix — ענף test/audit-ta10b @ 9d3141986 (קומיט אחד, T2). אין קומיטי תיקון.
כותרת: בדיקות שמור וזכור: חיזוק בדיקת גובה דיאלוג הוספת הספרים
1. חיזוק: המוטציה שוחזרה — lib/tools/shamor_zachor/widgets/add_books_to_tracking_dialog.dart:176 הגורם 0.95 במקום AppDialogSize.maxHeightFactor: כל 9 הבדיקות הישנות בקובץ עוברות, בענף הבדיקה החדשה נכשלת (+8 -1).
2. אין בדיקה מקבילה שבודקת את גובה הדיאלוג; "מי משתמש היום" נכון (showAddBooksToTrackingDialog ← shamor_zachor_main_screen.dart:283).
3. הערה: הבדיקה מנוסחת באותה נוסחה כמו הקוד (גובה החלון × maxHeightFactor), כך ששינוי הקבוע עצמו במערכת העיצוב לא ייתפס — זה מכוון: הבדיקה מקבעת שהדיאלוג משתמש בגובה המלא של המערכת ולא בגובה אחר.
4. test/shamor_zachor בסיס f742cba60 217/0/0 = ענף 217/0/0; כיסוי 8345 = 8345, 0 אבדו; analyze/format נקי; merge-tree מול upstream/dev נקי; רק test/; אין PR פתוח שנוגע בקובץ.
