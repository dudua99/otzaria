NOT READY
NEEDS REPORT: בדוח 46f6fc85-228a-4d34-8e7d-f0694f5bcac7 (וגם בדוח של #6317) — לחפש בקובץ מצב החלונות ובאירועי windows.open / windows.events (אם קיימים בגרסה 0.9.98+99803) לכל slot: האם יש open בלי firstFrame, firstFrame בלי revealed, או revealed+firstFrame עם visible=true. לבדוק מספר ה-views בתהליך, מידות ה-view הלבן, ושגיאות ב-errors.txt / minidump בזמן הפתיחה. בנוסף: האם החלון הלבן נשאר יותר מ-20 שניות (timeout של view_window_opener).
סיבה: חלון לבן ב-Windows בלבד, בלי צעדי שחזור. גם הניתוח הטכני של yom-chadash (28.11) אומר שהסיבה לא הוכחה ושצריך את הדוח. palmoni5 (29.11) מציין שבגרסה הזו עדיין אין יומן חלונות (נוסף ב-#5475), ולכן ייתכן שיידרש דוח מגרסה חדשה יותר.
לפי הכלל "לא מנחשים": לא נכתב קוד ולא נדחף ענף תיקון.
ענף: אין.
