## מה נבדק
סקירת בדיקות אזור ta10 (personal_notes, tabs, app_report, reports, update, android_update, shamor_zachor, user_content_import, services, work_status). באצווה זו: `test/tabs/models/` (קובץ אחד שנסרק לעומק: docx_book_wrap_test.dart, 3 בדיקות). פסק דין: KEEP ×2, REMOVE-DUP ×1.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | dbfa72421 | test/tabs/models/docx_book_wrap_test.dart:75, "כאשר fileType של DocxBook ריק/שונה, נופלים לברירת מחדל docx" | `OpenedTab.fromBook` — 4 קריאות ב-lib/ | בונה DocxBook עם fileType ברירת המחדל ובודק `tab.book.fileType == 'docx'` — אותו מסלול ואותה קביעה כמו הבדיקה הראשונה בקובץ; שם הבדיקה מבטיח "fileType ריק/שונה" אך הקלט אינו כזה | test/tabs/models/docx_book_wrap_test.dart:23 "שומר id, categoryId ו-externalLibraryId על ה-TextBook העטוף" (`expect(textTab.book.fileType, 'docx')`) | REMOVE-DUP |

## קוד מת (לא שונה ב-PR הזה)
אין.

## בדיקות
- test/tabs/models/ על base: +278 עוברות, 0 נכשלות. על הענף: +277 עוברות, 0 נכשלות. ההפרש הוא בדיוק הבדיקה שהוסרה.
- כיסוי: לא נמדד בנפרד — הבדיקה שהוסרה הריצה את אותה שורת קוד שהבדיקה המקבילה מריצה ומאשרת.
- dart analyze נקי על הקובץ; הסרת הבדיקה לא הותירה imports ללא שימוש.
- git diff --stat: קובץ אחד תחת test/, לא ברשימת notes/testaudit-openprs.txt; אין תגיות issue בשורות שהוסרו.

<!-- SUITE -->
