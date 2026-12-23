READY
QA עצמאי ל-8054o. ענף feat/open-commentator-from-preview-8054 @ 0bdf661d5 (2 קומיטים מעל upstream/dev 5d9aabf7e: בדיקה 6663dbe67, תיקון 0bdf661d5). לא נדחף שום תיקון — אין צורך. BODY.md של prbody/8054o-fix נשאר כמו שהוא.
כותרת PR: תיקון issue #8054 — כותרת ההצצה של מפרש פותחת את ספר המפרש. Fixes #8054, Fixes #8048.
1. קוראים: buildCommentatorsContextMenuChildren נקרא בשלושה מקומות. combined_book_screen (תצוגה רגילה, תצוגה מפוצלת וחלון שני עוברים דרכו) ו-simple_text_viewer (צורת הדף) מעבירים onOpenLink = openLinkTarget, בדיוק כמו onOpenLink של תפריט הקישורים באותם מסכים. pdf_book_screen לא מעביר previewLinksByCommentator, ולכן אין שם הצצה ואין רגרסיה. CommentatorLinksPreview נבנה רק מתוך commentators_menu.
2. מפרש בלי ספר / ספר מוסתר / מסד מצורף / ספר נעול: הלחיצה עוברת ב-openLinkTarget → buildLinkTargetTab, אותו מסלול כמו בהצצת קישור, ולכן ההתנהגות זהה. "הערות" (#7926) לא השתנו.
3. כמה קטעים: כל כותרת מוצגת מקבלת את הקטע שלה (open(link)); כותרת שחוזרת על הקודמת מוסתרת כולה (SizedBox.shrink), כך שאין כפתור "פתח" כפול. הבדיקה "מקום חדש פותח את הקטע שלו" לוחצת על המקום השני ומקבלת את הקטע השלישי.
4. Ctrl+לחיצה / לחיצה אמצעית: אין גם בהצצת קישור (InkWell.onTap בלבד) — עקבי. מקלדת: אותו רכיב LinkHoverPreviewContent כמו בהצצת קישור.
נכשל על dev: שתי הבדיקות החדשות לא מתקמפלות (No named parameter 'onOpenLink'; onOpen(link)). עוברות בענף. ההוכחה ההתנהגותית: צילומים אמיתיים qa-shots/8054-real @ ea775760e (לפני: רש"י נוסף לחלונית; אחרי: נפתחה לשונית רש"י על בראשית בשורות 4–6).
סוויטה -j 1, 110 קבצים (כל מה שמייבא commentators_menu, commentator_links_preview, link_context_menu_entry, combined_book_screen או simple_text_viewer): ענף 1273/~0/-0, dev 1272/~0/-0 (ההפרש: הבדיקה החדשה בתפריט).
analyze ו-format על 8 הקבצים: נקי. ui_lint: אין הפרות חדשות. merge-tree: נקי מול dev 5d9aabf7e, ואין קונפליקט חדש מול 67 ראשי PR שלא מוזגו (מ-#7700). רשימת ה-PR הפתוחים לא נגישה מכאן (API חסום).
להחלטת המתחזקים (כמו ב-8054o): הכותרת פתחה קודם את החלונית; עכשיו רק שם המפרש פותח אותה.
אין הגדרה חדשה. בדיקה חזותית מקומית אינה נדרשת מעבר לצילומים הקיימים.
