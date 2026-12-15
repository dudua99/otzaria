## מה השתנה

נבדקו שלושה קבצי בדיקות בתיקיית `test/utils/file/`: הוסרו 3 בדיקות שהן כפילות של בדיקה מקבילה (בקורפוס זיהוי הקידודים ובבדיקת WordML סמוכה), וחוזקו 3 בדיקות של `MappedFile` שבלינוקס/מק עוברות גם כשהמיפוי אינו משוחרר (מחיקה/החלפה של קובץ ממופה מצליחות שם) — כעת הן קוראות את `/proc/self/maps` ומוודאות שהקובץ ממופה בזמן הגוף ואינו ממופה אחריו.

בכל קומיט שונה קובץ בדיקות אחד ורק סוג שינוי אחד, כך שאפשר לעקוב אחרי כל שינוי ולבטל אותו בנפרד. שונו קבצים תחת `test/` בלבד.

| # | קומיט | בדיקה (קובץ, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | 5795c85c9 | `test/utils/file/docx_hyperlinks_test.dart` — הוסרה — כפילות (1) | `utils/file/docx_to_otzaria.dart` — 4 קבצי lib מייבאים אותו, למשל `utils/file/document_converter.dart` | 'w:hlink עם w:dest חיצוני נשמר' — אותו מסלול (w:dest חיצוני → safeLinkTarget → <a href>) ואותה הטענה על הצורה המלאה '<a href=...>טקסט</a>' כמו 'מנרמל רווחי XML מילוליים ביעד קישור' של WordML (שורה ~150), שהיעד בה אף מכיל תווי רווח לנרמול; הבדיקה הנוספת הוסיפה רק כתובת פשוטה יותר | שורה ~150 | הוסרה — כפילות. מוטציות: w:dest שמתחיל ב-http מוחזר כ-null / שכתוב היעד — הבדיקה שנותרה (שורה ~150) נכשלת. |
| 2 | f989e29d3 | `test/utils/file/mapped_file_test.dart` — חוזקה (3) | `utils/file/mapped_file.dart` — 1 קבצי lib מייבאים אותו, למשל `utils/file/zstd_patch_decoder.dart` | 'unmap is idempotent' (הייתה ללא הטענה), 'the file can be replaced after unmapping' ו-'unmaps even when the body throws' — על Linux/macOS מחיקה או החלפה של קובץ ממופה מצליחות גם כשהמיפוי לא שוחרר, ולכן שלוש הבדיקות עברו גם בלי שחרור (הבדיקה הקיימת הייתה בעלת משמעות רק ב-Windows). נוסף עוזר שקורא את /proc/self/maps ומוודא שהקובץ ממופה בזמן הגוף ואינו ממופה אחרי unmap/use (במערכות בלי /proc ההטענה מדולגת) | אין (הבדיקה נשארת כפי שהיא, ראו עמודת הסיבה) | חוזקה. מוטציות: use בלי finally (2 נכשלות), unmap שאינו קורא ל-_release (3 נכשלות) — הישנות עברו בשני המקרים. |
| 3 | e63beec77 | `test/utils/file/text_encoding_detection_test.dart` — הוסרה — כפילות (2) | `utils/file/text_encoding.dart` — 13 קבצי lib מייבאים אותו, למשל `core/external_uri_router.dart` | 'BOM של UTF-16BE ו-UTF-32BE' — מוודאת רק את שדה encoding; אותם שני קלטים (BOM + 'מוס"ר') מגיעים מהקורפוס utf16be_bom.txt / utf32be_bom.txt ב-text_encoding_corpus_test.dart, שמשווה גם את הטקסט, hadBom וטווח הביטחון. 'UTF-8 חוקי עם עברית ואנגלית מקבל ודאות מלאה' — אותו מסלול כמו utf8_mixed.txt / utf8_plain.txt בקורפוס (טווח utf8Strict 0.99–1.0) והבדיקה כאן בודקת רק lowConfidence==false | text_encoding_corpus_test.dart | הוסרה — כפילות. מוטציות שהבדיקות שנותרו תופסות: BOM של UTF-16BE ממופה ל-LE (3 נכשלות), BOM של UTF-32BE ל-LE (2 נכשלות), ודאות UTF-8 קבועה 0.5 (26 נכשלות). |

## בדיקות

הורצה כל תיקיית `test/utils` על הבסיס ועל הענף (`tool/flutter_test_in_ram.sh`, `-r json`):

| | סה"כ בדיקות | עברו | דולגו | נכשלו |
|---|---|---|---|---|
| בסיס (8e7cad385) | 2693 | 2647 | 46 | 0 |
| ענף | 2690 | 2644 | 46 | 0 |

ההפרש (-3 בדיקות) הוא בדיוק הבדיקות המופיעות בטבלה; אין בדיקה חדשה שנכשלה. 

`dart analyze` ו-`dart format --set-exit-if-changed` על כל הקבצים ששונו — נקיים. `git diff --stat` מול הבסיס מציג קבצים תחת `test/` בלבד.

הכיסוי נמדד על קבצי הבדיקות ששונו: 1763 שורות מכוסות בבסיס, 1758 בענף. חמש השורות החסרות (`lib/utils/file/text_encoding.dart` 256-259, 271 — זיהוי BOM של UTF-16BE/UTF-32BE) כוסו בבסיס גם על ידי הבדיקה שהוסרה, והן מכוסות גם על ידי `test/utils/file/text_encoding_corpus_test.dart` (הקבצים `utf16be_bom.txt`, `utf32be_bom.txt`) — הרצת כיסוי של הקובץ הזה לבדו אישרה את החמש.

<!-- SUITE -->
