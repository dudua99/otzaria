## search/ (חלונית החיפוש בצד)

## מה השתנה
אחרי מעבר הספרייה, האיתור והחיפוש לחלוניות צד נקראו שוב 28 קובצי הבדיקה של `test/search/` ששונו בו (שלושה חדשים: `search_scope_menu_test.dart`, `search_panel_surface_test.dart`, `search_panel_rows_test.dart`). השינוי נוגע בשלושה קובצי בדיקה, בלי שינוי בקוד היישום:
- 2 בדיקות חוזקו: השם שלהן הבטיח פעולה (הקלדה בשדה מספר, «החלה על כל המילים") שהבדיקה לא הפעילה כלל.
- 2 בדיקות הוסרו כי בדיקה אחרת מריצה את אותו קוד עם טענות שוות או חזקות יותר (בכל אחת הורצה מוטציה בקוד, והבדיקה המקבילה נכשלת).

באף אחת מהבדיקות שהוסרו אין תג issue.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | `a4fe7c7ba` | `test/search/search_panel_rows_test.dart:62` — «כניסה לשדה המספר בוחרת אותו, וההקלדה מחליפה אותו» | `SearchStepperRow` (`lib/search/view/search_panel_rows.dart:326`): מרווח בין המילים ומספר המילים (`search_dialog.dart:2493`, `:2593`) ומרווח מיוחד (`search_word_options.dart:318`) | השם מבטיח הקלדה, אבל הבדיקה לא הקלידה ולא קראה את הערכים שנשלחו | אין (אף בדיקה אחרת לא מקלידה בשדה הזה) | חוזקה: הקלדת 7 שולחת `[7]`, והקלדת 45 נחתכת ל-30 בשדה ובשליחה. מוטציות: הסרת `_send(value)` ב-`_onTyped` (`search_panel_rows.dart:431`) / הסרת החיתוך `_setText(value)` (`:430`) — הישנה עוברת, החדשה נכשלת |
| 2 | `99629bbbe` | `test/search/search_panel_surface_test.dart:358` — «צורות המילה: "כל המילים" ומילה אחת, עם נקודה והחלה על כולן» | `QueryWords.applyToAllWords` (`lib/search/search_query_words.dart:117`), מהכפתור «החלה על כל המילים» (`search_word_options.dart:183`), וגם מ-`openWordOptions` (`search_query_words.dart:142`) בעריכת כרטיסייה קיימת (`search_dialog.dart:567`) | השם מבטיח «החלה על כולן», אבל הבדיקה לא לחצה על הכפתור, ואף בדיקה אחרת לא לוחצת עליו | אין | חוזקה: בחלונית חדשה — הגדרה למילה השנייה (מוצגת נקודה), לחיצה על «החלה על כל המילים»: הנקודה והכפתור נעלמים, והכרטיסייה שנשלחת משתמשת בהגדרות המשותפות (`useGlobalSearchOptions`, קידומות דקדוקיות, בלי הגדרות לכל מילה). מוטציה: `applyToAllWords` בלי `useSharedOptions` (`search_query_words.dart:122`) — הישנה עוברת, החדשה נכשלת |
| 3 | `e0fabb424` | `test/search/search_dialog_scope_lazy_test.dart:411` — «בחירה של יותר משני פריטים מוצגת כמונה» | `searchScopeSummary` (`lib/search/view/search_scope_menu.dart:50`): שורת «ספרים» בחלונית (`search_dialog.dart:2432`) ותקציר הרשימה (`search_scope_menu.dart:757`, `:1287`) | עם שלוש קטגוריות שמות הפריטים לא נקראים (מעבר לשניים מוצג רק המספר), והבדיקה לא מודדת זמן או סריקה (נושא הקבוצה שבה היא יושבת); נשארת רק בדיקת "3 פריטים" — שהמקבילה בודקת עם טענות נוספות | `search_scope_menu_test.dart:223` «שורה עם כמה פריטים מסוכמת במספר» (בודקת גם שני שמות וגם «3 פריטים, ספרי יסוד») | הוסרה — כפילות. מוטציה: `count + 1` ב-`search_scope_menu.dart:78` — נכשלות `search_scope_menu_test.dart:223` ו-«שני ספרים שאחד מהם אינו בספרייה» בקובץ הזה |
| 4 | `a3a3b1920` | `test/search/search_panel_surface_test.dart:322` — «"חזור" סוגר קודם את הרשימה ורק אחר כך את החלונית» | `SidePanelsController.back` (`lib/navigation/side_panels/side_panels_controller.dart:80`) עם `contentBack` של חלונית החיפוש (`search_dialog.dart:417`) | קוראת ל-`controller.back()` ישירות; המקבילה עוברת באותו מסלול מתוך מקש החזרה האמיתי בחלון הראשי ובודקת אותו דבר: הרשימה נסגרת, החלונית נשארת, ולחיצה שנייה סוגרת | `test/navigation/side_panels/side_panel_host_test.dart:392` «מקש החזרה סוגר את רשימת הספרים של החיפוש לפני החלונית» | הוסרה — כפילות. מוטציה: `contentBack` שמחזיר תמיד `false` (`search_dialog.dart:418`) — המקבילה נכשלת |

### מה נשאר ולמה (דוגמאות)
- `search_scope_menu_test.dart` (34 בדיקות, מחליף 11 קבצים שנמחקו ב-dev) — כל בדיקה מכסה כלל אחר של הבחירה, הסינון, השמירה או המקלדת; אין חפיפה עם `search_dialog_scope_*`, שמפעילות את החלונית ולא את הרשימה.
- `search_panel_surface_test.dart` — 8 הבדיקות האחרות (שליחה, Enter, חלונית סגורה, עריכת כרטיסייה, חיפוש חדש, רשימת הבחירה, Escape) בודקות כל אחת מסלול אחר.
- `search_panel_rows_test.dart` «תפריט הבחירה ברוחב תוכנו» — בדיקת הפריסה היחידה של השורה.

## בדיקות
- `test/search/`, Flutter 3.50.1 על Linux, בסיס upstream/dev ‏`6e2933a3e` מול הענף:
  - בסיס: 1783 עברו, 5 דולגו, 2 נכשלו.
  - ענף: 1781 עברו, 5 דולגו, 2 נכשלו.
  - ההפרש (‎-2): שתי הבדיקות שהוסרו. שני הכשלים זהים בשני הצדדים (`seforim/library_index_life_test.dart`, שני מקרים שמסירים הרשאות מתיקייה — כשההרצה היא כ-root הם לא נכשלים כמצופה).
- כיסוי (`--coverage` על `test/search/`, בבדיקה חוזרת): 31355 ← 31359 שורות. החיזוקים הוסיפו 12 שורות (`search_panel_rows.dart` ‏406–431, `search_word_options.dart:183`). ירדו 8: חמש הן `back`/`contentBack` (`side_panels_controller.dart` ‏79–81, `search_dialog.dart` ‏418–419) — מכוסות ונבדקות ב-`test/navigation/side_panels/side_panel_host_test.dart:392`, מחוץ ל-`test/search/`; שלוש תלויות תזמון (`print_preview_controller.dart` ‏130–131, `seforim_backend.dart:1576`) ואינן קשורות לבדיקות שהוסרו.
- כל המוטציות בטבלה הורצו בעותק נפרד של הקוד.
- `dart analyze` ו-`dart format --output=none --set-exit-if-changed` על שלושת הקבצים: נקי.
- `git diff --stat upstream/dev...HEAD`: רק שלושת קובצי הבדיקה (38 שורות נוספו, 43 הוסרו); אף אחד מ-79 ה-PR הפתוחים (28.12) לא נוגע בהם.

<!-- SUITE -->
