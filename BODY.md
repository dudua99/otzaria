## ביצועים: חלונית המפרשים של PDF לא נבנית מחדש בכל אות בסינון הספרייה

### הבעיה
כשספר PDF פתוח עם חלונית המפרשים, כל החלונית (לשוניות המפרשים, הקישורים וההערות) נבנתה מחדש בכל שינוי של מצב הספרייה. שינוי כזה קורה בכל אות שמקלידים בשדה החיפוש של הספרייה, וגם בתחילת החיפוש ובהגעת התוצאות. שום דבר בחלונית לא תלוי בשאילתה.

### הסיבה
ב-`_buildNotesView` (‏`lib/pdf_book/view/pdf_commentary_panel.dart`) נכתב `context.watch<LibraryBloc?>()?.state.library`. ‏`watch` רושם תלות בכל מצב ה-bloc, ו-`_buildNotesView` נקרא מתוך `build` של כל החלונית (גם כשלשונית ההערות סגורה, כי ה-TabBarView מקבל את שלוש הלשוניות). נוסף ב-062837862 (הערות אישיות: עוגני PDF).

### התיקון
`context.select((LibraryBloc? bloc) => bloc?.state.library)`: החלונית נבנית מחדש רק כשהקטלוג עצמו מתחלף, שזה מה שלשונית ההערות צריכה (`findPdfBookForPersonalNotesKey`). שורה אחת, בלי שינוי בהתנהגות.

### מספרים
בדיקת ספירה `test/pdf_book/pdf_commentary_panel_library_rebuild_test.dart`: שלוש אותיות, תחילת חיפוש ותוצאות.
- לפני (dev): ‏5 בניות של PdfCommentaryPanel.
- אחרי: ‏0. קטלוג חדש עדיין גורם לבנייה אחת, ויש לזה בדיקה.

### בדיקות
- הבדיקה החדשה נכשלת על dev ‏23f98fdfd ‏(Expected 0, Actual 5) ועוברת בענף.
- `flutter test -j 1 test/pdf_book test/personal_notes`: ענף 2444 עברו / 2 דולגו / 0 נכשלו; dev ‏23f98fdfd: ‏2443 / 2 / 0 (ההפרש הוא הבדיקה החדשה).
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים שנגעתי בהם: נקיים. `dart tool/ui_lint_cli.dart --check`: תקין, אין הפרות חדשות.
- `git merge-tree` מול dev ‏23f98fdfd: נקי. מול כל 73 ה-PR הפתוחים: אין התנגשות חדשה (‏#8678, ‏#8576, ‏#8337, ‏#7528, ‏#3036 נוגעים באותו קובץ ומתמזגים בלי התנגשות).

<!-- SUITE -->
