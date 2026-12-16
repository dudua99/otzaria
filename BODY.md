## מה היה שבור

בדיווח מהתוכנה שמאחורי #7385, קובץ errors.txt מכיל 36 פעמים את אותה חריגה:
`Null check operator used on a null value` ב-`_LockSelectionEdgeAction._hasRtlSelectionEdges`
(`lib/widgets/text/rtl_selection_shortcuts.dart`). זו גרסת 0.9.99 מ-9 ו-10 בדצמבר.

אפשר לשחזר את זה כך: בוחרים טקסט בעכבר בתוך תצוגה נגללת, ומרחיבים את הבחירה ב-Shift+למטה עד שהקצה שזז יורד מתחת לתצוגה. ברגע הזה:
- Flutter מחזיר לקצה שיצא מהתצוגה `SelectionPoint` ריק, ו-`selectionEndpoints` משכפל את הקצה השני.
- קיצורי ה-RTL קוראים את `startGlyphHeight` או `endGlyphHeight` של הקצה הריק. ה-getter של Flutter עושה `startSelectionPoint!` וזורק.
- החריגה נזרקת בכל לחיצה, וההרחבה נעצרת. בלי הקיצורים של אוצריא, Flutter ממשיך להרחיב באותו מצב בלי חריגה.

## סיבת השורש

- 0c54c5daa ("הגבל נעילת קצה בחירה לפסקת RTL מזוהה", 27.11) הוסיף את הקריאה ל-`startGlyphHeight`/`endGlyphHeight` בלי בדיקה. זה המסלול של Shift+למעלה/למטה/Home/End.
- 491c09ee7 (10.12) העביר את הקריאה ל-`_hitSelectionEdge`. מאז היא משמשת גם את Shift+ימין/שמאל (`_PhysicalExtendSelectionAction`).

## התיקון

ב-`_hitSelectionEdge`, כשהגובה של הקצה זורק (`on TypeError`, כמו ב-`_selectionEndpoints` הקיים בקובץ), הפונקציה מחזירה `null`, כלומר "לא נפגעה פסקה". שני המסלולים כבר מטפלים ב-`null`:
- `_LockSelectionEdgeAction` לא נועל קצה ומשאיר את המקש ל-Flutter.
- `_PhysicalExtendSelectionAction` לא מזהה פסקת LTR וממשיך במסלול הרגיל.

כך ההרחבה חוזרת לעבוד כמו לפני 0c54c5daa: Flutter ממשיך להרחיב גם כשקצה אחד מחוץ לתצוגה. התיקון הוא 7 שורות בפונקציה אחת.

## להחלטת המתחזקים

- מקרה שנשאר, והוא באג של Flutter ולא של אוצריא: כשהבחירה נעשתה בעכבר (או ב-Ctrl+A), גוללים עד ששני קצוות הבחירה נראים כאחד, ולוחצים Shift+חץ לפני כל הרחבה במקלדת. אז `SelectableRegion` של Flutter ‏(3.50.1) זורק Null check מתוך הקוד שלו (`_determineIsAdjustingSelectionEnd` קורא ל-`startSelectionPoint!` כשהוא עוד לא יודע איזה קצה מזיזים). זה קורה גם בלי הקיצורים של אוצריא. אחרי לחיצת Shift+חץ אחת (המצב הרגיל כשמרחיבים במקלדת) הוא כבר לא קורה.
- נבחנה גם חלופה שבולעת את המקש כשלקצה אין נקודה (הגרסה הקודמת של הענף). היא מעלימה כל חריגה, אבל עוצרת את ההרחבה גם כש-Flutter יכול להמשיך, וזה בדיוק מה שהמשתמש ניסה לעשות. לכן נבחרה החזרה ל-Flutter.

## בדיקות

- בדיקה חדשה ב-`test/widgets/text/rtl_selection_shortcuts_test.dart`: "הרחבה במקלדת מעבר לתצוגה ממשיכה להרחיב ולא זורקת". היא בונה `SelectableRegion` ‏RTL עם `ListView` של 40 שורות בגובה 300, גוררת בעכבר בתוך השורה הראשונה, ולוחצת 24 פעמים Shift+למטה. אחרי כל לחיצה היא מוודאת שאין חריגה ושהבחירה גדלה.
  - על upstream/dev ‏7ebeda0f2: נכשלת בלחיצה ה-24 עם `_TypeError: Null check operator used on a null value`.
  - על הגרסה הקודמת של הענף (בליעת המקש): נכשלת בלחיצה ה-24, כי הבחירה נעצרת ב-277 תווים.
  - עם התיקון: עוברת. כל הקובץ: 33 מתוך 33.
- סוויטות קשורות, `flutter test -j 1`: ‏`test/widgets/text`, ‏`test/widgets/selection`, וכל קובץ בדיקה שמייבא את `rtl_selection_shortcuts.dart` או קובץ שמשתמש בו (`app_selection_area`, `selection_copy_shortcuts`, `rtl_text_field`, `keyboard_shortcuts`, `combined_book_screen`, `simple_text_viewer`, `talmud_daf_view`, `links_list_view`, `commentary_list_base`, `personal_note_editor`, `pdf_commentary_panel`).
  - בענף: 2988 עברו, 4 דולגו, 4 נכשלו.
  - ב-upstream/dev ‏7ebeda0f2: ‏2987 עברו, 4 דולגו, 4 נכשלו.
  - ההפרש הוא הבדיקה החדשה. 4 הכישלונות זהים בשני הצדדים: אלה קובצי עזר בלי `main` שנכנסו לרשימה כי הם מייבאים את הקבצים האלה (`clean_uil_011.dart`, `issue6516_notes_marker_fixture.dart`, `issue6519_commentary_host.dart`, `page_shape_commentary_no_links_harness.dart`). הם לא בדיקות.
<!-- SUITE -->
- `dart analyze` ו-`dart format --set-exit-if-changed` על שני הקבצים נקיים. `dart tool/ui_lint_cli.dart`: אין הפרות חדשות.
- הענף מתמזג נקי עם upstream/dev ‏7ebeda0f2. מול 107 ה-PR הפתוחים אין התנגשות חדשה (`git merge-tree`).
- אין שינוי חזותי.

Refs #7385
