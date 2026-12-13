## מה היה
בספר PDF שאין לו ספר טקסט מלווה (למשל PDF אישי) אין מפרשים בכלל. למרות זאת:
- תת־התפריט **"מפרשים"** בתפריט ההקשר (לחיצה ימנית על העמוד) היה פעיל, ופתח "פתח חלונית מפרשים" / "בחר מפרשים" לחלונית ריקה;
- הכפתור **"פתח כרטיסיית מפרשים"** בסרגל היה פעיל, ופתח כרטיסייה ריקה.

palmoni5 ב-#7150: "הלחצן צריך להיות מואפר ולא פעיל כשאין מפרשים", ו-Nathaniel-260 הסכים ("צודק צריך לטפל בזה").

## שורש
- תת־התפריט פעיל כשיש בעמוד מפרשים **או** כש-`canSelectCommentators` (`pdf_context_menu_builders.dart`: `commentatorsEnabled: hasRelevantCommentators || canSelectCommentators`). ב-PDF הערך מגיע מ-`shouldShowSelectCommentatorsEntry` עם `hasOpenCommentatorsPaneWithFilterCallback: true` קבוע (3851f80dc). המטרה הייתה לאפשר בחירה ראשונית של מפרשים גם בעמוד בלי מפרשים. החריגה הזו לא בדקה אם לספר יש מקור מפרשים בכלל, ולכן היא חלה גם על PDF בלי ספר מלווה.
- הכפתור "פתח כרטיסיית מפרשים" (0ee3af1f6) נבנה תמיד עם `onPressed` פעיל.

## התיקון
`_loadPdfHeadingsAndLinks` כבר מחפש את הספר המלווה (`getCompanionBook`). עכשיו גם נשמר אם הוא נמצא (`_hasCompanionTextBook`). בלי ספר מלווה, הבחירה הראשונית בתפריט ההקשר מושבתת, ולכן גם "מפרשים", וגם הכפתור מושבת (`onPressed: null`, מואפר).
- עד שהטעינה מסתיימת ההתנהגות כמו קודם. ספר PDF שיש לו ספר מלווה (למשל הש"ס) לא מושפע, כולל הבחירה הראשונית בעמוד בלי מפרשים.
- אין הגדרה חדשה. השינוי הוא 6 שורות בקובץ אחד.

**לא נכלל:** השאלה של palmoni5 אם להסיר לגמרי קישורים ומפרשים מ-PDF. Nathaniel-260 השאיר אותה להחלטתו.

Closes #7150

## בדיקות
- חדשה: `test/pdf_book/pdf_personal_commentators_menu_test.dart` מעלה `PdfBookScreen` אמיתי (pdfrx + pdfium) עם ספרייה בלי ספר טקסט מלווה. היא בונה את תפריט ההקשר האמיתי של הצפיין דרך `AppContextMenuRegion.menuBuilder` ובודקת את פעולת "פתח כרטיסיית מפרשים" בסרגל. ב-upstream/dev היא נכשלת (`'מפרשים'` ולא `'מפרשים (disabled)'`, ו-`onPressed` לא null). בענף היא עוברת.
- `flutter test -j 1 test/pdf_book test/tabs test/attached_libraries/attached_external_links_test.dart test/design_system/responsive/panes_behavior_test.dart test/plugins/services/reader_location_tracker_pdf_page_test.dart test/utils/navigation/view_switch_reuses_open_tab_test.dart`:
  - בענף: ‏2342 עברו, 0 נכשלו.
  - ב-upstream/dev ‏6f0668b34: 2341 עברו, 0 נכשלו (בלי הבדיקה החדשה).
- `test/pdf_book/pdf_context_menu_pin_test.dart` (מבנה תפריט ההקשר של PDF) עובר בלי שינוי.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים שנגעתי בהם: נקי. `dart tool/ui_lint_cli.dart`: אין הפרות חדשות.

<!-- SUITE -->

<!-- REAL SHOTS NEEDED: ספר PDF אישי (תיקייה אישית) פתוח: לחיצה ימנית על העמוד — לפני: "מפרשים" פעיל; אחרי: "מפרשים" מואפר. וגם הסרגל — לפני: "פתח כרטיסיית מפרשים" פעיל; אחרי: מואפר. לביקורת: ספר PDF של הש"ס עם מפרשים — אותו מצב בשני הצדדים. -->
