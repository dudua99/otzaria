## מה השתנה

בקובץ `test/core/windowing/multiview/in_process_tab_drop_test.dart` הוסרו שלוש בדיקות שכפלו בדיקות אחרות (קומיט אחד: 38b3af762). נקראו במלואם כל 19 קבצי הבדיקה שבתיקייה, ובנוסף `cross_window_tab_drag_test.dart` שבתיקייה שמעליה, שבודק את אותו קוד. שאר הבדיקות נשארו.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | 38b3af762 | `in_process_tab_drop_test.dart:862` "גרירה למערכת: סמן שנכלא בקצה אזור העבודה מעל שולחן העבודה — מבוטלת" | `CrossWindowTabDrag._handOffToSystem` (תנאי `atTaskbarEdge && moveLoop`) — הקוד היחיד שמטפל בגרירה למערכת, נקרא מ-`cross_window_tab_drag.dart` | אותו קלט (יעד שאינו חלון אוצריא, סמן נכלא בקצה) ואותן טענות — רק חלשה יותר: לא בודקת את ביטול הגרירה של Flutter ואת `endTabDrag` | `in_process_tab_drop_test.dart:945` "גרירה למערכת שנכלאה בקצה אזור העבודה מבוטלת"; `cross_window_tab_drag_test.dart:493` "כליאה בקצה בלולאת ההזזה עדיין מבטלת" | הוסרה — כפילות. הוכחה: `(atTaskbarEdge && moveLoop)` מוחלף ב-`false` — שתי הבדיקות האחרות נכשלות |
| 2 | 38b3af762 | `in_process_tab_drop_test.dart:977` "גרירה למערכת שהוצמדה בקצה אזור העבודה נפתחת" | אותו קוד, תנאי `if (!outcome.snapped)` | זהה לבדיקה שלפניה (`:892`): אותו קלט פרט ל-hwnd שאינו רשום, ושתי אותן טענות (נפתח חלון אחד, הלשונית הוסרה) | `in_process_tab_drop_test.dart:892` "גרירה למערכת שהוצמדה (Snap) אינה מבוטלת בקצה אזור העבודה"; `cross_window_tab_drag_test.dart:394` | הוסרה — כפילות. הוכחה: `if (!outcome.snapped)` הופך ל-`if (true)` — הבדיקה שנשארה ועוד בדיקה אחת נכשלות |
| 3 | 38b3af762 | `in_process_tab_drop_test.dart:1003` "שחרור על שולחן העבודה מחוץ לאזור העבודה מבוטל" | `CrossWindowTabDrag.handleDroppedOutside` + `_outsideWorkArea` | זהה ל-`:553` "שחרור מחוץ לאזור העבודה (שורת משימות) מבוטל": שתיהן עם `inWorkArea=false` ובלי משבצת, ואותן שלוש טענות | `in_process_tab_drop_test.dart:553`; `:798` (אותו תנאי במסלול המסירה למערכת) | הוסרה — כפילות. הוכחה: `_outsideWorkArea` מחזיר תמיד `false` — הבדיקה שנשארה ובדיקה נוספת נכשלות |

## קוד מת (לא שונה ב-PR הזה)

אין.

## בדיקות

כל 19 קבצי `test/core/windowing/multiview/*_test.dart`:

| | עברו | נכשלו |
|---|---|---|
| לפני (`dev`) | 189 | 0 |
| אחרי (הענף) | 186 | 0 |

ההפרש — שלוש הבדיקות שהוסרו. כיסוי (`--coverage` לפני ואחרי): אף שורה ב-1758 קבצי `lib/` לא איבדה כיסוי. `dart analyze` ו-`dart format --set-exit-if-changed` נקיים. ההפרש מול `dev` כולל רק קובץ אחד תחת `test/`.

<!-- SUITE -->
