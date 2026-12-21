NOT READY
COVERED BY PR #7912 069dbc3d5d — לא נדרש קוד חדש; לרכז: להוסיף "Fixes #7888" לגוף של #7912 (ואפשר לצרף אליו את commit הבדיקה 06462a6a5).
סיבה: הכותרות המקושרות ("דף יא." בתוספות על עירובין) והסמנים המקושרים ("[סימן א]", "[סעיף ...]") נוצרים רק ב-decorateSectionSource
במסכי הספר (combined_book_screen._lineHtml, simple_text_viewer._lineHtml כש-isMainText), כלומר כשספר המפרש פתוח כספר. הם מרונדרים
ב-SmartTextWidget (שני המסלולים: InlineHtmlDocument ו-HtmlWidget) או ב-ReaderParagraphRun במצב רציף — בדיוק הנתיבים ש-#7912 מתקן
(smart_text_css: text-decoration-color: currentcolor ל-<a href>; reader_line_spec linkStyle.decorationColor).
חלונית המפרשים בצד (commentary_content.dart, commentary_list_items.dart) לא קוראת ל-decorateSectionSource, כך שאין בה כותרות מקושרות כלל.
ענף: fix/commentary-heading-underline-7888 @ 06462a6a5 (מעל fix/heading-underline-color-7404 @ 069dbc3d5, לא נדחף לענף של ה-PR).
commit חדש אחד: "בדיקת אימות: קו שחור מתחת לכותרות ולסמני מפרש מקושרים (issue #7888)" — test/widgets/smart_text/commentary_heading_underline_test.dart
בדיקה חדשה: ב-upstream/dev a1ec75174 נכשלת 6 מתוך 8 (צבע הקו = onSurface: בהיר 0x201B13 במקום 0x805610, כהה 0xEDE0D4 במקום 0xF4BD6F);
על ענף ה-PR עוברת 8/8 (בהיר+כהה × כותרת+סמן × InlineHtmlDocument/HtmlWidget/מצב רציף).
בדיקות קשורות (test/widgets/smart_text + section_source_links_test + inline_section_markers_test, flutter test -j 1):
ענף 612 עברו / 0 נכשלו / 0 דולגו; בסיס 601 / 0 / 0 (ההפרש = 3 הבדיקות של #7912 + 8 החדשות).
dart analyze + dart format על קובץ הבדיקה: נקי. ui_lint: יציאה 0, אין הפרות חדשות (baseline לא השתנה). pubspec.lock לא נכלל.
קונפליקטים: הענף מוסיף קובץ בדיקה חדש בלבד מעל #7912 — אין קונפליקט חדש.
בדיקה באפליקציה האמיתית (מדידת פיקסלים) לא בוצעה בריצה זו: אין שינוי קוד מעבר ל-#7912, שכבר נבדק באפליקציה (ספר 418 "דף טו" ומצב רציף).
אם רוצים אימות בספר מפרש: לפתוח תוספות על עירובין כספר, כותרת "דף יא." וסמן סימן/סעיף בספר עם סמנים, בהיר וכהה — צבע הקו = צבע האותיות.
