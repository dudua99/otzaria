## מה היה חסר

בקורא אפשר לבחור טקסט ולגרור אותו ישר לוורד או לאפליקציה אחרת (#3921). המדווח ביקש את אותה אפשרות בחלונית המפרשים והקישורים, בצורת הדף ובטאב המפרשים המלא. שם הגרירה לא עבדה: גרירה על טקסט נבחר רק שינתה את הבחירה.

## הסיבה

`SelectedTextDragRegion` נוסף ב-212f615c9 ו-bf0e894d0 (#3921) רק לקורא הרציף (`combined_book_screen.dart`) ול-`SimpleTextViewer` (גוף הספר וטורי המפרשים בצורת הדף). שני רכיבי בחירה נוספים נשארו בלעדיו:
- `CommentaryListBase`: רשימת המפרשים בחלונית הצד, הטור הימני בצורת הדף וטאב המפרשים המלא.
- `LinksListView`: חלונית הקישורים (גם בספרי PDF).

## השינוי

- `ContextMenuUtils.captureFormattedTextDrag` מכין לגרירה את אותו תוכן ש-Ctrl+C מעתיק ממפרש (`copyFormattedText`): HTML מעוצב, כותרת מקור לפי הגדרת ההעתקה הקיימת, גופן המפרשים, ואותה הגבלת מו"ל. הוא לא נוגע בלוח. ההגדרות נלכדות בלחיצה, וההגבלה וההמרה רצות רק כשהגרירה מתחילה, בדיוק כמו בקורא.
- `CommentaryListBase` ו-`LinksListView` עוטפים את ה-`SelectionArea` הקיים ב-`SelectedTextDragRegion` הקיים. אין מימוש גרירה חדש, אין שינוי בקורא ואין הגדרה חדשה.
- `_multiItemCopyGuard` לוכד עכשיו את הבחירה בכל מפרש לפני ה-await. בגרירה הבחירה כבר משתנה עד שההגבלה נבדקת. ב-Ctrl+C אין שינוי בהתנהגות.

כללי הגרירה זהים לקורא: רק גרירה שמתחילה על טקסט שכבר נבחר, בכפתור שמאלי של עכבר, ורק במחשב (Windows, ‏macOS, ‏Linux). גרירה רגילה עדיין בוחרת טקסט, ולחיצה על קישורים לא השתנתה.

## מה לא נכלל

צורת הדף החדשה (דף וילנא, `lib/tzurat_hadaf`, מבוססת על החבילה `tzurat_hadaf`) עדיין לא תומכת בבחירת טקסט בכלל. אין בה מה לגרור עד שתתווסף בחירה, וזה שינוי בחבילה עצמה. לכן "Refs" ולא "Closes".

Refs #6780

## בדיקות

- שתי בדיקות חדשות, דרך הרכיבים האמיתיים (Windows): בוחרים טקסט, ובודקים שהגרירה מכינה את הטקסט ואת ה-HTML שלו:
  - `test/text_book/view/selection/commentary_selected_text_drag_test.dart` (`CommentaryListBase`)
  - `test/widgets/commentary/links_list_selected_text_drag_test.dart` (`LinksListView`, קישור פתוח)
  - על upstream/dev שתיהן נכשלות (`Found 0 widgets with type "SelectedTextDragRegion"`). בענף שתיהן עוברות.
- `flutter test -j 1 test/text_book test/widgets/commentary test/pdf_book`: בענף 4,896 עברו, 3 דולגו, 1 נכשלה; על upstream/dev ‏(e5a695d0c) 4,894 עברו, 3 דולגו, 1 נכשלה. ההפרש הוא שתי הבדיקות החדשות. הכישלון זהה בשניהם (`page_shape_super_commentary_wait_test.dart`, תזמון טעינה) וקיים ב-dev.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים ששונו — נקי; `dart tool/ui_lint_cli.dart` — 0 הפרות חדשות.
- `git merge-tree` מול upstream/dev העדכני (8f1d3850b) — נקי; מול 69 ה-PR הפתוחים — אין התנגשות חדשה לעומת dev.

<!-- SUITE -->
