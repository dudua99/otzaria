## test/text_book/view

### מה השתנה
קובץ אחד: בדיקת קיצור הדיווח על טעות במפרש (issue #2678) חוזקה — 3 מקרים (R, ‏Ctrl+Shift+↑, ‏Ctrl+Shift+↓). לא הוסרה שום בדיקה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | e3e9ac40d | `test/text_book/view/commentary_right_click_selection_test.dart:499` «קיצור R / Arrow Up / Arrow Down מדווח על בחירה במפרש (issue #2678)» | `ContextMenuUtils.reportCommentaryErrorShortcut` (‏`lib/utils/ui/context_menu_utils.dart:443`) — רשימת המפרשים בספר טקסט (‏`lib/text_book/view/commentary_list_base.dart:2519`) ובחלונית המפרשים של PDF (‏`lib/pdf_book/view/pdf_commentary_panel.dart:1316`) | הבדיקה וידאה רק שהמקש לא הגיע לספר הראשי (‎`bookKeys` בלי המקש). קיצור שבולע את המקש בלי לפתוח דיווח היה עובר — שום דבר בבדיקה לא דרש שהדיווח ייפתח | `test/pdf_book/pdf_commentary_lazy_list_test.dart:490` (אותו קיצור בחלונית PDF — חוזקה באותה דרך בקטע של PDF) | חוזקה: ספק מפרש שרושם כל קריאת תוכן. בלי בחירה — אין קריאה; עם בחירה — הקיצור טוען את פסקת המפרש `מפרש בדיקה.txt:1`, הצעד הראשון של `_reportCommentaryError`. (דיאלוג הדיווח עצמו תלוי באתחול מסד הספרייה, שבסביבת הבדיקה הזו אינו מסתיים.) מוטציה: הסרת הקריאה ל-`_reportCommentaryError` ב-`context_menu_utils.dart:458-465` (התוצאה נשארת handled) — הישנה עוברת (15/15), החדשה נכשלת (3 המקרים) |

### בדיקות
- `test/text_book/view/*_test.dart` (‏109 קבצים, התיקייה של הקובץ): בבסיס (upstream/dev f742cba60) ‏1525 עברו / 0 נכשלו → בענף 1525 / 0.
- כיסוי (`--coverage` על אותם קבצים): 44413 שורות מכוסות בבסיס → 44448 בענף (‎+47 שורות, מהן 4 ב-`context_menu_utils.dart` — מסלול הדיווח רץ עכשיו עד הסוף בבדיקה). 12 שורות שכוסו בבסיס ולא בענף נמצאות בקוד רקע (`sqlite3_utils.dart`, ‏`personal_notes_bloc.dart`) שהקובץ שהשתנה אינו מריץ: כיסוי של הקובץ לבדו — 0 שורות אבדו; ההפרש משתנה מריצה לריצה.
- המוטציה הורצה ב-worktree נפרד של upstream/dev, והקוד שוחזר אחריה.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ — נקיים. רק `test/` השתנה. אף אחד מ-28 ה-PR הפתוחים לא נוגע בקובץ או ב-`context_menu_utils.dart`. תג ה-issue (#2678) נשאר בשם הבדיקה.

<!-- SUITE -->
