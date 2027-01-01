# union33 — האם ה-PRs הפתוחים שלנו עובדים יחד

דוח בלבד, לא PR. האיחוד נבנה על dev ‏0cb9cc1b4: ‏31 PRs פתוחים של dudua99 (הרשימה המלאה ב-open_prs.tsv; בלי 8436 8576 8595 8597 8598 8601 8603 8620), ממוזגים לפי מספר עולה. ענף: `wip/qa-union33` @ e57065cf0.

## התנגשויות
| זוג | קובץ | פתרון |
|---|---|---|
| #8640 × #8510 | lib/tzurat_hadaf/view/talmud_daf_view.dart | ה-hunk (`ColoredBox` ברקע הקורא, #8608) הוחל על `talmud_daf_pager.dart` — `resolve-8640-x-8510.diff` |
| #8649 × #8510 | lib/tzurat_hadaf/view/talmud_daf_view.dart | ארבעת ה-hunks (`completeReportSources`, `requireComplete`) הוחלו על `talmud_daf_pager.dart` — `resolve-8649-x-8510.diff` |
| #8661 × #8510 | lib/tzurat_hadaf/view/talmud_daf_view.dart | שני ה-hunks (`hasDafPages`, צעד בתצוגת ספר) הוחלו על `talmud_daf_pager.dart` — `resolve-8661-x-8510.diff` |
| #8510 × dev (חדש: #8640 מוזג ב-4d24c00e3) | lib/tzurat_hadaf/view/talmud_daf_view.dart | הגרסה של 8510 + ה-hunk של 8640 ב-`talmud_daf_pager.dart` — `resolve-8510-x-dev-after-8640.diff` |

כל ה-hunks הוחלו ב-`git apply` נקי: הקוד עבר ב-8510 כמות שהוא, ולכן ההקשר זהה.

## בדיקות
- כל PR לבד מול dev: merge-tree נקי (31/31); מול dev החדש 4d24c00e3 רק #8510 מתנגש.
- flutter analyze על האיחוד: No issues found.
- dart format על הקבצים שנפתרו: נקי.
- חבילה מלאה על האיחוד (‎-j 2): ‏42,563 עברו, 452 דולגו, 27 נכשלו. אותם 27 בדיוק נכשלים גם ב-dev (הרצה כ-root) — `union_failures.tsv`.
- הבדיקות של ה-PRs שנפתרו (talmud_daf_view_test, daf_report_target_test, daf_selection_*_test, text_book_toolbar_overflow_test) עוברות באיחוד.
- אין כישלון שנגרם מזוג PRs.

## סדר מיזוג
#8510 צריך rebase על dev (הקובץ מצורף). ‏#8649 ו-#8661 — מי שמתמזג אחרי 8510 מעביר את ה-hunk ל-`talmud_daf_pager.dart` לפי הקובץ שלו.

הערה לסביבה: ההרצה דרשה `apt-get install libgtk-3-dev pkg-config clang cmake ninja-build` (בניית native של super_native_extensions).
