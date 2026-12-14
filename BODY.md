## מה השתנה
קובץ אחד: `test/text_book/utils/section_search_utils_test.dart`. תשע בדיקות בקבוצה "searchInContent - whole word matching" אוחדו לבדיקה אחת מונחית טבלה. לא הוסרה אף בדיקה ולא אבדה אף בדיקת תוצאה: כל אחד מתשעת זוגות הקלט/תוצאה נשמר, ושם הבדיקה המקורי מוצג כ-reason כשהשורה נכשלת.

## מה נבדק
התיקייה `test/text_book/utils/` (וגם companion/ ו-models/ שבתוכה): כ-30 קבצים. קבצים שעורכים אותם PR פתוחים דולגו כדי לא ליצור התנגשויות. רוב הבדיקות נשארו כמו שהן; בקובץ אחד תשע בדיקות אוחדו לאחת; אף בדיקה לא הוסרה.

| # | קומיט | בדיקה (קובץ, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | c46667cdf | section_search_utils_test.dart, הקבוצה "searchInContent - whole word matching": finds exact whole-word match; does not match partial word (prefix / suffix / infix); finds word at beginning / end of line / surrounded by punctuation; does not match when query appears only as partial in all occurrences; finds match when one occurrence is whole word and another is partial | `searchInContent` (`lib/text_book/utils/section_search_utils.dart`) — החיפוש בתוך ספר פתוח (`lib/text_book/view/text_book_search_screen.dart:402`) | תשע בדיקות זהות במבנה (שורה אחת, שאילתה, בדיקת מספר התוצאות), העתק-הדבק | אין (הקלטים שונים) | אוחדה: בדיקה אחת מונחית טבלה (שם, שורה, שאילתה, מספר צפוי). כל זוג נשמר, והשם המקורי מופיע כ-reason |

**הוכחה שלא אבד כיסוי (מוטציות):**
- ביטול גבול המילה במנוע ההתאמה (`compileLiteralPattern` מקמפל את התבנית אחרי `stripWordBoundaryWrapper`): הבדיקות הישנות של prefix/suffix/infix נכשלות, וגם הבדיקה המאוחדת נכשלת (Expected 0, Actual 1).
- דילוג על התאמה שמתחילה בתחילת השורה (ב-worker): הבדיקות הישנות "finds exact whole-word match", "finds word at beginning of line" ו-"finds match when one occurrence is whole word…" נכשלות, וגם הבדיקה המאוחדת נכשלת, וה-reason מציג "finds exact whole-word match".

## קוד מת (לא שונה ב-PR הזה)
אין.

## בדיקות
- `test/text_book/utils/`: בבסיס (dev) 774 עוברות / 0 נכשלות / 0 דולגו; בענף 766 / 0 / 0. ההפרש, 8, הוא בדיוק האיחוד של 9 בדיקות לאחת.
- כיסוי (`--coverage` על התיקייה): 11186 שורות lib מכוסות בבסיס וגם בענף, וקבוצות השורות זהות לחלוטין.
- `dart analyze` ו-`dart format` נקיים. השינוי נוגע רק בקובץ אחד תחת `test/`. אף PR פתוח לא נוגע בקובץ, והמיזוג מול dev נקי.
<!-- SUITE -->
