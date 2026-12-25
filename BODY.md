## test/widgets/ (adaptive_side_pane_test), test/widgets/lists/

## מה השתנה

קובץ בדיקה אחד, `widgets/adaptive_side_pane_test.dart` (22 בדיקות נקראו; 24 בהרצה בגלל לולאה), בלי שינוי בקוד היישום (`lib/`): בדיקה אחת הוסרה כי לא בדקה דבר, שלוש הוסרו ככפילות (שתיים מהן — של בדיקות חזקות יותר ב-`design_system/responsive/panes_behavior_test.dart`), ושתיים שבדקו אותו דבר אוחדו לאחת (ההצהרה הייחודית של הישנה עברה לבדיקה המאוחדת). 17 הבדיקות האחרות נשארו כמות שהן.

נקרא במלואו ונשאר כמות שהוא גם `widgets/lists/commentators_selection_panel_category_button_test.dart` (6 בדיקות: הכפתור מוצג רק כשיש קטגוריות, שם הקטגוריה בדיאלוג, אישור שומר ומנקה את הבחירה לספר, ביטול לא שומר, הסרת קביעה קיימת). את השירות עצמו בודק `settings/services/category_commentators_service_test.dart`; כאן נבדק החיבור בפאנל.

כל גופי הבדיקות נקראו והושוו זה לזה ולבדיקות האחרות של `AdaptiveSidePane`: חמשת קבצי `test/widgets/adaptive_side_pane_*_test.dart` האחרים (סגירה באמצע גרירה, פס הגלילה של התוכן, אזור הלחיצה של הידית, פתיחה מחדש, נגישות) ו-`design_system/responsive/panes_behavior_test.dart`. מספרי השורות בטבלה הם לפי הקובץ ב-`dev`.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | c5437adeb | `widgets/adaptive_side_pane_test.dart:695` "paneContent עם ColoredBox ישיר מכיל ColoredBox בתוך FloatingPanel (רגרסיה: דריסת צבע)" | `AdaptiveSidePane._buildPaneShell` — עוטף את התוכן ב-`FloatingPanel` בצבע החלונית (`adaptive_side_pane.dart:345`); `AdaptiveSidePane` משמש 9 מסכים, למשל החלונית הצדדית של הספר (`splited_view_screen.dart`) והספרייה (`library_browser.dart`) | מצהירה רק על מה שהבדיקה עצמה בנתה: ה-`ColoredBox` האדום שהיא העבירה כתוכן נמצא בעץ, וצבעו (אדום) שונה מצבע החלונית. שום כלל של החלונית לא נבדק מעבר לכך שבמצב רחב יש `FloatingPanel` — וזה נבדק בבדיקות הצבע | `adaptive_side_pane_test.dart:601` "צבע הרקע של החלונית מגיע מ-AdaptiveSidePane ולא מ-paneContent (wide)"; `:649` "paneColor מפורש מועבר ל-FloatingPanel" | הוסרה — לא בודקת דבר (עם העזר `buildPaneWithColor`, שרק היא השתמשה בו). הוכחה: בלי `FloatingPanel` (`if (false)`) — `:601`, `:649` ושתי בדיקות השוליים נכשלות; צבע `FloatingPanel` קבוע אדום — `:601`, `:649` נכשלות |
| 2 | 6fa08399e | `widgets/adaptive_side_pane_test.dart:407` "isOpen=true מ-initState בונה את הפאנל מיידית (לא נדחה)" | `_paneEverOpened = widget.isOpen \|\| widget.maintainState` ב-`initState` (`adaptive_side_pane.dart:198`) | חלונית רחבה שפתוחה כבר בבנייה הראשונה, ובודקת שהתוכן נבנה ומוצג. בדיקת שינוי הרוחב בונה אותה חלונית באותה הגדרה ובודקת `initialBuilds > 0` מיד אחרי הבנייה, ובדיקת המחזורים לוחצת על כפתור בתוכן מיד אחרי הבנייה | `adaptive_side_pane_test.dart:504` "שינוי width לא בונה מחדש את paneContent אחרי שנפתח"; `:447` "פתיחה→סגירה→פתיחה רב-פעמית" | הוסרה — כפילות. הוכחה: `_paneEverOpened = widget.maintainState` (בלי `isOpen`) — `:504`, `:447` ועוד 11 בדיקות נכשלות |
| 3 | 0a5d3bd3e | `widgets/adaptive_side_pane_test.dart:196` "AdaptiveSidePane preserves wide pane state across close/open" | `_paneEverOpened` לא מתאפס בסגירה — התוכן נשאר בעץ עם ה-state שלו (`adaptive_side_pane.dart:219`, `:544`) | אותה חלונית רחבה עם מונה כמו בדיקת המחזורים, שבודקת שלושה מחזורי סגירה ופתיחה במקום אחד. רק בבדיקה הישנה הייתה הצהרה אחת נוספת: אחרי הפתיחה מחדש לחיצה בתוכן עדיין מקדמת את המונה | `adaptive_side_pane_test.dart:447` "פתיחה→סגירה→פתיחה רב-פעמית שומרת state ולא מאפסת את הפאנל" | אוחדה: הלחיצה אחרי הפתיחה מחדש (`count: 4`) נוספה לסוף הבדיקה המאוחדת, והבדיקה הישנה הוסרה. מוטציה: איפוס `_paneEverOpened` בסגירה — הבדיקה המאוחדת נכשלת (וגם 4 בדיקות אחרות) |
| 4 | fc80927a5 | `widgets/adaptive_side_pane_test.dart:96` "AdaptiveSidePane calls onPaneResizeEnd after dragging" | `_onDragEnd` → `onPaneResizeEnd` (`adaptive_side_pane.dart:402`); המסכים שומרים בו את רוחב החלונית אחרי גרירה | גוררת את הידית בחלונית רחבה ובודקת שה-callback נקרא ושהרוחב השתנה. הבדיקה המקבילה גוררת את אותה ידית באותו מצב ובודקת את הרוחב המדויק (558) ושה-callback נקרא פעם אחת עם הרוחב הזה. הפלטפורמה (windows כאן) משנה רק את גודל אזור הלחיצה של הידית, לא את מסלול סיום הגרירה | `design_system/responsive/panes_behavior_test.dart:126` "גרירה רחבה מדי נעצרת ברוחב שמשאיר את minMainContentWidth" | הוסרה — כפילות. הוכחה: בלי `widget.onPaneResizeEnd?.call()` ב-`_onDragEnd` — `:126` ועוד 2 בדיקות באותו קובץ נכשלות |
| 5 | fc80927a5 | `widgets/adaptive_side_pane_test.dart:146` "onLayoutModeChanged מדווח push במסך רחב ו-overlay במסך צר" | `onLayoutModeChanged` — דיווח על מעבר בין דחיקה לשכבה (`adaptive_side_pane.dart:493–499`); הקורא מעגן מחדש את הטקסט רק בדחיקה | רוחב 1200 → 500 ובדיקה שהדיווח האחרון true ואז false. הבדיקה המקבילה עוברת שלוש פעמים בין 1100 ל-700 ובודקת אחרי כל מעבר את אותו דיווח, ועוד (פתיחות, רוחב שמור) | `design_system/responsive/panes_behavior_test.dart:223` "הנעיצה, הפתיחות והרוחב השמור נשמרים בצמצום ובהרחבה" | הוסרה — כפילות. הוכחה: `usesPushLayout` בלי `hasRoomForSideBySide` — `:223` ו-7 תרחישים ב-`panes_tabs_responsive_test` נכשלים; דיווח רק בפעם הראשונה — `:223` נכשלת |

