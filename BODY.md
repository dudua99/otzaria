## test/tools/

## מה השתנה
קובץ אחד: `test/tools/tool_tile_metrics_test.dart` — הוסרה בדיקה אחת, כפולה. מה שהיא בודקת כבר נקבע כולו בבדיקה אחרת באותו קובץ.

נבדקו במלואם קובצי הבדיקות של הכלים, התוספים וה-utils שהשתנו או נוספו ב-dev (b4e720777 → 8bd2d6a12): 16 קבצים (text_book ×6, plugins/view ×2, tools ×7, utils ×1), 34 בדיקות חדשות או שהשתנו. 33 נשארו, אחת הוסרה — כפילות. (`tools_launcher_panel_test.dart` ו-`plugin_bridge_reader_tools_api_test.dart` לא נגעו — PR פתוחים משנים אותם.)

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 35a311017 | `test/tools/tool_tile_metrics_test.dart:8` 'הלוח המלא של תשעה כלים מסודר 3×3' | `ToolTileMetrics.columnsFor` / `balancedColumnsFor` (`lib/tools/view/tool_tile_metrics.dart:30,41`) — בשימוש בלוח הכלים: `tools_launcher_panel.dart:1358,1433` (מספר העמודות של הלוח), ו-`toolGridColumns` (`:184`) | שתי השורות שלה: `balancedColumnsFor(408, 9) == 3` הוא הערך התשיעי ברשימה המדויקת של הבדיקה המקבילה (כלים 1–9 ברוחב 408 → `[3, 3, 3, 4, 3, 3, 4, 4, 3]`); ו-`columnsFor(408) == 4` נקבע כבר מאותה רשימה — עם 5 עמודות כלי אחד היה מקבל 4 ולא 3, ועם 3 עמודות ארבעה כלים היו מקבלים 2 ולא 4 | `tool_tile_metrics_test.dart:13` 'עמודה יורדת רק כשהשורה האחרונה מתמלאת יותר' | הוסרה — כפילות. מוטציות ב-`tool_tile_metrics.dart`: `columnsFor` ‏+1 (שורה 36), `columnsFor` ‏−1, ו-`balancedColumnsFor` שמחזיר תמיד `columns` (בלי איזון) — בכל אחת הבדיקה המקבילה נכשלת |

## בדיקות
- 29 קובצי הבדיקות ברמה העליונה של `test/tools`: בסיס 8bd2d6a12 — 461 עברו / 0 נכשלו / 6 דולגו; ענף — 460 / 0 / 6. ההפרש הוא בדיוק הבדיקה שהוסרה.
- כיסוי (`--coverage` על אותם 29 קבצים): 10,139 שורות lib מכוסות בבסיס = 10,139 בענף; `tool_tile_metrics.dart` ‏47 = 47. אף שורה לא אבדה.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקיים.
- `git diff --stat upstream/dev...test/audit-ta4h`: רק `test/tools/tool_tile_metrics_test.dart` (5−). אף PR פתוח לא משנה את הקובץ.

<!-- SUITE -->
