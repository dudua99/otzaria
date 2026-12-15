## מה השתנה

נבדקו קבצי הבדיקות בתיקיית `test/utils/file/`. שונו תשעה קבצים: הוסרו 9 בדיקות (8 כפילויות של בדיקה מקבילה חזקה יותר ובדיקה אחת שמדלגת תמיד כי היא קוראת נתיב מקומי קבוע), אוחדו שלוש בדיקות של בנאי לבדיקה אחת של סף הביטחון, וחוזקו 6 בדיקות שהיו עוברות גם כשההתנהגות נשברת. כל שאר הבדיקות בתיקייה נקראו ונשארו כפי שהן.

בכל קומיט שונה קובץ בדיקות אחד ורק סוג שינוי אחד, כך שאפשר לעקוב אחרי כל שינוי ולבטל אותו בנפרד. שונו קבצים תחת `test/` בלבד.

| # | קומיט | בדיקה (קובץ, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | 78f4e6baf | `test/utils/file/zstd_stream_extractor_test.dart` — הוסרה — לא בודקת דבר (1) | `utils/file/zstd_stream_extractor.dart` — מיובא ב-15 קבצי lib, למשל `attached_libraries/repository/update/attached_update_artifact_builder.dart` | decompress מחלץ patch-v1-v2.db.zst לפלט תקין (sha256) — הקובץ נקרא מנתיב מקומי קבוע (/Users/...) שלא קיים בשום מכונה אחרת, ולכן הבדיקה מדלגת ולא מאשרת דבר — בדיקות החילוץ הבאות באותו קובץ בודקות תוכן ביט-ביט | 'מחלץ קובץ גדול מנתח קריאה אחד במדויק' באותו קובץ | הוסרה — לא בודקת דבר (מוטציה: כתיבת אפסים ב-_decompressWithLib — 2 בדיקות שנותרו נכשלות). הוסר גם import של crypto שהפסיק להיות בשימוש. |
| 2 | 17cd361c9 | `test/utils/file/zip_entry_io_test.dart` — הוסרה — כפילות (1) | `utils/file/zip_entry_io.dart` — מיובא ב-6 קבצי lib, למשל `plugins/services/plugin_archive_extractor.dart` | תוכן גדול מהגודל המוצהר נעצר — אותו קלט (deflate, גודל מוצהר 1048577) ואותן הטענות כמו הלולאה 'גודל מוצהר ... מסיר פלט חלקי' (שורה ~99) שרצה על כל סוגי הדחיסה | שורה ~99 | הוסרה — כפילות. מוטציה: ביטול בדיקת written > uncompressedSize ב-writeZipEntry — 9 בדיקות הלולאה נכשלות. |
| 3 | 7ac30649a | `test/utils/file/user_font_importer_test.dart` — הוסרה — כפילות (1) | `utils/file/user_font_importer.dart` — מיובא ב-1 קבצי lib, למשל `widgets/misc/font_import_flow.dart` | אין קבצי tmp אחרי ייבוא מוצלח — בדיקת ייבוא מוצלח (שורה ~57) כבר מוודאת stored() == ['Tinos.ttf'] על כל תוכן התיקייה, והיא חזקה יותר (הקובץ הזמני יושב בתת-תיקייה ולכן הסינון לפי .tmp בכלל לא היה רואה אותו) | שורה ~57 | הוסרה — כפילות. מוטציה: הסרת מחיקת התיקייה הזמנית — 6 בדיקות נכשלות. |
| 4 | 1237be19f | `test/utils/file/text_encoding_models_test.dart` — אוחדה (3) | `utils/file/text_encoding_models.dart` — מיובא ב-1 קבצי lib, למשל `utils/file/text_encoding.dart` | שלוש בדיקות שרק מחזירות את ערכי הבנאי (hadBom, bomLength, candidateScores, plainText ועוד) אוחדו לבדיקה אחת של סף lowConfidence לשני המודלים (0.59 / בדיוק 0.60 / 0.61 / 1.0) | text_encoding_detection_test.dart:134 | אוחדה. מוטציה: confidence <= kLowConfidenceThreshold — הבדיקה החדשה נכשלת, הישנות עברו (0.59 בלבד). בדיקה מקבילה לשדות: text_encoding_detection_test.dart:134,346,506. |
| 5 | fde40889e | `test/utils/file/epub_to_otzaria_test.dart` — חוזקה (1) | `utils/file/epub_to_otzaria.dart` — מיובא ב-2 קבצי lib, למשל `utils/file/document_converter.dart` | מסמך הניווט (properties=nav) מדולג — קובץ nav לא היה בארכיון, ולכן הוא דולג גם בלי הדילוג בקוד. כעת הקובץ קיים ומוודאים שתוכנו לא נכנס | אין | חוזקה. מוטציה: מחיקת שורת הדילוג על nav ב-epub_to_otzaria.dart — הישנה עוברת, החדשה נכשלת. |
| 6 | 08b0f6422 | `test/utils/file/rtf_to_otzaria_test.dart` — חוזקה (1) | `utils/file/rtf_to_otzaria.dart` — מיובא ב-2 קבצי lib, למשל `utils/file/document_converter.dart` | פרמטר 0 מכבה, היעדר פרמטר מדליק — \b0 בלי \b קודם נכון גם כשהפרמטר מתעלמים ממנו. נוספה הטענה על \b א\b0 ב | אין | חוזקה. מוטציה: `\b0` אינו מכבה הדגשה פעילה (`if (parameter != 0) _state.bold = true;`) — הישנה עוברת, החדשה נכשלת. |
| 7 | 764da38f6 | `test/utils/file/docx_to_otzaria_test.dart` — חוזקה (2) | `utils/file/docx_to_otzaria.dart` — מיובא ב-4 קבצי lib, למשל `utils/file/document_converter.dart` | ממיר DOCX עם עברית UTF-8 / Windows-1255 — הטענה contains('בדיקה') התקיימה כבר מכותרת הספר 'ספר בדיקה'. הכותרת הוחלפה ל'ספר' והטענה היא על שורת הגוף | אין | חוזקה. מוטציה: פענוח cp1255 מחזיר '?' — הישנה עוברת, החדשה נכשלת. |
| 8 | 98f269463 | `test/utils/file/docx_to_otzaria_test.dart` — הוסרה — כפילות (4) | `utils/file/docx_to_otzaria.dart` — מיובא ב-4 קבצי lib, למשל `utils/file/document_converter.dart` | 'מודגש מומר ל-<b>' ו-'נטוי מומר ל-<i>' — אותו מסלול (rPr w:b / w:i) כמו 'שני runs מודגשים סמוכים ממוזגים' ו'runs בעיצוב שונה אינם ממוזגים' (שורות ~1380-1393); 'w:u single כן עוטף ב-<u>' — אותו קלט כמו 'קו תחתי single רגיל נשאר <u>' (שורה ~1649); 'רשימה בלי numbering.xml נופלת לתבליט' — אותו קלט ואותה הטענה כמו 'פריט רשימה מקבל קידומת תבליט בלי <ul>' (שורה ~1029) | שורה ~1029, שורה ~1649 | הוסרה — כפילות. מוטציות: תבליט ברירת מחדל '*' / <i> → <q> / <b> → <q> / קו תחתי → <q> — הבדיקות שנותרו נכשלות (1/2/2/7 בדיקות). |
| 9 | 44d4c2764 | `test/utils/file/malformed_document_hardening_test.dart` — הוסרה — כפילות (2) | `htmlToText` ב-`utils/file/html_to_otzaria.dart` — נקרא מ-`utils/file/document_converter.dart` ומ-`utils/file/docx_cache.dart` | 'מכולה בינארית בסיומת HTML נכשלת' — כפילות חלשה של 'מכולה בינארית בסיומת HTML נכשלת ואינה נקראת כטקסט' ב-html_to_otzaria_test.dart:~1374 (שלוש כותרות ZIP/OLE/PDF במקום אחת); 'מסמך מעל תקרת הגודל נכשל לפני הפרסינג' — אותו קלט והטענה כמו html_to_otzaria_test.dart:~1387 | html_to_otzaria_test.dart:~1374, html_to_otzaria_test.dart:~1387 | הוסרה — כפילות. מוטציות: isBinaryContainerHeader→false (2 בדיקות נכשלות), ביטול בדיקת maxSourceBytes (בדיקה אחת נכשלת). |
| 10 | 47d5f2d78 | `test/utils/file/rtf_to_otzaria_test.dart` — חוזקה (1) | `utils/file/rtf_to_otzaria.dart` — מיובא ב-2 קבצי lib, למשל `utils/file/document_converter.dart` | בייטים גולמיים של Windows-1255 אינם מפילים את הפענוח — התוכן נבדק רק ב-isNotEmpty; הפענוח התקין ידוע ('שלום') | אין | חוזקה. מוטציה: \ansicpg מתעלם מהפרמטר (דף קוד 1252) — הישנה עוברת, החדשה נכשלת. |
| 11 | 63a2a7630 | `test/utils/file/read_file_backed_book_text_test.dart` — חוזקה (1) | `readFileBackedBookText` ב-`utils/file/document_converter.dart` — 13 קריאות ב-7 קבצי lib, למשל `data/repository/text_book_repository.dart` | שתי קריאות לאותו קובץ מחזירות תוכן זהה — expect(second, first) עובר גם כששתי הקריאות מחזירות '' (שני ערכים שגויים שווים). נוספה הטענה על תוכן הקובץ | אין | חוזקה. מוטציה: readFileBackedBookText מחזיר '' למסמכי Word — הישנה עוברת, החדשה נכשלת. |

