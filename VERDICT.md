READY
QA עצמאית של prbody/ta3-2-fix, לפי סעיף 4 של notes/testaudit.md. לא נוספו קומיטים.
ענף: test/audit-widgets-ta3-2, ראש ea7566b65 (בסיס 2db9730de). השינוי רק בשני קבצים תחת test/.
כותרת PR: בדיקות widgets: חיזוק שלוש בדיקות חלשות
שורות 1 ו-2 (rtl_selection_shortcuts): אומתו. המוטציה בשורה 367 (word→false) מפילה את 2 הבדיקות החדשות, והגרסה הישנה שלהן עוברת בה.
שורה 3 (responsive_action_bar): הטענה ב-BODY המקורי שגויה. הבדיקה הישנה לא עוברת במוטציה (onPressed ?? () {}), אלא נכשלת (-1) על הצבע המעומעם: IconButton מעמעם רק כש-onPressed הוא null. מה שנכון בטענה: ההצהרה expect(pressed, isEmpty) הייתה מתה. השינוי עדיין תקין, כי הוא מחליף הצהרה מתה בבדיקה ישירה של onPressed. תיקנתי את התיאור ב-BODY.md: זה ניקוי, לא סגירת פער.
שורת הרווח שנוספה בין ה-imports בקובץ responsive_action_bar_test היא תוצאה של dart format. גרסת הבסיס לא הייתה מעוצבת, ולכן השורה נשארת.
"מי משתמש בו היום": RtlSelectionShortcuts משמש 8 קבצי lib, ו-menuHeaderActions משמש 4. הבדיקה המקבילה rtl_text_field_word_selection_test בודקת offsets מדויקים (3/7).
סוויטה, test/widgets/text/ (23 קבצים) + responsive_action_bar_test עם -j 1: בבסיס 304 עברו ו-0 נכשלו. בענף 304 עברו ו-0 נכשלו.
analyze ו-format נקיים. אין קובץ מ-testaudit-openprs.txt.
merge-tree מול upstream/dev נקי. מול 50 ה-PR הפתוחים אין התנגשות חדשה.
החלטה למתאם: אם PR של חיזוק אמור להכיל רק חיזוקים שהוכחו במוטציה, אפשר להוציא את קומיט ea7566b65 מה-PR. אני ממליץ להשאיר אותו, כי הוא מסיר הצהרה מתה ומטעה.
בדיקה ויזואלית: לא נדרשת.
