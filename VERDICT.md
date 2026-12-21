READY
7861b — אפשרות ב: בתצוגת מהדורה קטע שאין בו שום שורה של המהדורה (כותרת + שורותיה עד כותרת באותה רמה/גבוהה) לא מוצג; המספור נשמר; TOC של המהדורה בלי הכותרות האלה. אין הגדרה חדשה. palmoni5 נוטה ל-ב ומחכה ל-Y-PLONI — המתאם פותח PR כשמאשרים.
ענף: fix/edition-hide-empty-sections-7861 @ 4d4cc5f0f3c45e36cf72515ccf11e4f98b7dffc7 (5 קומיטים מעל upstream/dev a1ec75174: בדיקה, שכבת נתונים, בדיקה, תיקון, תיקון קטן — קריאה רק במהדורה).
כותרת PR: תיקון issue #7861 — מהדורה חלקית: קטע שאין בו נוסח המהדורה לא מוצג
נתונים אמיתיים (v41, 5732): מהדורת 1961 מסתירה 11–31, כרך ב מסתיר 2–10 (זהה לבדיקה הקודמת על v44).
בדיקות חדשות: 9 (6 נתונים + 3 תצוגה/TOC). בדיקת התצוגה נכשלת בלי השינוי ב-combined_book_screen (אומת); על dev לא מתקמפלות (API חדש).
סוויטות קשורות -j 1: ענף 1504 עברו / 2 דילוג / 0 נכשלו; dev 1495 / 2 / 0.
באמצע: heading_section_scroll_keeps_selection_test נכשל כי ה-repository המזויף (noSuchMethod) לא הכיר את getEditionHiddenLines — תוקן ב-4d4cc5f0f (ה-bloc קורא רק כשיש versionTitle); אחרי זה הכול עובר.
flutter analyze נקי; dart format נקי; ui_lint 0 חדשות. merge-tree מול dev נקי. לא נבדק מול כל ה-PR הפתוחים (נגיעה קטנה ב-text_book_bloc/state, combined_book_screen, books.dart, provider).
צילומים אמיתיים: qa-shots/7861b-real @ df07a4aa8 (לפני/אחרי: blau, blau_end, vol2), מצב אומת מהלוג (שורות מצוירות, TOC, hidden). דוח: prbody/7861b-shots.
לא מכוסה: SimpleTextViewer (צורת הדף); חיפוש בתוך המהדורה עדיין מוצא טקסט כותרת מוסתרת; חורים בתוך קטעים עם נוסח (178 מהדורות/121 ספרים ב-v44) — מחוץ לתחום.
pubspec.lock לא שונה. Fixes #7861.
