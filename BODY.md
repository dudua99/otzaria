## מה השתנה מול הגוף של #8620

הענף הזה הוא #8620 שהועבר מ-dev אל ראש #8606 (‏8d19794b0a, ענף reader-commentary-pane). התוכן זהה ל-#8620, חוץ משורה אחת:

- `lib/tzurat_hadaf/view/talmud_daf_strategy.dart`: נוסף `import 'package:otzaria/theme/app_tokens.dart';`. ‏#8606 הסיר מהקובץ את `theme_exports.dart`, ש-#8620 קיבל ממנו את `AppTokens` (להשהיית `AppTokens.hoverPreviewDelay`). בלי השורה הזו הקובץ לא מתקמפל על #8606.

ההתנהגות לא השתנתה: ריחוף על הערה אישית בצורת הדף פותח את חלונית ההערה עם אותה השהיה, ויציאה סוגרת אותה. זה עובד גם כשחלונית המפרשים המשותפת של #8606 (`ReaderCommentaryPane`) פתוחה.

## בדיקות (על ראש #8606 ‏8d19794b0a)

- `flutter test -j 1 test/tzurat_hadaf test/text_book/view/commentary_pane test/text_book/bloc/text_book_bloc_test.dart test/text_book/view/commentary_panel_compact_spacing_test.dart`: בענף 806 עברו, 8 דולגו, 0 נכשלו. בבסיס 803 עברו, 8 דולגו, 0 נכשלו. ההפרש הוא הבדיקות החדשות של #8620.
- שני קבצי הבדיקה של #8620, כשהם מועתקים לבסיס, לא מתקמפלים שם (אין `noteId` / `onNoteHover`).
- `flutter analyze` על כל הפרויקט: אין בעיות. `dart format` על 5 הקבצים: נקי. `ui_lint --check`: אין הפרות חדשות.
- `git merge-tree` מול dev ‏f7585107a: נקי.

<!-- SUITE -->

## צילומים מהאפליקציה

לינוקס, ספרייה v45, בראשית פרק א בצורת הדף הקבועה. הערה אישית על פסוק כט. חלון 1600x1000.
ענף `qa-shots/8605-on8606`:
- `preview_pane_closed.png`: העכבר על ההערה, החלונית הצדדית סגורה. חלונית ההערה מוצגת.
- `preview_pane_open.png`: חלונית המפרשים פתוחה, והעכבר שוב על ההערה. חלונית ההערה מוצגת.
- `mouse_outside.png`: העכבר מחוץ להערה. אין חלונית.
- `preview_crop_pane_closed_open.png`: חיתוך של שני המצבים, זה לצד זה.

Fixes #8605
