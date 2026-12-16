## מה היה שבור

בדיווח מהתוכנה שמאחורי #7385, קובץ errors.txt מכיל 36 פעמים את אותה חריגה:
`Null check operator used on a null value` ב-`_LockSelectionEdgeAction._hasRtlSelectionEdges`
(`lib/widgets/text/rtl_selection_shortcuts.dart`). זו גרסת 0.9.99 מ-9 ו-10 בדצמבר.

אפשר לשחזר את זה כך: בוחרים טקסט בתוך תצוגה נגללת, גוללים עד שקצה אחד של הבחירה יוצא מהתצוגה, ולוחצים Shift+למטה, למעלה, ימינה או שמאלה.
- Flutter מחזיר לקצה שיצא מהתצוגה `SelectionPoint` ריק.
- `selectionEndpoints` משכפל אז את הקצה השני, ולכן הבחירה נראית כמו בחירה בשורה אחת.
- קיצורי ה-RTL קוראים את `startGlyphHeight` או `endGlyphHeight` של הקצה הריק, וה-getter של Flutter עושה `startSelectionPoint!` וזורק.

## סיבת השורש

- 0c54c5daa ("הגבל נעילת קצה בחירה לפסקת RTL מזוהה", 27.11) הוסיף את הקריאה ל-`startGlyphHeight`/`endGlyphHeight` בתוך `_hasRtlSelectionEdges` בלי בדיקה. זה המסלול של Shift+למעלה/למטה/Home/End.
- 491c09ee7 (10.12) העביר את הקריאה ל-`_hitSelectionEdge`, ומאז היא משמשת גם את Shift+ימין/שמאל (`_PhysicalExtendSelectionAction`). זה התאום.

## התיקון

לא מספיק להחזיר את המקש לטיפול של Flutter. בדקתי את Flutter 3.50.1 לבד, בלי הקיצורים של אוצריא: גם `_determineIsAdjustingSelectionEnd` של `SelectableRegion` עושה `startSelectionPoint!` וזורק באותו מצב, ב-Shift+למטה, ב-Shift+שמאל וב-Shift+End.

לכן:
- `_hasBothSelectionPoints` בודק אם לשני הקצוות יש נקודת בחירה. הוא עוטף את ה-getter-ים ב-`on TypeError`, כמו `_selectionEndpoints` הקיים.
- כשיש בחירה ולאחד הקצוות אין נקודה, שתי הפעולות (`_PhysicalExtendSelectionAction` ו-`_LockSelectionEdgeAction`) בולעות את המקש. אין לאן להרחיב, והבחירה נשארת כפי שהייתה. בלי בחירה ובשאר המקרים ההתנהגות לא השתנתה.
- כשמקש נבלע, Flutter לא מאבד שום התנהגות. הפעולות שלו ב-`SelectableRegion` תמיד מופעלות ובולעות את המקש בעצמן, גם כשאין מה להרחיב.

## להחלטת המתחזקים

- כששני קצוות הבחירה מחוץ לתצוגה, `selectionEndpoints` עצמו זורק. דרך ה-API הציבורי אי אפשר להבדיל בין המצב הזה לבין "אין בחירה", ולכן לא שיניתי אותו. במצב הזה Flutter זורק בקוד שלו, ולא בקוד של אוצריא. זה לא המקרה שבדיווח.
- גם באזור LTR (שם הקיצורים שקופים) החריגה של Flutter נשארת כמו שהיא. זה באג של Flutter.

## בדיקות

- 4 בדיקות חדשות ב-`test/widgets/text/rtl_selection_shortcuts_test.dart`, בקבוצה "קצה בחירה מחוץ לתצוגה". כל בדיקה בונה `SelectableRegion` RTL עם `ListView` של 40 שורות, בוחרת הכול, גוללת 400 ולוחצת Shift ועוד אחד מארבעת החיצים. הבדיקה מוודאת שאין חריגה ושהבחירה לא השתנתה.
  - על upstream/dev: הקובץ כולו 32 עברו ו-4 נכשלו, וארבע הבדיקות החדשות נכשלות ב-Null check.
  - על הענף: 36 מתוך 36 עוברות.
  - מוטציות: כל אחד משלושת חלקי התיקון נדרש. בלי הבדיקה ב-`_PhysicalExtendSelectionAction`, או בלי הבדיקה ב-`_LockSelectionEdgeAction`, או בלי `KeyEventResult.handled`, נכשלות 2 בדיקות.
- סוויטות קשורות: 245 קבצים, כל קובץ בדיקה שמייבא את `rtl_selection_shortcuts.dart` או קובץ שמשתמש בו (`app_selection_area`, `selection_copy_shortcuts`, `rtl_text_field`, `keyboard_shortcuts`, `combined_book_screen`, `simple_text_viewer`, `talmud_daf_view` ועוד), וגם `test/widgets/text` ו-`test/widgets/selection`. הורצו עם `flutter test -j 1`. בענף עברו 3335, דולגו 4 ולא נכשלה אף אחת. ב-upstream/dev 4a51d40eb: עברו 3331, דולגו 4 ולא נכשלה אף אחת. ההפרש הוא ארבע הבדיקות החדשות.
<!-- SUITE -->
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים שהשתנו נקיים. `dart tool/ui_lint_cli.dart`: אין הפרות חדשות.
- הענף מתמזג נקי עם upstream/dev 4a51d40eb. מול 113 ה-PR הפתוחים אין התנגשות חדשה (`git merge-tree`).

Refs #7385
