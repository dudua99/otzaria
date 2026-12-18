## מה השתנה

קובץ אחד: `test/pdf_book/pdf_book_screen_test.dart`. הוסרו ממנו 16 בדיקות כפולות ושלוש פונקציות עטיפה שהוגדרו בתוך קובץ הבדיקה. כל אחת מהבדיקות שהוסרו בודקת קוד שכבר נבדק במקום אחר באותו קלט, ושם הבדיקה חזקה יותר או שווה. אין שינוי בקוד האפליקציה.

- 11 בדיקות (שתי קומיטים, הראשון): קבוצות `shouldShowOpenPdfCommentaryPaneEntry`, `shouldShowSelectPdfCommentatorsEntry`, `shouldShowOpenPdfLinksPaneEntry` ו"תרחישים חוצי-טאב בחלונית הצד". הבדיקות לא קראו לקוד של מסך ה-PDF. הן קראו לעטיפות שהוגדרו בקובץ הבדיקה עצמו, וכל עטיפה קראה לאחד הכללים המשותפים ב-`lib/book_common/utils/commentators_menu.dart` עם ערך קבוע. בדיקות הכללים המשותפים כבר בודקות את אותם צירופים בדיוק. גם אם הקריאה ב-`pdf_book_screen.dart` הייתה משתנה, הבדיקות האלה לא היו נכשלות, כי העטיפות שייכות לבדיקה ולא לקוד.
- 5 בדיקות (הקומיט השני): בדיקות של פריט בודד של `buildPdfLinksContextMenuEntry`. אותו פריט, עם אותם ערכים, כבר נבדק במלואו בתיאור התפריט השלם ב-`test/pdf_book/pdf_context_menu_pin_test.dart`: תוויות, סדר, מצב מושבת, מפריד, והפעולה שכל פריט מפעיל.

נשארו בקובץ 31 בדיקות. בין השאר נשארו שתי בדיקות של תפריט הקישורים שתיאור התפריט אינו מכסה: בניית תת-התפריט בעצלתיים, ותת-תפריט בלי פריט החלונית כשיש קישורים.

נבדקו גם `pdf_commentator_selection_persistence_test.dart`, `pdf_context_menu_pin_test.dart`, `pdf_hand_mode_grabbing_cursor_test.dart` ו-`pdf_toggle_commentators_pane_test.dart` באותה תיקייה, יחד עם 31 הבדיקות שנשארו כאן. כולן נשארו.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק ומי משתמש בו היום | למה היא מיותרת היום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1–3 | 803170fe7 | `pdf_book_screen_test.dart:118`, `:128`, `:138` — קבוצת `shouldShowOpenPdfCommentaryPaneEntry` (true כשיש נבחרים, false בלי נבחרים, false כשטאב המפרשים פעיל) | `shouldShowOpenCommentatorsPaneEntry` (`commentators_menu.dart:15`). קוראים לו `pdf_book_screen.dart:1145`, `combined_book_screen.dart:1611` ו-`simple_text_viewer.dart:2750` | הבדיקות קראו לעטיפה שבקובץ הבדיקה עם `showCommentaryAsExpansionTiles: false`. אלה אותם שלושה צירופים שכבר נבדקים ישירות | `test/text_book/utils/commentators_context_menu_test.dart:790` "פתיחת החלונית דורשת מפרשים נבחרים ולשונית מפרשים לא פעילה" (שלושת הצירופים) | הוסרה — כפילות |
| 4–6 | 803170fe7 | `:221`, `:228`, `:235` — קבוצת `shouldShowSelectPdfCommentatorsEntry` (כולל "מציגה גם בלי מפרשים נבחרים") | `shouldShowSelectCommentatorsEntry` (`commentators_menu.dart:26`). קוראים לו `pdf_book_screen.dart:1151`, `combined_book_screen.dart:1616` ו-`simple_text_viewer.dart:2755` | עטיפה עם `hasOpenCommentatorsPaneWithFilterCallback: true`, באותם צירופים | `commentators_context_menu_test.dart:817` "'בחר מפרשים מרובים' מוצג גם בלי מפרשים נבחרים", ו-`:790` למקרה בלי נבחרים | הוסרה — כפילות |
| 7–9 | 803170fe7 | `:256`, `:266`, `:276` — קבוצת `shouldShowOpenPdfLinksPaneEntry` | `shouldShowOpenLinksPaneEntry` (`commentators_menu.dart:215`). קוראים לו `pdf_book_screen.dart:1173`, `combined_book_screen.dart:1761` ו-`simple_text_viewer.dart:2295` | עטיפה ששולחת את הפרמטרים כמו שהם. שלושת הצירופים זהים | `test/text_book/view/combined_view/combined_book_screen_test.dart:1147` קבוצת `shouldShowOpenLinksPaneEntry` (אותם שלושה צירופים) | הוסרה — כפילות |
| 10–11 | 803170fe7 | `:428`, `:438` — "תרחישים חוצי-טאב בחלונית הצד" | אותם שני הכללים | אותה קבוצה, אותן קריאות ואותם ערכים | `combined_book_screen_test.dart:1491` "תרחישים חוצי-טאב בחלונית הצד" | הוסרה — כפילות |
| 12 | de160a268 | `:328` "הפריט 'קישורים' מושבת כשאין קישורים רלוונטיים" | `buildPdfLinksContextMenuEntry` (`pdf_context_menu_builders.dart`). קורא לו `pdf_book_screen.dart` (תפריט ההקשר של עמוד PDF) | התיאור המלא כבר מראה "קישורים … (disabled)" עם רשימה ריקה, באותו קלט | `pdf_context_menu_pin_test.dart:75` ו-`:102` | הוסרה — כפילות |
| 13 | de160a268 | `:340` "הפריט 'קישורים' פעיל כשיש קישורים רלוונטיים" | כנ"ל | התיאור מראה "קישורים" בלי (disabled) כשיש שני קישורים | `pdf_context_menu_pin_test.dart:57` | הוסרה — כפילות |
| 14 | de160a268 | `:351` "childrenBuilder מחזיר פריט 'פתח חלונית' + divider" | כנ"ל | התיאור מראה את פריט החלונית, את המפריד ואת שני הקישורים, בסדר המדויק | `pdf_context_menu_pin_test.dart:57` | הוסרה — כפילות |
| 15 | de160a268 | `:394` "onOpenLinksPane מופעל בלחיצה על פריט 'פתח חלונית'" | כנ"ל | הלחיצה על פריט החלונית נבדקת שם ברשימת הפעולות (`'links pane'`) | `pdf_context_menu_pin_test.dart:118` "כל פריט מפעיל את הפעולה שלו" | הוסרה — כפילות |
| 16 | de160a268 | `:408` "onOpenLink מופעל עם הקישור הנכון בלחיצה על פריט קישור" | כנ"ל | שם לוחצים על כל קישור, והבדיקה דורשת שכל אחד יפעיל את הקישור שלו, בסדר | `pdf_context_menu_pin_test.dart:118` | הוסרה — כפילות |

