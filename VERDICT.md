READY
QA בלתי תלוי (worker 00-C, 15.12) של ta5-5 לפי notes/testaudit.md סעיף 4. לא נדחפו קומיטים.
ענף: test/audit-utils-file-ta5-5 @ 6421b94d7 (בסיס 04dd3bb51); merge-tree מול upstream/dev 1b20b6096 נקי.
כותרת PR: בדיקות utils/file: הסרת כפולות וחיזוק בדיקה חלשה
הסרות (3) — כל אחת נבדקה מול הבדיקה המקבילה:
- 'קו תחתי וקו חוצה' (odt): withTextStyle ו-withStyle זהים (span עם סגנון טקסט אוטומטי), המקבילות 'קו תחתי פשוט נשאר <u>' / 'קו חוצה כפול נבדל מיחיד' מטעינות אותו דבר. מוטציה: underline→<q>: 8 נכשלות; strike→<q>: 1 נכשלת.
- 'שורות כותרת נכללות' (odt): המקבילה 'table:table-header-rows → <th>' עם ההטענה שנוספה על 'כותרת'. מוטציה: דילוג על table-header-rows ב-_tableRows: 1 נכשלת. (הטענה על 'גוף' שהוסרה מכוסה ב-'<td' ובבדיקות טבלה אחרות.)
- 'כל סיומת ברשימה הנתמכת...' (document_format): kSupportedBookExtensions נגזרת מ-kProductionBookFormats, תת-קבוצה של DocumentFormat.values. מוטציה: documentFormatFromFileType('docx')→null: 2 נכשלות.
חיזוק (1): html_book_end_to_end 'גוף הערת שוליים...': מוטציה הסרת ctx.consumedFootnoteBodies.add(body) (html_to_otzaria.dart:1520) — הבדיקה הישנה עוברת (+17), החדשה נכשלת (+16 -1).
"מי משתמש היום": odt_to_otzaria 2, html_to_otzaria 3, document_format 31 קבצי lib — נכון.
רק test/ שונה; אף קובץ לא ב-notes/testaudit-openprs.txt; לא הוסרו תגיות issue.
ספירות (Flutter 3.50.1, -j 1): test/utils/file — ענף +1426 ~43, בסיס +1429 ~43 (הפרש 3 = ההסרות). דוח הכיסוי לא שוחזר; טענת ה-2 שורות (document_format.dart 202-203 מכוסות ב-personal_folders_info_test) סבירה כי הקבוע מאותחל בכל שימוש.
dart analyze + dart format --set-exit-if-changed על 3 הקבצים: נקי.
אין החלטות פתוחות. אין צורך בבדיקה חזותית.
