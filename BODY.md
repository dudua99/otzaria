# union32 — האם ה-PRs הפתוחים שלנו עובדים יחד

דוח בלבד, לא PR. ענף האיחוד: `tmp/union32` (29 PRs על dev 7c7efc06c, ממוזגים לפי מספר עולה).

## התנגשויות
| זוג | קובץ | פתרון |
|---|---|---|
| #8599 × #7417 | lib/tabs/reading_screen.dart | המינוי ל-`_tabPeek` (7417) עבר לראש `didChangeDependencies` החדש (8599), לפני ה-return של viewId; בדיקת ה-Route נשארת ב-`_onRouteStatusChanged` |
| #8620 × #8510 | lib/tzurat_hadaf/view/talmud_daf_view.dart | 8510 העביר את `TalmudDafPager`; השינויים של 8620 הועברו ל-`talmud_daf_pager.dart` ו-`talmud_daf_pager_context_menu.dart` |

## PR שבור מול dev
#7939: `Screen.library` הוסר ב-dev (5acf9a271). התיקון הקטן ביותר: `Screen.settings` בבדיקה (`tmp/union32-7939` @ f0f7e4a3b).

## בדיקות
- flutter analyze על האיחוד: No issues found (אחרי התיקון של #7939).
- חבילה מלאה על האיחוד: 42,529 עברו, 450 דולגו, 29 נכשלו; 27 מהן נכשלות גם ב-dev (סביבה), 2 = #7939 ועוברות אחרי התיקון.
- אין כישלון שנגרם מזוג PRs.
<!-- SUITE -->
