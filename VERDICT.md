NOT READY
OWNER DECISION: new setting
- הענף מוסיף מפתח Settings חדש: 'key-shortcut-toggle-all-commentaries' (ShortcutValidator.toggleAllCommentariesKey, ברירת מחדל ריקה). הוא מוסיף גם שורה חדשה בהגדרות ← קיצורים ← ספר, ורשומת חיפוש בהגדרות. לפי הכלל הקבוע מ-27.11 ("no new Settings key") זו הגדרה חדשה, ולכן ההחלטה של הבעלים. כך גם סווג המקרה הזהה #6837 (prbody/6837-fix).
- אין התנהגות סבירה בלי הגדרה: palmoni5 ביקש במפורש קיצור אופציונלי, ו-Y-PLONI התנגד לקיצור ברירת מחדל (ב-#6837). האפשרויות: לאשר את הקיצור האופציונלי כמו שהוא, או לוותר.
בדיקת QA (אם הבעלים יאשר — הענף מוכן טכנית, בלי שינויים ממני):
- ענף fix/expand-collapse-all-shortcut-6836 @ 9c9be6bb1. כותרת ה-PR: "תיקון issue #6836 — קיצור מקשים אופציונלי להרחבת/כיווץ כל המפרשים". Closes #6836. לא דחפתי קומיטים.
- כשל על הבסיס אומת: על 7c1648432 בדיקת commentators_tab_top_bar לא מתקמפלת (אין onToggleAllExpanded); shortcut_validator_test נכשל (המפתח חסר); shortcuts_settings_search_test נכשל (מצפה ל-56). בענף כולן עוברות.
- הקוד: קיצור ריק לעולם אינו מתאים (normalizeShortcut ריק ← false), ולכן אין שינוי התנהגות כשהמשתמש לא הגדיר קיצור. הקיצור לא פועל בזמן הקלדה. בחלוניות טקסט ו-PDF הוא מוצב לפני דיווח-הטעות, עם ?? שממשיך לטיפול הקודם.
- בדיקות (test/shortcuts, test/book_common, test/text_book/view, shortcuts_settings_search; -j 1): בענף 3278 עברו / 2 נכשלו; ב-dev 3277 / 1.
  · הכישלון הראשון זהה בשניהם: טעינת test/pdf_book/view, תיקייה שלא קיימת.
  · הכישלון הנוסף בענף הוא page_shape_super_commentary_wait_test ('אינו נתקע בטעינה אינסופית', LoadingIndicator), בדיקה לא יציבה שקיימת גם ב-dev. בהרצה בודדת: dev נכשל 3/3, ענף 1/3 עבר. הענף לא נוגע בצורת הדף.
- analyze ו-format נקיים. merge-tree מול upstream/dev 69bdf99ca נקי. מול 43 ה-PR הפתוחים אין קונפליקט חדש.
- אין שינוי חזותי מלבד שורה בהגדרות הקיצורים. מומלצת בדיקה ידנית קצרה ב-Windows אם הקיצור יאושר.
