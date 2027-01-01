## test/workspaces/

## מה השתנה
קובץ אחד: `test/workspaces/workspaces_view_test.dart` — הוסרו שתי בדיקות כפולות (בדיקה אחת, וערך אחד מתוך טבלת בדיקות) בקבוצת "סידור שולחנות בגרירה (#8467)". שתיהן מריצות בדיוק את הקלט של בדיקה אחרת באותו קובץ, שבודקת אותו דבר ועוד. תגית #8467 נשארת בשם הקבוצה.

נבדקו במלואם הקבצים שהשתנו ב-dev (ce32edec4 → b4e720777) בתיקיות workspaces/, settings/ ו-empty_library/: 11 קבצים, 88 בדיקות חדשות או שהשתנו. 86 נשארו, 2 הוסרו — כפילות. (`tools_management_panel_test.dart` ו-`side_pane_specs_test.dart` לא נגעו — PR פתוחים משנים אותם.)

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיצה) |
|---|---|---|---|---|---|---|
| 1 | d12408f10 | `test/workspaces/workspaces_view_test.dart:1469` 'שולחן עבודה אחד: אין ידית' | `ItemsListView` (`lib/widgets/lists/items_list_view.dart:356`, שורה יחידה בלי ידית) — בשימוש רק ב-`WorkspacesView` (`workspaces_view.dart:338`, הרשימה היחידה שמעבירה `onReorder`; הסימניות וההיסטוריה משתמשות ב-`ItemsListView` בלי סידור); `WorkspacesView` נפתח מ-`title_bar_flyout_dock.dart:216` | אותו קלט (שולחן אחד) ואותה בדיקה (`expect(handle, findsNothing)`) הן שתי השורות הראשונות של הבדיקה המקבילה, שבודקת גם את הריווח של שורה יחידה | `workspaces_view_test.dart:1279` 'ידית בכל שורה, ברווח של 19 מתחת לקו של החלונית הצפה, והשורה מתחילה אחריו' | הוסרה — כפילות. מוטציה `items_list_view.dart:356` `< 2` → `< 1`: הבדיקה המקבילה נכשלת (וגם '"שולחן עבודה חדש" בקו אחד...') |
| 2 | d12408f10 | `test/workspaces/workspaces_view_test.dart:1475` 'עכבר: לחיצה ותזוזה אחרי 60 ms גוררת מהידית' (הערך 60 בטבלה `[0, 20, 60]`) | `reorderHandleHold` / `ReorderHandleRow` (`lib/widgets/lists/reorder_handle.dart`) — בשימוש ב-`ItemsListView`, כלומר ברשימת שולחנות העבודה | הבדיקה המקבילה גוררת בדיוק כך: `dragRow` = `dragFrom` עם `moveAfter` של 60 ms, גימל אל אלף, ובודקת את אותה תנועה `(ids[2], ids[0], false)` ועוד תנועה שנייה. הערכים 0 ו-20 (לפני סף ההחזקה של 50 ms) נשארים בטבלה | `workspaces_view_test.dart:1015` 'גרירת שולחן מהידית אל שורה אחרת שולחת ReorderWorkspaces' | הוסר — כפילות. מוטציה `reorder_handle.dart:12` החזקה 50 → 5000 ms: הבדיקה המקבילה נכשלת (ועוד 8 בקובץ) |

## בדיקות
- `test/workspaces` (כל התיקייה): בסיס b4e720777 — 136 עברו / 0 נכשלו / 0 דולגו; ענף — 134 / 0 / 0. ההפרש הוא בדיוק 2 הבדיקות שהוסרו.
- כיסוי (`--coverage test/workspaces`): 5,220 שורות lib מכוסות בבסיס = 5,220 בענף; אף שורה לא אבדה.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקיים.
- `git diff --stat upstream/dev...test/audit-ta8g`: רק `test/workspaces/workspaces_view_test.dart` (1+, 6−). אף PR פתוח לא משנה את הקובץ.

<!-- SUITE -->