## בדיקות

הורצה כל תיקיית `test/utils` על הבסיס ועל הענף (`tool/flutter_test_in_ram.sh`, `-r json`):

| | סה"כ בדיקות | עברו | דולגו | נכשלו |
|---|---|---|---|---|
| בסיס (04dd3bb51) | 2692 | 2646 | 46 | 0 |
| ענף | 2681 | 2636 | 45 | 0 |

על dev העדכני (1b20b6096) הבסיס מונה 2693 בדיקות (2647 עברו, 46 דולגו, 0 נכשלו): הבדיקה הנוספת נוספה ל-`test/utils/link_target_selection_test.dart` אחרי פיצול הענף, ואין לה קשר לקבצים כאן; המיזוג עם dev נקי.

ההפרש (-11 בדיקות) הוא בדיוק הבדיקות המופיעות בטבלה; אין בדיקה חדשה שנכשלה. מספר הבדיקות שדולגו ירד ב-1: הבדיקה של `zstd_stream_extractor` שדילגה תמיד הוסרה.

`dart analyze` ו-`dart format --set-exit-if-changed` על כל הקבצים ששונו — נקיים. `git diff --stat` מול הבסיס מציג קבצים תחת `test/` בלבד.

הכיסוי נמדד על קבצי הבדיקות ששונו: 4626 שורות מכוסות בבסיס, 4623 בענף. שלוש השורות החסרות (`lib/utils/file/html_to_otzaria.dart` 81, 87, 89 — זיהוי מכולה בינארית בסיומת HTML) כוסו בבסיס גם על ידי הבדיקות שהוסרו; הן מכוסות גם על ידי `test/utils/file/html_to_otzaria_test.dart` ("מכולה בינארית בסיומת HTML נכשלת ואינה נקראת כטקסט") — הרצת כיסוי של הקובץ הזה לבדו אישרה את השלוש.

<!-- SUITE -->
