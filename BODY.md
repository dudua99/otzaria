## מה היה שבור

בחלונית הקישור הצפה שנפתחת מציטוט בגוף הספר יש כפתור "דווח על יעד הקישור" (#7631). בציטוט שנמצא בתוך טקסט של מפרש בחלונית המפרשים, החלונית נפתחה בלי הכפתור, ולכן אי אפשר היה לדווח על יעד שגוי של קישור כזה.

## הסיבה

‏76f1dab9d (תיקון #7631) חיבר את `onReportTarget` לחלונית הקישור בקורא המשולב, בצורת הדף ובהערות שברשימת המפרשים. הוא לא חיבר אותו ב-`handleAnchorPreview` של `PanelAnchorLinksMixin` (`lib/widgets/commentary/panel_anchor_links.dart`). זה הנתיב של ציטוט בתוך טקסט מפרש בחלונית המפרשים, וגם של קטע ברשימת הקישורים. שם `LinkPreviewOverlay.show` נקרא בלי `onReportTarget`.

## התיקון

- `handleAnchorPreview` מעביר `onReportTarget` דרך `ContextMenuUtils.linkTargetReportAction`, כמו בשאר המקומות.
- המקור של הקישור בדיווח הוא ספר הקטע (`anchorSourceLink`), כלומר ספר המפרש ומספר השורה בו, ולא הספר הפתוח בכרטיסייה. זה אותו ספר שמשמש כבר לדיווח על הערה באותה חלונית (`bookNotePreviewReportAction`). את ההפניה לפרק ולפסוק בספר המפרש דיאלוג הדיווח מחשב מתוכן העניינים, כמו בחלונית המפרשים של PDF.
- גודל הגופן של הדיאלוג: גודל גופן המפרשים (`CommentaryContent.fontSize`, וברשימת הקישורים `RenderSettings.fontSize`).

אין הגדרה חדשה. שני קבצים בקוד: ‏26 שורות נוספו, אף שורה לא נמחקה.

Fixes #8174

## בדיקות

- בדיקה חדשה ב-`test/widgets/commentary/panel_anchor_links_test.dart`: "דיווח על יעד הציטוט בחלונית (issue #8174)". היא בודקת שלחלונית הצפה של ציטוט בחלונית יש `onReportTarget`, ושהמקור בדיווח הוא ספר המפרש ("רש״י", קטגוריה 7, שורה 3) והיעד הוא "בראשית א, א". נוסף גם אימות לבדיקה הקיימת "תוכן מפרש מחבר ריחוף לציטוט לתצוגה מקדימה", שעוברת דרך `CommentaryContent`.
- על dev בלי התיקון: שתי הבדיקות נכשלות (`Expected: not null, Actual: <null>`). הקובץ כולו: 28 עוברות ו-2 נכשלות.
- בדיקות קשורות (כל קובץ בדיקה שמייבא את `panel_anchor_links.dart` או את `commentary_content.dart`, וגם `test/widgets/commentary/`, `test/reports/`, `test/text_book/utils/link_target_report_context_test.dart`, `test/book_common/report_menu_entry_test.dart`), עם `flutter test -j 1`:
  - בענף: 493 עוברות, 0 נכשלות, 0 דולגו.
  - ב-dev: 492 עוברות, 0 נכשלות, 0 דולגו. ההפרש הוא הבדיקה החדשה.
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים על הקבצים שנגעתי בהם. `dart tool/ui_lint_cli.dart` לא מצא הפרות חדשות, והבסיס לא השתנה.

<!-- SUITE -->

## צילומים מהאפליקציה

מבנה לינוקס של האפליקציה, רץ על Xvfb עם ספרייה v41 וממשק בעברית. בראשית א, יד, עם רמב"ן על בראשית בחלונית המפרשים. העכבר מרחף מעל הציטוט "שיר השירים א ז" שבטקסט הרמב"ן.

| לפני (dev) | אחרי |
|---|---|
| ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/8174-real/before_commentary_anchor_preview.png) | ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/8174-real/after_commentary_anchor_preview.png) |
