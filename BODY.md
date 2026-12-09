## מה היה

במסך ההגדרות (מערכת ← מתקדם) הייתה ההגדרה "שחזר את כל החלונות בהפעלה", כבויה כברירת מחדל. כשהיא כבויה, הכרטיסיות של כל החלונות הנוספים התמזגו בהפעלה הבאה לחלון הראשי, ורק הוא נפתח.

לפי החלטת המתחזקים בדיון ב-#5853 (Y-PLONI: "ברור שכלל החלונות צריכים להפתח!!! ולא רק הראשי!!!", "יש להסיר את ההגדרה"; ב-8.12 ביקש PR עם הסרת ההגדרה) — ההגדרה מוסרת, וכל החלונות נפתחים מחדש תמיד.

## מקור

ההגדרה נוספה ב-4abbeb9bb ("ריבוי חלונות: חלון הוא חלון — שלבים 2–4"). `initHive` ב-`lib/main.dart` בחר לפיה בין `compactWindowSessions` (כל סשן נשאר לחלון משלו) לבין `adoptOrphanWindowSessions` (מיזוג לראשי).

## התיקון

- ההחלטה בהפעלה עברה ל-`TabsRepository.prepareStartupWindowSessions`: כשאפשר לפתוח חלונות נוספים (ריבוי תצוגות) — תמיד `compactWindowSessions`, וכל חלון שמור נפתח שוב במקומו; בחלון יחיד (macOS בלי handshake) — הסשנים מתמזגים לראשי כמו קודם.
- הוסרו: השורה במסך ההגדרות ורשומת החיפוש שלה, השדה `restoreAllWindows` ב-`SettingsState`, האירוע `UpdateRestoreAllWindows`, המפתח `key-restore-all-windows` ב-`SettingsRepository` (כולל `allKeys`), ושלוש מחרוזות התרגום.
- ערך שנשמר אצל משתמשים מגרסה קודמת פשוט אינו נקרא עוד — בלי הגירה ובלי קריסה (כמו ההסרה של מפתחות יומן Google היתומים).
- `docs/multi-window.md` עודכן.

לא נוספה שום הגדרה אחרת (גם לא "התחל במסך הבית" — לפי ההחלטה בדיון).

Closes #5853

## בדיקות

- `test/tabs/window_session_test.dart` — שתי בדיקות חדשות: בהפעלה עם 3 חלונות שמורים ובלי הגדרה כל המשבצות נשמרות לשחזור (`[2, 3, 4]`); בלי אפשרות לחלונות נוספים — מאומצים לראשי.
- `test/settings/engine/restore_all_windows_setting_removed_test.dart` — חדש: ההגדרות לא טוענות עוד את `restoreAllWindows`, גם כשערך ישן שמור.
- `settings_bloc_external_changes_test.dart` — הוסרו הבדיקות של ההגדרה שהוסרה.
- על upstream/dev הבדיקות החדשות נכשלות (בדיקת ההגדרות: 2 כשלונות; בדיקת הסשנים: המתודה לא קיימת).

`flutter test -j 1 test/settings test/tabs test/core/windowing test/navigation` (וגם `flutter_markdown_plus_compatibility_test`, שמייבא את מסך ההגדרות):
- ענף: 3504 עברו, 4 דולגו, 3 נכשלו
- בסיס (upstream/dev 34fbed7eb, הבסיס של הענף): 3500 עברו, 4 דולגו, 3 נכשלו, אותם שלושה כשלים
- הכשלים המשותפים (`personal_books_import_service_test`, תיקייה ללא הרשאת כתיבה; `orphan_library_service_test`; `navigation_repository_test`, מסד שאינו קריא) נובעים מכך שהבדיקות רצו כ-root, וקיימים גם בבסיס.

`dart analyze lib test` — נקי. `dart format` — נקי. `dart tool/ui_lint_cli.dart` — אין הפרות חדשות.

<!-- SUITE -->

## צילומים מהאפליקציה

<!-- REAL SHOTS NEEDED (Windows): מסך ההגדרות ← מערכת ← כרטיס "מתקדם", לפני (עם השורה "שחזר את כל החלונות בהפעלה") ואחרי (בלעדיה). ב-Linux תחת flutter test -d linux השורה מוסתרת גם לפני השינוי (RunnerWindowChannel.canOpenWindows=false), ולכן אי אפשר לצלם שם את ההבדל. -->
