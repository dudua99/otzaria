## test/settings, test/app_scope, test/navigation

### מה השתנה
קובץ אחד: `test/settings/dialogs/books_list_dialog_test.dart` — בדיקה אחת הוסרה כי היא בודקת רק את מה שהיא עצמה קבעה.

נקראו במלואן כל הבדיקות ב-3 קבצים (‏כ-30 מקרים): `settings/dialogs/books_list_dialog_test`, `app_scope/app_scope_settings_sync_test`, `navigation/reading_tab_strip_thumbnail_test`. כל השאר נשארו כמו שהם.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת דבר כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | af1e2b5d4 | `books_list_dialog_test.dart:134` «גלילה דרך ה-controller המשותף מזיזה את הרשימה» | רשימת הספרים בדיאלוג "רשימת הספרים" (`lib/settings/dialogs/books_list_dialog.dart:185-192`, ‏`_scrollController`), נפתח מ-`system_settings_tab.dart:558` | קוראת ל-`controller.jumpTo(200)` ובודקת ש-`controller.offset` הוא 200 — כלומר את מה שהיא עצמה קבעה (התנהגות `ScrollController` של Flutter), לא קוד של הדיאלוג. | «פס הגלילה וה-ListView חולקים אותו ScrollController» (:117), «סינון אחרי קפיצה לסוף…» (:94), «קפיצה לסוף הרשימה…» (#3022) | הוסרה. מוטציה: `ListView` בלי ה-controller המשותף (:192, ‏`controller: null`) — 11 בדיקות שנשארו נכשלות; `ListView` עם controller משלו — «פס הגלילה וה-ListView חולקים…» ועוד 4 נכשלות. |

### בדיקות
- `test/settings/dialogs` (‏14 קבצים): בסיס (upstream/dev f742cba60) ‏199 עברו / 0 נכשלו / 0 דולגו ← ענף 198 / 0 / 0 (‏-1 = הבדיקה שהוסרה).
- כיסוי (`--coverage test/settings/dialogs`): 10173 שורות מכוסות בבסיס, 10175 בענף; 0 שורות אבדו.
- המוטציות הורצו ב-worktree נפרד של upstream/dev והקוד שוחזר.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ — נקיים. רק קבצים תחת `test/` השתנו; אף אחד מ-28 ה-PR הפתוחים לא נוגע בקובץ.

<!-- SUITE -->
