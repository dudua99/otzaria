## מה השתנה

בקובץ `test/core/window_persistence_test.dart` חוזקה בדיקה אחת שטענה רק `isNotEmpty` (קומיט אחד: 3f0030af0). לא הוסרה אף בדיקה. נקראו במלואם `window_persistence_test.dart` ו-`window_persistence_metadata_test.dart` והושוו זה לזה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 3f0030af0 | `window_persistence_test.dart:140` "חלון מוסתר (עלייה רגילה) — הגבולות מוחלים" | `WindowPersistence.applyRestoredBounds` — נקרא בכל עלייה של האפליקציה (`main.dart`) | `expect(window.calls, isNotEmpty)`: בבדיקה אין גבולות שמורים, ולכן הקוד אמור לקרוא ל-`setSize` ואז ל-`center`; כל קריאה כלשהי הספיקה לעבור, גם בלי ריכוז | אין בדיקה אחרת למסלול "בלי גבולות שמורים"; מסלולי הגבולות השמורים נבדקים בקבוצה "שחזור בתוך שטח העבודה (#2457)" | חוזקה: `expect(window.calls, ['setSize', 'center'])`; השם תוקן לתאר את המסלול. מוטציה: הסרת `await _window.center()` — הבדיקה הישנה עוברת, החדשה נכשלת |

## קוד מת (לא שונה ב-PR הזה)

אין.

## בדיקות

`window_persistence_test.dart` + `window_persistence_metadata_test.dart`: לפני (`dev`) 41 עברו, אחרי 41 עברו (0 נכשלו, 0 דולגו) — מספר הבדיקות לא השתנה. `dart analyze` ו-`dart format --set-exit-if-changed` נקיים. ההפרש מול `dev` כולל רק קובץ אחד תחת `test/`; אין שינוי בכיסוי כי לא הוסרה אף בדיקה.

בדיקה בלתי תלויה: הוסרה השורה `await _window.center();` מהמסלול "אין גבולות שמורים" ב-`applyRestoredBounds` (בעותק נפרד של `dev`). הבדיקה הישנה עברה (35/35 בקובץ), והבדיקה החדשה נכשלה (`Expected: ['setSize', 'center']`, `Actual: ['setSize']`). הבדיקה החדשה עוברת גם כשהיא רצה לבדה. היא משתמשת במופע `WindowPersistence.current`, ושום בדיקה בקובץ לא קוראת עליו ל-`restoreIfAny`, ולכן תמיד אין בו גבולות שמורים, בלי תלות בסדר הריצה. אף PR פתוח לא נוגע בקובץ, והמיזוג מול `dev` נקי.

<!-- SUITE -->
