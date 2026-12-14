COMMENT-READY
מחקר בלבד, בלי שינוי קוד ובלי PR. התשובה נמצאת ב-COMMENT.md, עבור palmoni5 ב-#6484.
- פורמטים ב-Windows (מהקוד, dev aa2dcb38d): ‏CF_UNICODETEXT, ‏"HTML Format" (CF_HTML ‏0.9, UTF-8) ו-"text/html" רשום. אין RTF ואין פורמטים של Word.
- תיעוד רשמי (VBA-Docs, Word.Options): "from other programs" = "external source, such as a webpage". "between documents" = "another Microsoft Office Word document". לפיו אוצריא היא "תוכנה אחרת".
- לא נמצא מקור רשמי שמסביר איך וורד מזהה את המקור, ולא נמצא תיקון מתועד.
- Chrome כותב את אותו מבנה (CF_UNICODETEXT ו-HTML Format באותה מעטפת) ומוסיף SourceURL. המקור: chromium ui/base/clipboard.
- המלצה: בדיקה מקומית עם Word, להשוות הדבקה מאוצריא מול Chrome כשההגדרה היא "שמור טקסט בלבד". אם אין הבדל, לסגור עם הפניה ל-Ctrl+Shift+V ולקיצור "ללא עיצוב".
- מגבלה: support.microsoft.com ו-learn.microsoft.com חסומים בסביבה הזו. את דפי VBA-Docs קראתי מהמקור שלהם ב-GitHub ‏(MicrosoftDocs/VBA-Docs). את תיאור "מיזוג עיצוב" קיבלתי מתקציר חיפוש של מאמר התמיכה. דוגמת ה-CF_HTML שוחזרה מהקוד ולא נלכדה מ-Windows.
