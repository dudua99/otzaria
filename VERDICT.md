READY
QA בלתי תלוי (00-W1) של fix/hide-link-report-personal-books-8211 @ 84c34e27b. לא נדחפו commits: לא נמצא מה לתקן.
כותרת ה-PR: תיקון issue #8211 — אין "דווח על יעד הקישור" בספר אישי. Fixes #8211 (תיקון מלא של מה שהאישו מבקש).
- הבדיקה `a personal book offers no link target report (#8211)` הועתקה ל-upstream/dev (6e64afe72) ונכשלה שם; עוברת בענף.
- שורש: 1ef96ef50 (#4614) אומת. כל שש נקודות הקריאה (selected_line_links_view, combined_book_screen, simple_text_viewer x2 כולל חלונית הקישור הצפה, commentary_list_items, pdf_commentary_panel) עוברות דרך ContextMenuUtils.linkTargetReportAction, ולכן תנאי אחד שם מכסה הכול. אין דרך קצרה יותר.
- 36 קובצי הבדיקה שמייבאים את context_menu_utils / link_target_report / link_context_menu_entry / link_preview_overlay / reader_context_menu, flutter test -j 1: ענף 691 עברו / 9 דולגו / 0 נכשלו; base‏ 690 / 9 / 0 (ההפרש = הבדיקה החדשה).
- dart analyze ו-dart format נקיים בשני הקבצים; ui_lint: 0 הפרות חדשות, baseline לא השתנה.
- merge-tree מול upstream/dev נקי; אין קונפליקט חדש מול אף אחד מ-39 ה-PR הפתוחים. #8079 (דיווח על קישור) לא מוסיף נקודת דיווח חדשה שעוקפת את התנאי, והמיזוג איתו נקי.
- סעיף 8 של QA.md: אין הסקה מרשימה, אין async, אין חלון שני; התנאי נקרא ממקור הספר שבהקשר שנוצר בזמן בניית התפריט. עלות לאחרים: getter בוליאני אחד.
להחלטת המתחזקים (כבר ב-BODY): מסד מצורף נשאר מדווח. זה מכוון: ב-#4614 יש לזה בדיקות, ומסד מצורף יכול להיות מאומת רשמית (attached_library.dart isOfficial). שימו לב ש-Book.isPersonalBook בקוד כולל גם מסד מצורף; אם המתחזקים רוצים גם אותו, התנאי הופך ל-isPersonalBook.
צילומים: לא צולמו מהאפליקציה האמיתית (צריך ספר אישי עם קישורים). ה-BODY משאיר REAL SHOTS NEEDED עם המצבים. מומלצת בדיקה ויזואלית מקומית קצרה: כפתור שמוסתר, או שורה שמושבתת.
