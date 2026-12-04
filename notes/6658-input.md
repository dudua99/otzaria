# #6658 קריאה ל-reader.reportTextReaderLocation מקורא טקסט משובץ (embedded) גונבת פוקוס מה-WebView
filed: 2026-12-03 by GZRGZR | labels: bug | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

גמיני מצא את הבעיה בזמן פיתוח תוסף [בתוסף שלי הוא מצא דרך להתגבר על זה], ונתן לי את הנוסח להכניס, אני לא מבין בזה:
### תיאור הבעיה
כאשר תוסף קורא טקסט מוגדר כקורא ברירת מחדל (מצב `embedded`) וקורא ל-`Otzaria.call('reader.reportTextReaderLocation', { index, ref })`, חלון האפליקציה המארח לוקח את הפוקוס מה-WebView של התוסף (`document.hasFocus()` הופך ל-`false`).

כתוצאה מכך, לאחר ניווט ראשון במקלדת (למשל `Ctrl+שמאלה` / `Ctrl+ימינה` לפרק הבא/הקודם), לחיצות מקלדת נוספות מפסיקות להגיע אל ה-WebView עד שהמשתמש לוחץ שוב עם העכבר בתוך אזור הטקסט.

### שלבים לשחזור
1. הפעל תוסף קורא טקסט מותאם כברירת מחדל (`reader.setDefaultTextReader({ enabled: true })`).
2. פתח ספר טקסט ולחץ בתוך אזור הטקסט כך של-WebView יהיה פוקוס (`document.hasFocus() === true`).
3. בצע פעולת ניווט מהמקלדת (כגון `Ctrl+ArrowLeft`) שמעדכנת את המיקום וקוראת ל-`Otzaria.call('reader.reportTextReaderLocation', { index, ref })`.
4. מיד לאחר השלמת הקריאה ל-`reportTextReaderLocation`, לחץ שוב על אותו קיצור מקלדת.

### התנהגות בפועל
- ברגע שמתבצעת הקריאה ל-`reader.reportTextReaderLocation`, הפוקוס עוזב את ה-WebView (`document.hasFocus()` משתנה מ-`true` ל-`false`).
- ניסיונות להחזיר פוקוס מתוך ה-JS של התוסף (`window.focus()` ו-`element.focus({ preventScroll: true })`) אינם מצליחים להחזיר פוקוס חיצוני מהמארח.
- לצורך אימות מדויק, השהינו את הקריאה ל-`reportTextReaderLocation` ב-800ms לאחר לחיצת מקלדת: כל עוד לא עברו 800ms ניתן היה לדפדף ברצף מספר פעמים במקלדת בלי בעיה, וברגע שהדיווח נשלח הפוקוס אבד מיד.

### התנהגות מצופה
קריאה ל-`reader.reportTextReaderLocation` אמורה לעדכן את מצב המיקום, הכותרת בסרגל העליון והפאנלים הצדדיים ברקע מבלי לגנוב את פוקוס המקלדת מה-WebView של קורא הטקסט המשובץ.

### סביבה
- גרסת אוצריא: `0.9.98.1` ומעלה (תמיכה בקורא טקסט משובץ)
- מצב הפעלה: קורא טקסט ברירת מחדל (`embedded`)

## Comments
