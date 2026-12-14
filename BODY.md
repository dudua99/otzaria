## מה נבדק
`test/text_book/utils/` (+ companion/ ו-models/): נסרקו כ-30 קבצים (הרבה מהם ברשימת PR פתוחים ודולגו). פסק דין: KEEP ברובן; איחוד בדיקות חוזרות: 9→1; הסרות: 0.

| # | קומיט | בדיקה (קובץ, שם) | הקוד הנבדק — מי משתמש בו היום | למה מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | c46667cdf | section_search_utils_test.dart, קבוצת "searchInContent - whole word matching": finds exact whole-word match; does not match partial word (prefix / suffix / infix); finds word at beginning / end of line / surrounded by punctuation; does not match when query appears only as partial in all occurrences; finds match when one occurrence is whole word and another is partial | searchInContent (lib/text_book/utils/section_search_utils.dart) — חיפוש בתוך ספר בפתיחה | תשע בדיקות זהות במבנה: שורה אחת, שאילתה, `results.length` — העתק-הדבק | אין (הקלטים שונים) | REFACTOR: בדיקה אחת מונחית טבלה (שם, שורה, שאילתה, מספר צפוי); כל זוג נשמר, שם הבדיקה המקורי כ-reason |

## קוד מת (לא שונה ב-PR הזה)
אין.

## בדיקות
- `flutter test -j 4 test/text_book/utils` — בסיס: 774 עוברות / 0 נכשלות; ענף: 766 / 0 (הפרש 8 = 9→1). דולגו: 0 בשניהם.
- כיסוי (--coverage על התיקייה): 11186 שורות מכוסות בבסיס וגם בענף, אפס שורות שאבדו.
- dart analyze ו-dart format נקיים; הדיף: קובץ אחד תחת test/.
<!-- SUITE -->
