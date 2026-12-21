## מה חסר
בתפריט הלחיצה הימנית על פסקה, תת-התפריט "מפרשים על פסקה זו" מציג הצצה בריחוף על שם כל מפרש (#7203). הרשומה "הערות" באותו תפריט הופיעה בלי הצצה. אפשר היה רק לבחור אותה ולראות את ההערות בחלונית הצד.

## הסיבה
ההצצה של #7203 נבנית מקישורים. `paragraphCommentatorLinks` (lib/text_book/utils/commentators_context_menu.dart) אוסף את קישורי המפרשים לפי שם, ו-`buildCommentatorsContextMenuChildren` (lib/book_common/utils/commentators_menu.dart) נותן `hoverPreviewBuilder` רק למפרש שיש לו קישורים במפה. "הערות" אינן קישורים. `paragraphCommentators` מוסיף את הרשומה כשיש בפסקה הערות (inline או מהמסד), אבל אין לה אף קישור, ולכן גם אין לה הצצה.

## התיקון
- `paragraphNotes` (commentators_context_menu.dart) מחזירה את הערות הפסקה או הקטע: inline ומהמסד, באותו סדר כמו בחלונית ההערות (`notesForLines`). גם `paragraphCommentators` משתמש בה עכשיו.
- `buildCommentatorsContextMenuChildren` מקבל `previewNotes` ואת הגנת הספר. לרשומת "הערות" הוא נותן הצצה `CommentatorNotesPreview` (lib/book_common/view/commentator_links_preview.dart, ליד הצצת המפרש):
  - בראש ההצצה כותרת "הערות" עם סמל פתיחה. לחיצה עליה סוגרת את ההצצה ופותחת את ההערות בחלונית, כמו לחיצה על הרשומה.
  - מתחת לכותרת מוצגות ההערות, בגופן ובפרופיל התצוגה של המפרשים.
  - מוצגות 3 הערות ראשונות, ואחריהן "הצג עוד", באותם קבועים של הצצת המפרש.
  - ההעתקה מההצצה כפופה להגנת הספר (`state.protection`).
- שני מסלולי התפריט מעבירים את אותה `paragraphNotes`, לפסקה בודדת או לקטע שלם (מפרשים על כל הקטע): הקורא המשולב (`combined_book_screen.dart`) וצורת הדף (`simple_text_viewer.dart`).

אין הגדרה חדשה.

## צילומים מהאפליקציה
צולמו מהאפליקציה האמיתית: build של Linux על Xvfb, ספרייה v41, חלון 1920×1080, ממשק בעברית. "לפני" הוא upstream/dev a1ec75174, ו"אחרי" הוא הענף.
הספר "נחלת אבות על אבות", שורה 7, שבה 4 הערות. לחיצה ימנית על הפסקה, אחר כך "מפרשים על פסקה זו", ואז ריחוף על "הערות".
- לפני: אין הצצה.
- אחרי: נפתחת הצצה עם כותרת "הערות", 3 הערות ו"הצג עוד (1)".

לפני משמאל, אחרי מימין:

![בהיר: לפני / אחרי](https://raw.githubusercontent.com/dudua99/otzaria/28c8be222f73afcd747812eb67b5f7040c7736c8/crop_preview_light.png)

![כהה: לפני / אחרי](https://raw.githubusercontent.com/dudua99/otzaria/28c8be222f73afcd747812eb67b5f7040c7736c8/crop_preview_dark.png)

## להחלטת המתחזקים
- עיצוב ההצצה: כותרת "הערות" אחת, וההערות מוצגות ברצף, בלי כותרת לכל הערה.

Fixes #7926

## בדיקות
- `combined_book_screen_test.dart`: הבדיקה "ריחוף על "הערות" בתפריט המפרשים מציג את הערות הפסקה" רצה דרך התפריט האמיתי, בשני המצבים (קורא משולב וצורת הדף). על upstream/dev היא נכשלת, כי `hoverPreviewBuilder` הוא null. בענף היא עוברת, וההצצה מציגה רק את שתי ההערות של הפסקה.
- `commentator_notes_preview_test.dart`: עם 5 הערות מוצגות 3 ו"הצג עוד (2)", ולחיצה על הכותרת פותחת את ההערות.
- `flutter test -j 1 test/book_common test/text_book test/widgets/misc` (Flutter 3.50.1):
  - בענף: 4,748 עברו, 1 דולגה, 0 נכשלו.
  - על upstream/dev a1ec75174, עם הבדיקות החדשות: 4,745 עברו, 1 דולגה, 3 נכשלו. כל השלוש הן הבדיקות החדשות: 2 של התפריט, ו-commentator_notes_preview_test שלא מתקמפל בלי הווידג'ט.
- `dart analyze` ו-`dart format` נקיים על כל הקבצים שנגעו בהם. `dart tool/ui_lint_cli.dart`: אין הפרות חדשות.
<!-- SUITE -->
