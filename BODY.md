## מה היה שבור

בחלונית הקישור הצפה שנפתחת מציטוט בגוף הספר יש כפתור "דווח על יעד הקישור" (#7631). בציטוט שנמצא בתוך טקסט של מפרש בחלונית המפרשים, החלונית נפתחה בלי הכפתור, ולכן אי אפשר היה לדווח על יעד שגוי של קישור כזה.

## הסיבה

‏76f1dab9d (תיקון #7631) חיבר את `onReportTarget` לחלונית הקישור בקורא המשולב, בצורת הדף ובהערות שברשימת המפרשים. הוא לא חיבר אותו ב-`handleAnchorPreview` של `PanelAnchorLinksMixin` (`lib/widgets/commentary/panel_anchor_links.dart`). זה הנתיב של ציטוט בתוך טקסט מפרש בחלונית המפרשים, וגם של קטע ברשימת הקישורים. שם `LinkPreviewOverlay.show` נקרא בלי `onReportTarget`.

## התיקון

- `handleAnchorPreview` מעביר `onReportTarget` דרך `ContextMenuUtils.linkTargetReportAction`, כמו בשאר המקומות.
- המקור של הקישור בדיווח הוא ספר הקטע (`anchorSourceLink`), כלומר ספר המפרש ומספר השורה בו, ולא הספר הפתוח בכרטיסייה. זה אותו ספר שמשמש כבר לדיווח על הערה באותה חלונית (`bookNotePreviewReportAction`). את ההפניה לפרק ולפסוק בספר המפרש דיאלוג הדיווח מחשב מתוכן העניינים, כמו בחלונית המפרשים של PDF.
- גודל הגופן של הדיאלוג: גודל גופן המפרשים (`CommentaryContent.fontSize`, וברשימת הקישורים `RenderSettings.fontSize`).

- הייבוא של `LinkTargetReportContext` ב-`panel_anchor_links.dart` עובר דרך `text_book/utils/link_target_report.dart`, שמייצא אותו מחדש. רכיב משותף ב-`lib/widgets` לא מייבא את `lib/models` (כלל UIL-024 של `ui_lint`).

אין הגדרה חדשה. שני קבצים בקוד: ‏26 שורות נוספו, אף שורה לא נמחקה.

Fixes #8174

## בדיקות

- בדיקה חדשה ב-`test/widgets/commentary/panel_anchor_links_test.dart`: "דיווח על יעד הציטוט בחלונית (issue #8174)". היא בודקת שלחלונית הצפה של ציטוט בחלונית יש `onReportTarget`, ושהמקור בדיווח הוא ספר המפרש ("רש״י", קטגוריה 7, שורה 3) והיעד הוא "בראשית א, א". נוסף גם אימות לבדיקה הקיימת "תוכן מפרש מחבר ריחוף לציטוט לתצוגה מקדימה", שעוברת דרך `CommentaryContent`.
- על dev בלי התיקון: שתי הבדיקות נכשלות (`Expected: not null, Actual: <null>`). הקובץ כולו: 28 עוברות ו-2 נכשלות.
- בדיקות קשורות (כל 45 קובצי הבדיקה שמייבאים את `panel_anchor_links.dart`, `commentary_content.dart`, `link_preview_overlay.dart`, `link_context_menu_entry.dart` או `context_menu_utils.dart`, או שמשתמשים ב-`PanelAnchoredText`/`CommentaryContent`), עם `flutter test -j 1`:
  - בענף: 811 עוברות, 0 נכשלות, 0 דולגו.
  - ב-dev: 810 עוברות, 0 נכשלות, 0 דולגו. ההפרש הוא הבדיקה החדשה.
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים על הקבצים שנגעתי בהם. `dart tool/ui_lint_cli.dart --check` תקין (0 חדשות), ו-`baseline.json` לא השתנה. בדיקות העיצוב של CI (`dart test` על ui_lint, ci_enforcement_catalog, agent_docs_paths, import_cycles ועוד): ‏178 עוברות.

<!-- SUITE -->

## צילומים מהאפליקציה

מבנה לינוקס של האפליקציה, רץ על Xvfb עם ספרייה v41 וממשק בעברית. בראשית א, יד, עם רמב"ן על בראשית בחלונית המפרשים. העכבר מרחף מעל הציטוט "שיר השירים א ז" שבטקסט הרמב"ן.

| לפני (dev) | אחרי |
|---|---|
| ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/43adf891e1eaedeb9d4cefcf12bef029939a40d3/before_commentary_anchor_preview.png) | ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/43adf891e1eaedeb9d4cefcf12bef029939a40d3/after_commentary_anchor_preview.png) |
