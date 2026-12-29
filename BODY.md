# #8483: העתקה מספר וורד אישי מאבדת סגנונות (לא שוחזר)

אין PR. הסיכום ב-VERDICT.md.

## איך נבדק

בדיקת widget עם הקורא האמיתי (`CombinedView`), באותה מתכונת של `test/text_book/view/combined_view/section_heading_paragraph_test.dart`. קובץ docx נבנה בבדיקה, הומר ב-`convertDocumentBytesSync` כמו בטעינת ספר אישי, ונפתח כספר עם `BookSource.user`. בחירה בגרירת עכבר, Ctrl+C, וה-HTML נקרא דרך `debugSelectedTextCopyHandler`.

| מקרה (שורת המקור אחרי ההמרה) | בתוך שורה | שורה שלמה | כמה שורות |
|---|---|---|---|
| `<b>`, `<span style="color">` | נשמר | נשמר | נשמר |
| `w:bidi` + `jc=both` | נשמר | נשמר | נשמר |
| `<div style="text-align: center">` | נשמר | נשמר | נשמר |
| `<br>` | נשמר | נשמר | נשמר |
| `background-color` (מרקר), `<u>` | נשמר | נשמר | נשמר |
| סימניה, טאב, nbsp, `&amp;` | נשמר | נשמר | נשמר |
| הערת שוליים (`footnote-marker`) | נשמר | נשמר | נשמר |
| בחירה שמתחילה בכותרת `<h2>` | - | - | `<h2>` נשמר |

גם בבדיקת יחידה של `buildSelectedTextCopy` עם פרופילי העתקה (ברירת מחדל, בלי ניקוד, בלי פיסוק, שם הוי"ה ככתבו) העיצוב נשמר.

גודל וגופן של Word (`w:sz`, `w:rFonts`) לא מועברים בהמרה, ולכן לא מוצגים בקורא וגם לא מועתקים. זו לא בעיה של ההעתקה.

בדיקות הגישוש: `wip/fix-copystyle8483` @ 4e42b3cc8 (`test/scratch/`). לא לשילוב.
