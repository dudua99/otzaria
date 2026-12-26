## test/utils

### מה השתנה
קובץ אחד: `test/utils/copy_direct_link_test.dart` — בדיקה אחת חוזקה (נבדק הקישור המלא במקום רק תחילתו). לא הוסרה אף בדיקה.

נקראו במלואן כל הבדיקות ב-8 קבצים (‏כ-75 מקרים): `copy_direct_link_test`, `external_action_dispatcher_test`, `file/docx_golden_test`, `file/html_book_end_to_end_test`, `file_hidden_utils_test`, `link_target_selection_test`, `text/find_ref_text_matching_test`, `ui/commentary_pane_policy_test`. כל השאר נשארו כמו שהם.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | 5a99b12ae | `copy_direct_link_test.dart:170` «מחזיר קישור עם קידוד URL לטקסט עם רווחים» | `buildTextMarkLink` (‏`lib/utils/book_link_builder.dart:78`) — "העתק קישור להדגשת טקסט" (`text_book_screen.dart:3499`, `direct_link_menu_entries.dart:58`) | השם מבטיח קידוד של רווח, אבל הבדיקה בדקה רק `isNotNull` ואת תחילת הקישור (עד `m=`). קישור עם רווח גולמי נקטע כשמדביקים אותו בצ'אט או במייל — ואף בדיקה בקובץ לא תופסת זאת. | «מחזיר קישור עם קידוד URL לטקסט עברי» (:164) — מילה אחת, בלי רווח | חוזקה: נבדק הקישור המלא, עם `%20` בין המילים. מוטציה: `book_link_builder.dart:87` משאיר רווחים גולמיים (`replaceAll('%20', ' ')`) — הקובץ הישן עובר כולו, החדשה נכשלת. |

### בדיקות
- `test/utils/*_test.dart` (‏57 קבצים בתיקייה): בסיס (upstream/dev f742cba60) ‏975 עברו / 0 נכשלו / 2 דולגו = ענף 975 / 0 / 2 (חיזוק בלבד).
- כיסוי (`--coverage` על אותם קבצים): 6650 שורות מכוסות בבסיס ו-6650 בענף; 0 שורות אבדו.
- המוטציה הורצה ב-worktree נפרד של upstream/dev והקוד שוחזר.
- בדיקה בלתי תלויה: המוטציה חוזרה (רווח גולמי במקום `%20`) וגם גרסה שמחליפה רווח ב-`+` — בשתיהן הקובץ הישן עובר כולו והבדיקה החדשה נכשלת.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ — נקיים. רק קבצים תחת `test/` השתנו; אף אחד מ-28 ה-PR הפתוחים לא נוגע בקובץ.

<!-- SUITE -->
