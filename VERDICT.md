READY
QA בלתי תלוי ל-7157up. לא נדרשו קומיטים, והענף לא השתנה.
ענף: feat/previous-commentator-arrow-7157 @ 641607ba1, שלושה קומיטים מעל upstream/dev ‏7ebeda0f2.
כותרת ה-PR: תיקון issue #7157 — חץ למפרש הקודם בחלונית המפרשים
Closes #7157. ה-issue פתוח ואין PR פתוח אחר שמכסה אותו. Y-PLONI כתב ב-11.12 שעדיין חסר חץ למפרש הקודם.
כישלון על הבסיס: הבדיקות של הענף הועתקו ל-upstream/dev ‏161265224. commentary_flat_items ו-commentary_panel_toolbar לא מתקמפלות (previousCommentaryGroupTitle ו-onPreviousCommentator חסרים). ב-PDF יש 2 כישלונות, בעיגון יש 1, וב-compact_spacing יש 10. בענף כל 5 הקבצים עוברים (123 בדיקות).
סוויטה קשורה, 77 קבצים (כל מה שמייבא את 4 הקבצים שהשתנו, test/book_common/view ו-test/text_book/view/commentary*):
- בענף: 1067 עברו, 0 נכשלו.
- ב-upstream/dev ‏161265224: ‏1066 עברו, 0 נכשלו.
קראתי את הקוד שורה אחרי שורה. previousCommentaryGroupTitle היא תאומה נכונה של nextCommentaryGroupTitle. היא מחזירה null רק כשיש מפרש יחיד, וגם כשהאינדקס קודם לכותרת הראשונה. ה-record ב-ValueNotifier מושווה לפי ערך, ולכן אין בנייה מחדש מיותרת. חישוב השבירה (buttons.length + 1) נכון, כי הזוג הוא ילד אחד ברשימה. ה-dispose עודכן בשתי החלוניות.
analyze ו-format נקיים על 10 הקבצים. ui_lint יצא עם 0. מחולל הקטלוג (dart run tool/generate_settings_l10n.dart) לא יוצר diff.
merge-tree נקי מול upstream/dev ‏161265224. מול 115 ה-PR הפתוחים אין התנגשות חדשה.
אין הגדרה חדשה ואין קיצור חדש.
צילומים: qa-shots/7157-real @ 1963f7cb0 (אפליקציה אמיתית, בהיר וכהה, לפני ואחרי). הם כבר מופיעים ב-BODY.
להחלטת המתחזקים: גלישה מהראשון לאחרון, או השבתה בראשון. Nathaniel-260 עדיין לא ענה.
