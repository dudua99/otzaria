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
- בדיקה עצמאית (QA): כל 47 קובצי הבדיקה שמייבאים את `pdf_book_screen.dart`, עם `flutter test -j 1`. בענף (0319b9f5b): ‏439 עברו, 0 נכשלו. בבסיס (הקוד של upstream/dev 6f0668b34 עם אותן בדיקות): ‏438 עברו ונכשלה 1, הבדיקה החדשה. בשני הצדדים יש עוד "כשל" אחד שאינו בדיקה: הרשימה כוללת את `test/pdf_book/support/pdf_reader_position_fixture.dart`, קובץ עזר בלי `main`.

## צילומים מהאפליקציה

### לפני / אחרי (אפליקציה אמיתית, Linux)

אלה צילומים של האפליקציה האמיתית, בבנייה ל-Linux על Xvfb עם ספריית v41, בחלון 1280x800. בכל זוג, לפני משמאל ואחרי מימין. "לפני" הוא upstream/dev 6f0668b34, ו"אחרי" הוא שני הקומיטים של הענף על אותו בסיס.

שני קובצי PDF של עמוד אחד נפתחו כ-`PdfBookTab`. הראשון הוא "ספר אישי", שאין לו ספר טקסט מלווה (`getCompanionBook` מחזיר null), בדיוק כמו PDF אישי. השני הוא "ברכות", קובץ ביקורת שהספר המלווה שלו הוא "ברכות". מצב הרשומות נלקח מתפריט ההקשר האמיתי של העמוד ומהסרגל.

**PDF בלי ספר מלווה, לחיצה ימנית על העמוד.** לפני: "מפרשים" פעיל. אחרי: "מפרשים (disabled)".

![תפריט ההקשר, PDF אישי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7150-real/compare_personal_menu.png)

**PDF בלי ספר מלווה, הסרגל.** "פתח כרטיסיית מפרשים" פעיל לפני ומושבת אחרי.

![הסרגל, PDF אישי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7150-real/compare_personal_toolbar.png)

**ביקורת: "ברכות", עם ספר מלווה.** "מפרשים" והכפתור פעילים, לפני ואחרי.

![תפריט ההקשר, ברכות](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7150-real/compare_control_berakhot_menu.png)

![הסרגל, ברכות](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7150-real/compare_control_berakhot_toolbar.png)
