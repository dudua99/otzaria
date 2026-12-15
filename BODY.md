## מה השתנה

נבדק `test/utils/text_encoding_test.dart` (עשר בדיקות על `decodeTextBytesSmart`). כל עשרת הקלטים קיימים כקבצים בקורפוס ש-`test/utils/file/text_encoding_corpus_test.dart` מייצר מ-`tool/generate_text_encoding_fixtures.dart`, ושם הם נבדקים על הטקסט המדויק, הקידוד, ה-BOM וטווח הביטחון. הקובץ הוסר.

בכל קומיט שונה קובץ בדיקות אחד ורק סוג שינוי אחד, כך שאפשר לעקוב אחרי כל שינוי ולבטל אותו בנפרד. שונו קבצים תחת `test/` בלבד.

| # | קומיט | בדיקה (קובץ, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | 481c3b869 | `test/utils/text_encoding_test.dart` — הוסרה — כפילות (10) | `utils/file/text_encoding.dart` — 13 קבצי lib מייבאים אותו, למשל `core/external_uri_router.dart` | הקובץ כולו: עשר בדיקות על decodeTextBytesSmart (ריק, UTF-8, UTF-8 עם BOM, Windows-1255 אותיות / פיסוק / ניקוד וגרשיים, UTF-16LE/BE עם BOM, UTF-16LE בלי BOM, ASCII). כל אחת מהן קיימת כקובץ בקורפוס ש-text_encoding_corpus_test.dart מייצר מ-tool/generate_text_encoding_fixtures.dart (empty.txt, utf8_bom.txt, utf8_plain.txt, windows1255_letters.txt, windows1255_niqqud.txt, utf16le_bom.txt, utf16be_bom.txt, utf16le_no_bom.txt, utf8_ascii_only.txt) ומוטענת על הטקסט המדויק, הקידוד, ה-BOM וטווח הביטחון — הטענה חזקה יותר מהשוואת המחרוזת בלבד. העטיפה decodeTextBytesSmart עצמה נבדקת בנוסף בעקיפין דרך plain_text_book_off_main_isolate_test.dart, markdown_to_otzaria_test.dart ו-epub_to_otzaria_test.dart | epub_to_otzaria_test.dart, markdown_to_otzaria_test.dart, plain_text_book_off_main_isolate_test.dart, text_encoding_corpus_test.dart | הוסרה — כפילות. מוטציות שהבדיקות שנותרו תופסות: decodeTextBytesSmart מחזירה '' (76 נכשלות), מחזירה .trim() (9 נכשלות), טבלת Windows-1255 0xC8 משתנה (4 נכשלות), BOM של UTF-8 אינו מוסר (4 נכשלות). |

## בדיקות

הורצה כל תיקיית `test/utils` על הבסיס ועל הענף (`tool/flutter_test_in_ram.sh`, `-r json`):

| | סה"כ בדיקות | עברו | דולגו | נכשלו |
|---|---|---|---|---|
| בסיס (8e7cad385) | 2693 | 2647 | 46 | 0 |
| ענף | 2683 | 2637 | 46 | 0 |

ההפרש (-10 בדיקות) הוא בדיוק הבדיקות המופיעות בטבלה; אין בדיקה חדשה שנכשלה. 

`dart analyze` ו-`dart format --set-exit-if-changed` על כל הקבצים ששונו — נקיים. `git diff --stat` מול הבסיס מציג קבצים תחת `test/` בלבד.

כיסוי: הקובץ היחיד שהבדיקות שהוסרו הריצו ב-lib הוא `lib/utils/file/text_encoding.dart` (382 שורות מכוסות). הרצת כיסוי של כל קבצי `test/utils/file/text_encoding_*_test.dart` על הענף מכסה את כל 382 השורות — אין שורה שאבדה.

<!-- SUITE -->
