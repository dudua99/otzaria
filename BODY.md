## test/navigation/ — בדיקות שנוספו עם מנוע החיפוש החדש (#8213)

## מה השתנה
`test/navigation/startup_auto_reindex_test.dart`: מבדיקה אחת הוסרה קריאה כפולה (9 שורות). לא הוסרה אף בדיקה ולא שונה קוד ב-lib.

מה נבדק: כל הבדיקות ש-#8213 הוסיף או שינה ב-test/navigation, test/settings ו-test/design_system (9 קבצים; ב-7 מהם השינוי הוא רק import או מחיקת stub של המנוע הקודם). ב-startup_auto_reindex_test נקראו כל 12 הבדיקות והושוו זו לזו: 11 נשארו כמו שהן, באחת הוסרה קריאה כפולה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | 596b770c0 | `test/navigation/startup_auto_reindex_test.dart:99` a recreated user index re-feeds only the user documents under manual updates — הקריאה השנייה בה | `decideStartupIndexing` (‏`lib/navigation/startup_indexing_decision.dart:36`) — נקרא מ-`main_window_screen._resolveStartupIndexing` בעליית האפליקציה | הקריאה השנייה (עדכון ידני, יש ספרים חסרים, בלי מסמכי משתמש → `checkIndexStatus`) זהה לגמרי — אותם קלטים ואותה ציפייה — לכל תוכן הבדיקה המקבילה | `test/navigation/startup_auto_reindex_test.dart:67` 'עדכון אוטומטי כבוי -> בדיקת סטטוס בלבד, גם כשיש ספרים חסרים' | הוסרה הקריאה הכפולה; הקריאה הראשונה של הבדיקה (מסמכי משתמש חסרים → `refeedUserDocuments`) נשארה. הוכחה: מוטציה `if (hasUnindexedBooks)` במקום `if (autoUpdateIndex && hasUnindexedBooks)` (‏`startup_indexing_decision.dart:52`) נתפסת בבדיקה המקבילה (ועוד שתיים) |

## בדיקות
- `test/navigation` (כל הקבצים): בסיס e34af2750 — 789 עברו / 0 דולגו / 1 נכשלה; הענף — 789 / 0 / 1 (הוסרה קריאה ולא מקרה בדיקה, לכן המספרים שווים). הכישלון זהה בשניהם: `navigation_repository_test.dart` 'מסד שאינו קריא נחשב ספרייה ריקה' — הבדיקות רצו כאן כ-root, שקורא גם קובץ בלי הרשאת קריאה. לא קשור לשינוי.
- כיסוי (`--coverage test/navigation`): ‏30,437 שורות ב-lib בבסיס ו-30,437 בענף — אף שורה לא אבדה.
- `dart analyze` — No issues found; `dart format --output=none --set-exit-if-changed` — ללא שינוי.
- `git diff --stat e34af2750...HEAD`: קובץ אחד תחת test/ ‏(−9).
- בדיקה בלתי תלויה: הקריאה שהוסרה (`requiresManualReindex: false`, `autoUpdateIndex: false`, `hasUnindexedBooks: true`, ברירות המחדל לשאר → `checkIndexStatus`) זהה בקלטים ובציפייה לבדיקה ב-:67. שתי מוטציות ב-`startup_indexing_decision.dart` נתפסות בקובץ שנשאר: `if (hasUnindexedBooks)` במקום `if (autoUpdateIndex && hasUnindexedBooks)` (שורה 52) — 3 בדיקות נכשלות, ביניהן :67; והחזרת `refeedUserDocuments` במקום `checkIndexStatus` בסוף הפונקציה — 3 בדיקות נכשלות, ביניהן :67. הספירות (789/0/1 בבסיס ובענף, אותו כישלון סביבתי של הרצה כ-root) והכיסוי (30,437 = 30,437) חזרו בדיוק.

<!-- SUITE -->
