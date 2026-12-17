NOT READY
LIBRARY: default_commentator.position של "שולחן ערוך, חושן משפט" — ש"ך ‏(0) לפני סמ"ע ‏(1). MAINTAINER DECISION: האם לתת למשתמש לשנות את סדר המפרשים בהדפסה (בלי הגדרה חדשה).

מה נבדק על upstream/dev e9d50c3de (17.12):
- הדפסה וייצוא ל-Word משתמשים באותו `_buildPrintBlocks` (lib/printing/view/printing_screen.dart:1723). הסדר נקבע ב-`getLinksforIndexs` ← `sortLinksByCommentatorOrder(links, _selectedCommentators)`, ו-`_selectedCommentators = List.of(widget.activeCommentators)` (שורה 490).
- מהספר (`showBookPrintingScreen`) מועבר `state.activeCommentators`, כלומר בדיוק הסדר שבו חלונית המפרשים בעיון מציגה אותם (`_allSelectedCommentators`). ההדפסה כבר תואמת לעיון, ואין פער לתקן באפליקציה.
- את `activeCommentators` מסדר בורר המפרשים (`CommentatorsSelectionPanel._orderSelection`): לפי דור, ובתוך דור קודם מפרשי ברירת המחדל לפי `position` (`_promoteBase` ב-commentator_group_builder.dart). אין בעיון שום אפשרות לשנות את הסדר ידנית.
- בדיקה במסד של ספריית v41 (`seforim.db`, טבלת default_commentator):
  - חושן משפט: שפתי כהן=0, מאירת עיניים=1, באר הגולה=2.
  - יורה דעה: ש"ך=0, ט"ז=1.
  - אורח חיים: מג"א=0, ט"ז=1.
  - אבן העזר: ח"מ=0, ב"ש=1.
  לכן בחו"מ הש"ך מופיע לפני הסמ"ע גם בעיון וגם בהדפסה. זה מה שהמדווח ראה. גרסת v43 לא נבדקה, אבל הקוד עובד באותה צורה.
- ה-issue פתוח, 0 תגובות, אין PR (חיפוש 17.12).

אפשרויות:
א. תיקון נתוני הספרייה: סמ"ע לפני ש"ך בחושן משפט, לפי סדר הדפוס המקובל. זה מתקן את העיון ואת ההדפסה יחד, בלי קוד באפליקציה. המקום הוא הטבלה default_commentator במחולל הספרייה. לא נגעתי בריפו ספרייה.
ב. שינוי סדר בדיאלוג ההדפסה (גרירה ברשימת המפרשים, לאותה הדפסה בלבד, בלי שמירה). זה פיצ'ר UI ודורש החלטת עיצוב.
ג. סדר קבוע לפי בחירת המשתמש שנשמר — זו הגדרה חדשה, ולכן אסור בלי החלטת הבעלים.
לא נדחף קוד ואין ענף תיקון.
