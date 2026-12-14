## מה הבעיה

בתפריט המפרשים (לחצן ימני ← "מפרשים על פסקה זו", וב-PDF "מפרשים") הופיע הפריט "הצג רק מפרש אחד (נשמר לספר)". משתמשים לא הבינו מה הוא עושה (#6964).

ההחלטה:
- Nathaniel-260 ב-#7234: "רק בגלל שלא הצלחתי להבין את ההגדרה הייתי מסיר. בקיצור תסיר".
- Y-PLONI ב-#7234: "אשמח שתכין pr חדש, להסרת ההגדרה", וב-#6964: "אנא הסר את ההגדרה".

## מקור

הפריט נוסף ב-3f21f242dc (#6183, "מפרשים: בחירה בלעדית וניווט למפרש הבא"). ב-8b2977c43 נוסף לו ב-PDF מסלול ייעודי: `onSelectOnlyCommentator` ובקשת הרחבה (`expandCommentatorRequest`) לחלונית המפרשים של PDF.

## מה הוסר

רק מה שקיים בשביל הפריט הזה:
- `lib/book_common/utils/commentators_menu.dart`: הפריט ותת-התפריט שלו, והפרמטרים `selectOnlyLabel` ו-`onSelectOnlyCommentator`. חישוב המפרשים שאינם בקבוצה חזר למקום שבו היה לפני 8b2977c43.
- `lib/pdf_book/view/pdf_book_screen.dart`, `lib/pdf_book/view/pdf_commentary_panel.dart`: המסלול הייעודי ב-PDF (`expand` ב-`_setActiveCommentators`, `_expandCommentatorRequest`, `expandCommentatorRequest` והטיפול בו בחלונית). אין לו שימוש אחר.
- `combined_book_screen.dart`, `simple_text_viewer.dart`: העברת התווית.
- המחרוזת באנגלית ב-`settings_en.arb`. `settings_catalogs.g.dart` נוצר מחדש עם `dart run tool/generate_settings_l10n.dart`.

מה שלא השתנה: שמירת בחירת המפרשים לספר, הוספת מפרש בלחיצה, "הצג את כל המפרשים", "הצג את כל [קבוצה]", "בחר מפרשים מרובים", "פתח את חלונית המפרשים", הצצה בריחוף, וניווט "המפרש הבא" מ-#6183.

Closes #6964
Refs #6183

## בדיקות

בדיקה שנכשלת על dev ועוברת בענף:
- `test/text_book/utils/commentators_context_menu_test.dart`: "התפריט אינו מציע 'הצג רק מפרש אחד'".
- `test/text_book/view/page_shape/simple_text_viewer_context_menu_test.dart`: פתיחת התפריט בטקסט ובדיקה שהפריט לא מופיע.
- `test/pdf_book/pdf_toggle_commentators_pane_test.dart`: אותו דבר בתפריט ה-PDF.
- רשימות התפריט המלאות ב-`combined_view_context_menu_test.dart` ו-`simple_text_viewer_menu_entries_test.dart` עודכנו בלי הפריט.

בדיקות שהוסרו כי בדקו רק את הפריט שהוסר:
- `commentators_context_menu_test.dart`: "מחליפה את הבחירה ושולחת אותו מפרש לפתיחה ולגלילה", "סימון בלעדי רק לבחירה יחידה וללא שמות כפולים", "orders exclusive choices like the grouped context menu".
- `simple_text_viewer_context_menu_test.dart`: "בחירה בלעדית בצורת הדף מסנכרנת פסקה ושומרת את הטורים (#6183)" (הוחלפה בבדיקה החדשה).
- `pdf_toggle_commentators_pane_test.dart`: "בחירה בלעדית מתפריט ה־PDF מרחיבה מפרש מכווץ" (הוחלפה בבדיקה החדשה).
- `commentator_menu_below_scroll_test.dart`: "exclusive selection reveals the chosen commentator below".
- `pdf_commentator_selection_persistence_test.dart`: "בחירה בלעדית נשמרת לפתיחת PDF הבאה ושומרת זום (#6183)".

הרצה עם `flutter test -j 1` על 161 קובצי בדיקה: כל מה שמייבא את הקבצים שנגעו בהם (`commentators_menu.dart`, `pdf_book_screen.dart`, `pdf_commentary_panel.dart`, `combined_book_screen.dart`, `simple_text_viewer.dart`, `settings_catalogs.g.dart`, `commentators_context_menu.dart`) והקבצים שהשתנו:
- בענף: 1792 עברו, 0 נכשלו.
- ב-upstream/dev (aa2dcb38d): 1796 עברו, 0 נכשלו, ומתוכם הבדיקות החדשות נכשלות.
- ההפרש של 4 הוא הבדיקות שהוסרו (5 הוסרו, 1 נוספה ב-`commentators_context_menu_test.dart`, ושתיים הוחלפו אחת-באחת).
- בשתי ההרצות נטענו בטעות גם 3 קובצי עזר שאינם בדיקות (`pdf_reader_position_fixture.dart`, `issue6516_notes_marker_fixture.dart`, `page_shape_commentary_no_links_harness.dart`), ולכן יש 3 שגיאות "loading" זהות בשתיהן.

- בדיקה בלתי תלויה נוספת, `flutter test -j 1 test/pdf_book test/text_book test/book_common test/settings/l10n`: בענף 5788 עברו, 1 דולגה, 0 נכשלו; ב-upstream/dev (aa2dcb38d) 5792 עברו, 1 דולגה, 0 נכשלו (ההפרש של 4 הוא הבדיקות שהוסרו). כל 7 קובצי הבדיקה שהשתנו, כשהם מועתקים ל-dev: 5 נכשלים (על הפריט שעוד קיים), 2 עוברים; בענף כולם עוברים.
- `dart run tool/generate_settings_l10n.dart`: הקטלוג מעודכן (2072 רשומות), אין שינוי.

`flutter analyze` על כל הפרויקט נקי, `dart format` נקי, `dart tool/ui_lint_cli.dart` בלי הפרות חדשות.

## צילומים מהאפליקציה

מבנה Linux של האפליקציה האמיתית על Xvfb, ספרייה v41, ממשק בעברית, חלון 1280x800. ספר בראשית, לחצן ימני על הטקסט ← "מפרשים על פסקה זו".

לפני (upstream/dev aa2dcb38d):

![לפני](https://raw.githubusercontent.com/dudua99/otzaria/a1e157d596f6a01cf37e54963caf11cea5706421/before_commentators_menu.png)

אחרי:

![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/a1e157d596f6a01cf37e54963caf11cea5706421/after_commentators_menu.png)

השוואה (אחרי משמאל, לפני מימין):

![השוואה](https://raw.githubusercontent.com/dudua99/otzaria/a1e157d596f6a01cf37e54963caf11cea5706421/compare_commentators_menu.png)

<!-- SUITE -->
