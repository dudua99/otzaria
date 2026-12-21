READY
ענף: fix/parallel-edition-icon-7925 @ 465a1c1f70, מעל upstream/dev a1ec75174. ‏2 קומיטים: בדיקה נכשלת (7634813fa7), ואחריה התיקון.
כותרת PR: תיקון issue #7925 — כפתור מהדורה מקבילה שאינה מובנית מציג סמל ספר ולא סמל PDF
שורש: ב-buildParallelEditionsAction הכפתור הראשי השתמש תמיד ב-companionIcon. ‏isCompanion החליף רק את ה-tooltip. זו לא נסיגה, כך היה כבר לפני 32a753c548.
תיקון: iconOf משותף לכפתור הבודד, לכפתור המפוצל ולתפריט. מכסה גם את קורא ה-PDF, שהציג סמל עמודת טקסט. אין הגדרה חדשה.
בדיקות: הבדיקה החדשה נכשלת על dev (U+0E001 מול U+0F3AD). סוויטות קשורות: ענף 690/0, בסיס 689/0.
analyze, format ו-ui_lint נקיים. merge-tree מול 38 PR פתוחים: אין קונפליקט חדש. ‏pubspec.lock לא נכלל.
צילומים אמיתיים: qa-shots/7925-real 2f4f87b9f, ‏before_toolbar ו-after_toolbar. לפי היומן, לפני icon=document_pdf ואחרי icon=book_24. המהדורה החיצונית הוזרקה ברתמה דרך נקודות ההזרקה של ParallelEditionsService (@visibleForTesting), בלי שינוי בקוד האפליקציה.
בדיקה ידנית מומלצת: ספר עם מהדורה מקבילה מהמאגר הלא רשמי, כמו תנ"ך כתר. בסרגל הכלים צריך להופיע סמל ספר.
