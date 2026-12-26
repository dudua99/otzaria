READY
QA קבוצה (T1, 26.12 00:55Z) של prbody/ta14b-g-fix — ענף test/audit-ta14b @ ea4c7fb6e, ללא קומיטים חדשים.
כותרת הקטע: בדיקות ייצוא הערות: חיזוק בדיקת "בחר את המוצגים" בבחירה ידנית
שורה 1 (חיזוק personal_notes_export_dialog_test:360): המוטציה שוחזרה ב-worktree של 52cd389b0 — personal_notes_export_dialog.dart:297 ‏addAll(shown…) → addAll(_rows…): הבדיקה הישנה עוברת, החדשה נכשלת (וגם :195 במצב "לפי ספר" נכשלת, כפי שכתוב בגוף — אותו קוד משותף; החיזוק עדיין נכון כי שם הבדיקה הידנית מבטיח את זה).
"מי משתמש": personal_notes_screen.dart פותח את הדיאלוג — נכון.
ספירות: test/personal_notes/widgets בסיס 219/0/2 = ענף 219/0/2 (שוחזר).
analyze/format נקיים; רק test/; merge-tree מול upstream/dev f742cba60 נקי; אף אחד מ-28 ה-PR הפתוחים לא נוגע בקובץ; אין תגי issue שהוסרו.
