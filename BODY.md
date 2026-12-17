## מה היה שבור
ב־Windows, גרירת טקסט מסומן החוצה (לתוכנה אחרת) מחלונית המפרשים, מחלונית הקישורים ומחלונית המפרשים של PDF מחקה את הבחירה באוצריא. בקורא עצמו זה כבר תוקן ב־#6348, ושם הבחירה נשארת.

## הסיבה
‏98a790758 (PR #6348) הוסיף את `DragPreservingSelectionArea` — עוטף של `SelectionArea` שמשהה את אירועי הבחירה עד שברור אם הלחיצה היא קליק או גרירה — אבל חיבר אותו רק לקורא (`combined_book_screen.dart`, `simple_text_viewer.dart`).
שלוש החלוניות שגרירת הטקסט נוספה להן ב־fc6820382 (#6780) המשיכו לעטוף `SelectionArea` רגיל בתוך `SelectedTextDragRegion`:
- `lib/text_book/view/commentary_list_base.dart` (חלונית המפרשים, הטור בצורת הדף וטאב המפרשים)
- `lib/widgets/commentary/links_list_view.dart` (חלונית הקישורים)
- `lib/pdf_book/view/pdf_commentary_panel.dart` (מפרשי PDF, בחלונית ובטאב)

לכן Flutter כיווץ את הבחירה כבר בלחיצה על הטקסט המסומן, לפני שגרירת מערכת ההפעלה התחילה.

## התיקון
אותו `DragPreservingSelectionArea` הקיים בשלוש החלוניות (שלוש שורות, בלי קוד חדש ובלי הגדרה חדשה). קליק רגיל עדיין מבטל את הבחירה, ובחירה רגילה, לחיצה כפולה/משולשת ו־Shift+קליק עובדים כמו בקורא.

## בדיקות
- בדיקה חדשה משותפת `test/test_helpers/selected_text_drag_keeps_selection.dart`: בחירת הכול, לחיצת עכבר על הטקסט המסומן, גרירה מעבר לסף וסיום — הבחירה (הטקסט, הטווח והסטטוס) נשארת בכל שלב.
  נוספה ל־`commentary_selected_text_drag_test.dart` (מפרשים), `links_list_selected_text_drag_test.dart` (קישורים) ו־`pdf_commentary_lazy_list_test.dart` (PDF, חלונית וטאב). 4 הבדיקות נכשלות על dev (הבחירה נמחקת כבר בלחיצה) ועוברות עם התיקון.
- 5 קובצי בדיקה קיימים חיפשו `find.byType(SelectableRegion)`, שלא מוצא את התת־סוג `DragPreservingSelectableRegion` — הוחלפו ל־`find.bySubtype`, בדיוק כמו ש־98a790758 עשה בבדיקות הקורא.
- כל קובצי הבדיקה הקשורים (136 קבצים: מייבאים את הקבצים שנגעתי בהם או משתמשים ב־SelectableRegion/SelectionArea/גרירה), `flutter test -j 1`:
  - ענף: 2315 עברו (2311 של dev + 4 החדשות), 0 נכשלו, 0 דולגו
  - dev ‏(796a8aa69): ‏2311 עברו, 0 נכשלו, 0 דולגו
- `dart analyze` ו־`dart format` נקיים על כל הקבצים שנגעתי בהם; `dart tool/ui_lint_cli.dart` — אין הפרות חדשות.
- אין התנגשות חדשה מול 67 ה־PR הפתוחים.

<!-- SUITE -->

Closes #7731
