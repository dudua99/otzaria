NOT READY
LIBRARY: Otzaria/toldot-gedolei-yisrael config/work_books.json +149 links; patch ready in this branch (work_books-8355m.patch), not pushed there

תיקון נתונים בלבד לפי notes/new28.md 8355m. אין קוד אפליקציה ואין ענף באפליקציה.
- 618 חיבורים לא ממופים עם כותר זהה לספר יחיד ב-v44. 149 נכנסו לתיקון (148 + "זכרון זאת" → "זכרון זאת (לובלין)"), כולם עם הוכחת אותו מחבר (מזהה מחבר בקטלוג, שם, שנים, שנת דפוס) — ACCEPTED.md.
- 40 ספקות (6 בשם, 34 בלי מחבר ב-v44) ו-430 מחבר אחר — DOUBTFUL.md. כולל חשד לטעות מחבר בספרייה: "מגיני שלמה" (ספר 7280) רשום על רבי אברהם יהושע השיל מאפטא.
- validate.py: 0 שגיאות (בסיס 0). unittest: 60/61 עוברות, בבסיס אותו דבר (חסר mwparserfromhell).
- חבילה לאפליקציה: 341 חיבורים עם books (היו 192), 335 נפתחים ב-v44.
- 30 שורות אקראיות נבדקו ביד: כולן נכונות (טבלה ב-BODY.md).
- בסיס: toldot-gedolei-yisrael c218b4fc. commit התיקון: 1774fba0 (מקומי, בקובץ ה-patch). הודעת commit באנגלית כמו בהיסטוריה של המאגר.
- להחלטת המתחזקים/הבעלים: לפתוח PR במאגר toldot-gedolei-yisrael עם ה-patch ולשחרר גרסה חדשה של החבילה.
