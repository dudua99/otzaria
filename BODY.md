בדיקות models: הסרת כפולות ובדיקה לא-דטרמיניסטית

## מה נבדק
תיקייה `test/models/` — 10 קבצי בדיקה, נסקרו כל המקרים. 5 מקרים לא-KEEP: 4 כפילויות (3 ב-links_test, 1 ב-book_source_test, ההצהרות הייחודיות שלה אוחדו ל-book_source_legacy_persistence_test), הסרה אחת של בדיקת ביצועים מבוססת שעון. שאר המקרים KEEP.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | 14b3af6a2 | links_test.dart — או"ח שמ, ג — תשעת הס"ק בסדר שב-DB | `getLinksforIndexs` (lib/models/links.dart) — נקרא מ-text_book | אותו קלט מסודר בדיוק כמו "ס"ק ט–יח", רק עם אינדקסים גדולים; אותו נתיב קוד | links_test.dart "ס"ק ט–יח בסדר מספרי" | הסרה |
| 2 | 14b3af6a2 | links_test.dart — יד וטו בלבד | כנ"ל | קלט מעורב של שני פריטים; מכוסה בקלט המעורב של ארבעה | links_test.dart "אחרי יד באים טו וטז" | הסרה |
| 3 | 14b3af6a2 | links_test.dart — טז אחרי טו | כנ"ל | כנ"ל | כנ"ל | הסרה |
| 4 | ff82deead | link_types_test.dart — ערך קנוני מה-DB מנורמל מהר בהרבה | `LinkTypes.normalize` — 21 שימושים ב-lib | משווה שעון קיר מול עותק של הפונקציה בתוך הבדיקה; לא בודק התנהגות ומהבהב בעומס | link_types_test.dart "תוצאה זהה למימוש המקורי על כל צורות הקלט" | הסרה |
| 5 | e5d7374fe + ab52bd3bb | book_source_test.dart — JSON חדש כותב גם source וגם isUserBook | `Book.toJson` | כל ההצהרות עברו לבדיקה המקבילה (נוספו source=d:lib ו-PdfBook אישי) | book_source_legacy_persistence_test.dart "JSON חדש נקרא בגרסה ישנה" | איחוד + הסרה |

## בדיקות
- `test/models`: בסיס 170 עברו / 0 נכשלו / 0 דולגו; ענף 165 / 0 / 0 — ההפרש 5 = בדיוק המקרים שהוסרו.
- כיסוי (`--coverage test/models`, lcov על 1740 קבצים): אף שורה מכוסה בבסיס שאינה מכוסה בענף.
- `dart analyze test/models` ו-`dart format --set-exit-if-changed` נקיים. ה-diff מול upstream/dev רק קבצי test/.

<!-- SUITE -->
