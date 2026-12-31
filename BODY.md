# union32 — QA: האם ה-PRs הפתוחים שלנו עובדים יחד

דוח בלבד, לא PR. האיחוד נבנה מחדש על dev ‏7c7efc06c: ‏31 PRs פתוחים של dudua99 (בלי #8436 ובלי 9 PRs של נגישות), ממוזגים לפי מספר עולה. ענף: `wip/qa-union32` @ 828face50.

## התנגשויות
| זוג | קובץ | פתרון |
|---|---|---|
| #8599 × #7417 | lib/tabs/reading_screen.dart | המינוי ל-`_tabPeek` (7417) בראש `didChangeDependencies` החדש (8599), לפני ה-return של viewId. זהה לפתרון של union32 |
| #8620 × #8510 | lib/tzurat_hadaf/view/talmud_daf_view.dart | חמשת ה-hunks של 8620 הועברו ל-`talmud_daf_pager.dart` ול-`talmud_daf_pager_context_menu.dart`. זהה לפתרון של union32 |
| #8640 × #8510 (חדש) | lib/tzurat_hadaf/view/talmud_daf_view.dart | ה-hunk של 8640 (`ColoredBox` ברקע הקורא) הועבר ל-`talmud_daf_pager.dart` — `resolve-8640-x-8510.diff` |

## בדיקות
- כל PR לבד מול dev: merge-tree נקי (31/31).
- flutter analyze על האיחוד (כולל #8630, ניקוי קוד): No issues found.
- dart format על הקבצים שנפתרו: נקי.
- חבילה מלאה על האיחוד: 42,549 עברו, 450 דולגו, 27 נכשלו. אותן 27 נכשלות גם ב-dev (הרצה כ-root, תיקיות "חסומות" כתיבות) — `union_failures.tsv`.
- הבדיקה של #7939 עוברת עכשיו (התיקון כבר בענף ה-PR, f0f7e4a3b).
- אין כישלון שנגרם מזוג PRs.
<!-- SUITE -->
