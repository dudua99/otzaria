## מה השתנה

קובץ אחד: `test/tools/gematria/gematria_search_test.dart` — הוסרה בדיקה אחת שהיא כפילות (4 → 3 בדיקות בקובץ). אין שינוי בקוד האפליקציה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | ab1568b9a | gematria_search_test.dart:6, 'Gematria path extraction keeps chapter in Tanach results' | `GimatriaSearch.extractPathFromTocEntries` ← `_TocPaths` (lib/tools/gematria/gematria_search.dart). לפונקציה הסטטית אין קורא בקוד הייצור (ראו "קוד מת"); הסריקה האמיתית משתמשת ב-`_TocPaths` ישירות | ספר 'בראשית' ופרק א תחתיו, ציפייה ל-'בראשית, פרק א'. אותו מבנה בדיוק (כותרת = שם הספר + ילד אחד) ואותה ציפייה נבדקים ב-gematria_shared_regexp_test.dart (`expect(extractWith(...), 'בראשית, פרק א')`), ומבנה של שלוש רמות — הכולל את הדוגמה — בבדיקה הנשארת בקובץ | gematria_search_test.dart:32 (בבסיס), 'Gematria path extraction keeps nested TOC hierarchy'; gematria_shared_regexp_test.dart:20-45 | הוסרה. מוטציות ב-`_TocPaths._formatPath` (כל אחת לחוד): הפסקת הליכה להורה (`current = null`); ביטול סינון שם הספר הכפול (`text != _bookTitle`); ביטול היפוך הסדר (`.reversed`) — בכל אחת הבדיקות הנשארות נכשלות (2, 6+2, 7+3 בדיקות בהתאמה) |

## קוד מת (לא שונה ב-PR הזה)

`GimatriaSearch.extractPathFromTocEntries` — אין לה קורא בקוד הייצור (`git grep` ב-lib/ מוצא רק את ההגדרה); היא עטיפה לבדיקות סביב `_TocPaths`, שבו הסריקה משתמשת ישירות. לא שונה כאן.

## בדיקות

- כל התיקייה `test/tools/gematria/` (8 קבצים): בסיס 50 עברו / 0 נכשלו / 0 דולגו → ענף 49 / 0 / 0. ההפרש = הבדיקה שהוסרה בלבד.
- כיסוי (`--coverage` על כל התיקייה): `lib/tools/gematria/gematria_search.dart` — 223 שורות מכוסות בבסיס וגם בענף, אותן שורות בדיוק.
- `dart analyze` על הקובץ: ללא בעיות. `dart format --output=none --set-exit-if-changed`: נקי.
- ההבדל מול הבסיס נוגע רק ב-`test/`; אין תגיות מספר-בעיה בשורות שהוסרו; מיזוג מול dev הנוכחי נקי.

<!-- SUITE -->
