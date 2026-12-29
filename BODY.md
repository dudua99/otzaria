## פיצול ממירי המסמכים (lib/utils/file)

פיצלתי חמישה קבצים ארוכים של ממירי המסמכים לקבצים קצרים, כל אחד עם נושא אחד. רק העברת קוד: אין שינוי בהתנהגות, ואין שינוי באף קורא מחוץ לתיקייה.

| קובץ | לפני | אחרי | קבצים חדשים |
|---|---|---|---|
| text_encoding.dart | 1377 | 1030 | legacy_codepages, text_plausibility, utf8_scan |
| html_to_otzaria.dart | 1860 | 1494 | html_image_resolver, html_css, html_charset |
| rtf_to_otzaria.dart | 1305 | 1093 | rtf_tables, rtf_embedded_units (part) |
| odt_to_otzaria.dart | 1274 | 593 | odt_style_model, odt_package_resources |
| epub_to_otzaria.dart | 1133 | 756 | epub_package, epub_image_resolver, epub_toc |

כל קומיט מעביר קובץ אחד. הטבלה המלאה, עם מה שעבר לכל קובץ ולמה שלושה קבצים נשארו מעל 1000 שורות, נמצאת ב-TABLE.tsv.

## בדיקות
- split_check: כל שורה שחסרה היא שם שהפך מפרטי לציבורי, או שבירת שורה של dart format בגלל השם הארוך יותר. לא חסרה שורת קוד אחת.
- מספר ההפניות לכל שם שהועבר זהה ב-dev ובענף.
- flutter analyze: אין בעיות. dart format ו-ui_lint נקיים.
- הסוללה המלאה, 3015 קבצים: dev ‏39,589 עברו, 191 דולגו, 2 נכשלו. ענף ‏39,590 עברו, 191 דולגו, 1 נכשל. כל כישלון עובר בצד השני.
- האפליקציה עלתה תחת Xvfb בשני הצדדים, והמירה HTML, ‏EPUB ו-ODT לפלט זהה בדיוק (אותו sha256).
<!-- SUITE -->
