## מה חסר
בתפריט הלחיצה הימנית על פסקה, תת-התפריט "מפרשים על פסקה זו" מציג הצצה בריחוף על שם כל מפרש (#7203). הרשומה "הערות" באותו תפריט הופיעה בלי הצצה — אפשר היה רק לבחור אותה ולראות את ההערות בסרגל הצד.

## הסיבה
ההצצה של #7203 נבנית מקישורים: `paragraphCommentatorLinks` (lib/text_book/utils/commentators_context_menu.dart) אוסף קישורי מפרשים לפי שם, ו-`buildCommentatorsContextMenuChildren` (lib/book_common/utils/commentators_menu.dart) נותן `hoverPreviewBuilder` רק למפרש שיש לו קישורים במפה. "הערות" אינן קישורים: `paragraphCommentators` מוסיף את הרשומה כשיש בפסקה הערות (inline או מהמסד), אבל אין לה אף קישור, ולכן גם אין לה הצצה.

## התיקון
- `paragraphNotes` (commentators_context_menu.dart): הערות הפסקה או הקטע — inline ומהמסד, באותו סדר כמו חלונית ההערות (`notesForLines`). גם `paragraphCommentators` משתמש בה עכשיו.
- `buildCommentatorsContextMenuChildren` מקבל `previewNotes` (ואת הגנת הספר), ולרשומת "הערות" נותן הצצה `CommentatorNotesPreview` (lib/book_common/view/commentator_links_preview.dart, ליד הצצת המפרש): כותרת "הערות" עם סמל פתיחה — לחיצה עליה סוגרת את ההצצה ופותחת את ההערות בחלונית, כמו לחיצה על הרשומה; מתחת ההערות בגופן ובפרופיל התצוגה של המפרשים, 3 ראשונות ו"הצג עוד" (באותם קבועים של הצצת המפרש). ההעתקה מההצצה כפופה להגנת הספר (`state.protection`).
- שני מסלולי התפריט — הקורא המשולב (`combined_book_screen.dart`) וצורת הדף (`simple_text_viewer.dart`) — מעבירים את אותה `paragraphNotes`, פסקה בודדת או קטע שלם (מפרשים על כל הקטע).

בלי הגדרה חדשה.

## בדיקות
- `combined_book_screen_test.dart` — "ריחוף על "הערות" בתפריט המפרשים מציג את הערות הפסקה" בשני המצבים (קורא משולב / צורת הדף), דרך התפריט האמיתי: על upstream/dev נכשל (`hoverPreviewBuilder` הוא null), בענף עובר — ההצצה מציגה את שתי ההערות של הפסקה בלבד.
- `commentator_notes_preview_test.dart` — 3 הערות ו"הצג עוד (2)", ולחיצה על הכותרת פותחת.
- `flutter test -j 1 test/book_common test/text_book test/widgets/misc`: בענף 4,748 עברו, 1 דולגה, 0 נכשלו; על upstream/dev a1ec75174 (עם הבדיקות החדשות) 4,745 עברו, 1 דולגה, 3 נכשלו — הבדיקות החדשות בלבד (2 של התפריט, ו-commentator_notes_preview_test שאינו מתקמפל בלי הווידג'ט).
- `dart analyze` ו-`dart format` נקיים על הקבצים שנגעו; `dart tool/ui_lint_cli.dart` — 0 הפרות חדשות.
<!-- SUITE -->

<!-- REAL SHOTS NEEDED: ספר עם הערות (inline או מהמסד), לחיצה ימנית על פסקה עם הערה → "מפרשים על פסקה זו" → ריחוף על "הערות": לפני — אין חלונית; אחרי — חלונית עם הערות הפסקה. בקורא המשולב ובצורת הדף. -->

Fixes #7926