ספירה: 1 הוסרה (לא בודקת), 3 הוסרו (כפילות), 2 אוחדו ל-1; 17 נשארו בלי שינוי.

## קוד מת (לא שונה ב-PR הזה)

לא נמצא.

## בדיקות

כל קבצי הבדיקה שישירות ב-`test/widgets/` (82 קבצים), עם `--coverage`, על `dev` (6aa6162c1) ועל הענף:

| | עברו | דולגו | נכשלו |
|---|---|---|---|
| dev | 921 | 0 | 0 |
| הענף | 916 | 0 | 0 |

ההפרש (5) הוא בדיוק הבדיקות שהוסרו (כולל הישנה שאוחדה). כיסוי (`coverage/lcov.info`, השוואה לפי שורה בכל קובץ ב-`lib/`): 10367 שורות מכוסות ב-`dev`, 10363 בענף. ארבע השורות (`adaptive_side_pane.dart:496–499`, הקריאה ל-`onLayoutModeChanged`) רצו בתיקייה הזו רק בבדיקה שהוסרה בשורה 5; הן רצות ונבדקות ב-`design_system/responsive/panes_behavior_test.dart:223` (המוטציה בשורה 5 מפילה אותה).

`dart analyze` — אין בעיות. `dart format --output=none --set-exit-if-changed` — נקי. השינוי נוגע רק בקובץ תחת `test/`.

<!-- SUITE -->
