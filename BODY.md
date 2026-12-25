## test/widgets/ (adaptive_side_pane_test), test/widgets/lists/

## מה השתנה

קובץ בדיקה אחד, `widgets/adaptive_side_pane_test.dart` (22 בדיקות נקראו; 24 בהרצה בגלל לולאה), בלי שינוי בקוד היישום (`lib/`): בדיקה אחת הוסרה כי לא בדקה דבר, אחת הוסרה ככפילות, ושתיים שבדקו אותו דבר אוחדו לאחת (ההצהרה הייחודית של הישנה עברה לבדיקה המאוחדת). 19 הבדיקות האחרות נשארו כמות שהן.

נקרא במלואו ונשאר כמות שהוא גם `widgets/lists/commentators_selection_panel_category_button_test.dart` (6 בדיקות: הכפתור מוצג רק כשיש קטגוריות, שם הקטגוריה בדיאלוג, אישור שומר ומנקה את הבחירה לספר, ביטול לא שומר, הסרת קביעה קיימת). את השירות עצמו בודק `settings/services/category_commentators_service_test.dart`; כאן נבדק החיבור בפאנל.

כל גופי הבדיקות נקראו והושוו זה לזה ולבדיקות האחרות של אותו קוד (`AdaptiveSidePane` נבדק רק בקובץ הזה; `chrome`/מסגרות אחרות אינן חופפות). מספרי השורות בטבלה הם לפי הקובץ ב-`dev`.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | c5437adeb | `widgets/adaptive_side_pane_test.dart:695` "paneContent עם ColoredBox ישיר מכיל ColoredBox בתוך FloatingPanel (רגרסיה: דריסת צבע)" | `AdaptiveSidePane._buildPaneShell` — עוטף את התוכן ב-`FloatingPanel` בצבע החלונית (`adaptive_side_pane.dart:345`); `AdaptiveSidePane` משמש 9 מסכים, למשל החלונית הצדדית של הספר (`splited_view_screen.dart`) והספרייה (`library_browser.dart`) | מצהירה רק על מה שהבדיקה עצמה בנתה: ה-`ColoredBox` האדום שהיא העבירה כתוכן נמצא בעץ, וצבעו (אדום) שונה מצבע החלונית. שום כלל של החלונית לא נבדק מעבר לכך שבמצב רחב יש `FloatingPanel` — וזה נבדק בבדיקות הצבע | `adaptive_side_pane_test.dart:601` "צבע הרקע של החלונית מגיע מ-AdaptiveSidePane ולא מ-paneContent (wide)"; `:649` "paneColor מפורש מועבר ל-FloatingPanel" | הוסרה — לא בודקת דבר (עם העזר `buildPaneWithColor`, שרק היא השתמשה בו). הוכחה: בלי `FloatingPanel` (`if (false)`) — `:601`, `:649` ושתי בדיקות השוליים נכשלות; צבע `FloatingPanel` קבוע אדום — `:601`, `:649` נכשלות |
| 2 | 6fa08399e | `widgets/adaptive_side_pane_test.dart:407` "isOpen=true מ-initState בונה את הפאנל מיידית (לא נדחה)" | `_paneEverOpened = widget.isOpen \|\| widget.maintainState` ב-`initState` (`adaptive_side_pane.dart:198`) | חלונית רחבה שפתוחה כבר בבנייה הראשונה, ובודקת שהתוכן נבנה ומוצג. בדיקת שינוי הרוחב בונה אותה חלונית באותה הגדרה ובודקת `initialBuilds > 0` מיד אחרי הבנייה, ובדיקת המחזורים לוחצת על כפתור בתוכן מיד אחרי הבנייה | `adaptive_side_pane_test.dart:504` "שינוי width לא בונה מחדש את paneContent אחרי שנפתח"; `:447` "פתיחה→סגירה→פתיחה רב-פעמית" | הוסרה — כפילות. הוכחה: `_paneEverOpened = widget.maintainState` (בלי `isOpen`) — `:504`, `:447` ועוד 11 בדיקות נכשלות |
| 3 | 0a5d3bd3e | `widgets/adaptive_side_pane_test.dart:196` "AdaptiveSidePane preserves wide pane state across close/open" | `_paneEverOpened` לא מתאפס בסגירה — התוכן נשאר בעץ עם ה-state שלו (`adaptive_side_pane.dart:219`, `:544`) | אותה חלונית רחבה עם מונה כמו בדיקת המחזורים, שבודקת שלושה מחזורי סגירה ופתיחה במקום אחד. רק בבדיקה הישנה הייתה הצהרה אחת נוספת: אחרי הפתיחה מחדש לחיצה בתוכן עדיין מקדמת את המונה | `adaptive_side_pane_test.dart:447` "פתיחה→סגירה→פתיחה רב-פעמית שומרת state ולא מאפסת את הפאנל" | אוחדה: הלחיצה אחרי הפתיחה מחדש (`count: 4`) נוספה לסוף הבדיקה המאוחדת, והבדיקה הישנה הוסרה. מוטציה: איפוס `_paneEverOpened` בסגירה — הבדיקה המאוחדת נכשלת (וגם 4 בדיקות אחרות) |

ספירה: 1 הוסרה (לא בודקת), 1 הוסרה (כפילות), 2 אוחדו ל-1; 19 נשארו בלי שינוי.

## קוד מת (לא שונה ב-PR הזה)

לא נמצא.

## בדיקות

כל קבצי הבדיקה שישירות ב-`test/widgets/` (82 קבצים), עם `--coverage`, על `dev` (6aa6162c1) ועל הענף:

| | עברו | דולגו | נכשלו |
|---|---|---|---|
| dev | 921 | 0 | 0 |
| הענף | 918 | 0 | 0 |

ההפרש (3) הוא בדיוק הבדיקות שהוסרו (כולל הישנה שאוחדה). כיסוי (`coverage/lcov.info`, השוואה לפי שורה בכל קובץ ב-`lib/`): 10367 שורות מכוסות ב-`dev` וגם בענף; אף שורה בקוד היישום לא איבדה כיסוי.

`dart analyze` — אין בעיות. `dart format --output=none --set-exit-if-changed` — נקי. השינוי נוגע רק בקובץ תחת `test/`.

<!-- SUITE -->