### הוכחה שהבדיקות שנשארו תופסות את מה שהוסר
כל מוטציה הוחלה על עותק נפרד של הקוד, ואחריה הורצו הבדיקות שנשארו:
- `commentators_menu.dart`: הסרת `!isCommentatorsTabActive` מ-`shouldShowOpenCommentatorsPaneEntry`. נכשלת `commentators_context_menu_test.dart:790`.
- הסרת `hasSelectedCommentators &&` מאותה פונקציה. נכשלות `commentators_context_menu_test.dart:790` ו-`combined_book_screen_test` "'פתח מפרשים' מסתתרת כשאין מפרשים נבחרים".
- הסרת `&& !isCommentatorsTabActive` מ-`shouldShowSelectCommentatorsEntry`. נכשלת `commentators_context_menu_test.dart:817`.
- `shouldShowOpenLinksPaneEntry` מחזירה `hasLinks` בלבד. נכשלת `combined_book_screen_test` "מחזירה false כשטאב הקישורים כבר פעיל". כשהיא מחזירה `!isLinksTabActive` בלבד, נכשלת "מחזירה false כשאין קישורים".
- `pdf_context_menu_builders.dart`: `enabled: true` גורם לכישלון של שתי בדיקות ב-`pdf_context_menu_pin_test`, ו-`enabled: false` לכישלון של "עם מפרשים וקישורים בעמוד ובלי בחירה". אם פריט החלונית לא מפעיל את `onOpenLinksPane`, או אם כל קישור מפעיל את הקישור הראשון, נכשלת "כל פריט מפעיל את הפעולה שלו". אם `openPaneEntry: null` כשיש קישורים, נכשלות שתי בדיקות שם.

## קוד מת (לא שונה ב-PR הזה)
- `resolveReadyPdfPageNumber` (`lib/pdf_book/utils/pdf_viewer_lifecycle_policy.dart:45`): לפי `git grep` אין לו אף קורא ב-`lib/`. שלוש הבדיקות שלו (`pdf_book_screen_test.dart`, קבוצת `resolveReadyPdfPageNumber`) נשארו, כי הן בודקות אותו כמו שהוא.

## בדיקות
- `test/pdf_book/` (כל התיקייה, `flutter test` עם כיסוי): בבסיס 1275 עברו, 0 נכשלו, 0 דולגו. בענף 1259 עברו, 0 נכשלו, 0 דולגו. ההפרש הוא בדיוק 16 הבדיקות שהוסרו.
- `test/text_book/utils/commentators_context_menu_test.dart`: 41/0. `test/text_book/view/combined_view/combined_book_screen_test.dart`: 68/0.
- כיסוי (`lcov.info` של `test/pdf_book/`, בסיס מול ענף): אף שורה ב-`lib/` לא איבדה כיסוי. `commentators_menu.dart` 53/53, `pdf_context_menu_builders.dart` 25/25.
- `dart analyze` נקי. `dart format --set-exit-if-changed` נקי. ייבוא `commentators_menu.dart`, שנשאר בלי שימוש, הוסר.
- השינוי נוגע רק ב-`test/`. אין שם תג issue בבדיקות שהוסרו. `git merge-tree` מול dev נקי, ואף PR פתוח לא משנה את הקובץ.

<!-- SUITE -->
