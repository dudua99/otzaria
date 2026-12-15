## מה השתנה

נבדקו שני קבצי בדיקות בתיקיית `test/utils/text/`: הוסרה בדיקה אחת ב-`copy_utils_test.dart` (שילוב של שתי יחידות טהורות שנבדקות כל אחת באותו קלט) ושתי בדיקות ב-`html_link_handler_test.dart` (בדיקות של `isHeaderMatch` שמכוסות בבדיקת השקילות מול מימוש ייחוס).

בכל קומיט שונה קובץ בדיקות אחד ורק סוג שינוי אחד, כך שאפשר לעקוב אחרי כל שינוי ולבטל אותו בנפרד. שונו קבצים תחת `test/` בלבד.

| # | קומיט | בדיקה (קובץ, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | 322d42f44 | `test/utils/text/copy_utils_test.dart` — הוסרה — כפילות (1) | `utils/text/copy_utils.dart` — מיובא ב-13 קבצי lib, למשל `search/utils/search_result_copy.dart` | 'העתקה עם כותרות כוללת את כל הנתיב' — מחברת שתי יחידות טהורות שכל אחת נבדקת באותו קלט בדיוק: גזירת הנתיב 'פרק א, סעיף א' מאותו תוכן (שורה ~13, 'דילוג מרמה 2 לרמה 4') והרכבת 'ספר, נתיב' ב-formatTextWithHeaders עם book_and_path (שורה ~128); הנתיב עובר כמחרוזת בלי לוגיקה באמצע. המשתמשים בקוד: reader_paragraph_copy.dart ו-selected_text_copy.dart | שורה ~128, שורה ~13 | הוסרה — כפילות. מוטציות שהבדיקות שנותרו תופסות: מפריד 'ספר; נתיב' ב-formatTextWithHeaders (בדיקה אחת נכשלת), מפריד הנתיב ב-extractCurrentPath ('; ') (נכשלות הבדיקות שנותרו). |
| 2 | 6c668b94d | `test/utils/text/html_link_handler_test.dart` — הוסרה — כפילות (2) | `utils/text/html_link_handler.dart` — מיובא ב-5 קבצי lib, למשל `text_book/view/reader_line/reader_line_item.dart` | 'משווה slug של Markdown לכותרת עם פיסוק ורווחים' ו-'אינו מחזיר התאמת substring לכותרת קצרה' — שתיהן בודקות את HtmlLinkHandler.isHeaderMatch (נקראת מ-html_link_handler.dart:518-530, פתיחת קישורי כותרת). html_link_handler_header_scan_test.dart משווה את isHeaderMatch לכל זוגות 43 הדוגמאות מול מימוש ייחוס, והדוגמאות כוללות במפורש את '0. מפה מהירה'/'0-מפה-מהירה' ו'פרק: מבוא כללי'/'פרק-מבוא-כללי' ואת הזוג 'סימן א' מול 'א' (כותרת קצרה); וכן html_link_handler_test.dart (שורש) מוודאת 'אין התאמת substring' | html_link_handler_header_scan_test.dart, html_link_handler_test.dart | הוסרה — כפילות. מוטציות שהבדיקות שנותרו תופסות: ביטול השוואת ה-slug בסוף isHeaderMatch (3 נכשלות), התאמת contains במקום שוויון (נכשלת). |

## בדיקות

הורצה כל תיקיית `test/utils` על הבסיס ועל הענף (`tool/flutter_test_in_ram.sh`, `-r json`):

| | סה"כ בדיקות | עברו | דולגו | נכשלו |
|---|---|---|---|---|
| בסיס (8e7cad385) | 2693 | 2647 | 46 | 0 |
| ענף (6c668b94d) | 2690 | 2644 | 46 | 0 |

ההפרש (-3 בדיקות) הוא בדיוק הבדיקות המופיעות בטבלה; אין בדיקה חדשה שנכשלה.

מוטציות (שורה אחת ב-lib, עותק נפרד) — הבדיקות שנותרו נכשלות בכל אחת:

| מוטציה | בדיקות שנכשלו |
|---|---|
| `copy_utils.dart`: `'$bookName, $currentPath'` → `'; '` | 1 — 'book_and_path עם נתיב מלא מרכיב "ספר, נתיב"' |
| `copy_utils.dart`: הרכבת הנתיב מתוכן העניינים `join(', ')` → `join('; ')` | 10, ובהן 'דילוג מרמה 2 לרמה 4 שומר גם את הפרק וגם את הסעיף' |
| `copy_utils.dart`: הרכבת הנתיב מהתוכן `join(', ')` → `join('; ')` | 4 |
| `html_link_handler.dart`: `isHeaderMatch` בלי השוואת ה-slug | 3 — בדיקת השקילות, 'שורה שה-slug שלה שווה לכותרת…', 'מוצא עוגן בכותרת מקוננת' |
| `html_link_handler.dart`: `contains` במקום שוויון | 1 — בדיקת השקילות מול מימוש הייחוס |
| `heading_slug.dart`: נקודה אינה מוסרת מה-slug (המקרה של '0. מפה מהירה') | 2 — שקילות heading_slug, 'מוצא עוגן בכותרת מקוננת' |

כיסוי (`--coverage` על `test/utils/text`): 2001 שורות lib מכוסות בבסיס ו-2001 בענף; `copy_utils.dart` 85/85, `html_link_handler.dart` 64/64, `heading_slug.dart` 24/24 — לא אבדה אף שורה.

`dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים ששונו — נקיים. `git diff --stat` מול הבסיס מציג שני קבצים תחת `test/` בלבד (32 שורות נמחקו). אין PR פתוח שנוגע בקבצים האלה, ואין התנגשות חדשה מול אף אחד מ-112 ה-PR הפתוחים או מול dev הנוכחי.

<!-- SUITE -->
