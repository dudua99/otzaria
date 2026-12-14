## מה נבדק
`test/tools/tikkun_korim/engine/` — נבדקו שלושה קבצים (engine_behavior_test, special_tail_line_test, width_paginator_test): הסרת בדיקה שלא בודקת 1, איחוד 3→1, השאר KEEP (width_paginator: ה-print לצד expect אמיתי — נשאר).

| # | קומיט | בדיקה | הקוד הנבדק — מי משתמש בו היום | למה מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | 3e394230e | engine_behavior_test.dart:174 "אף שורה מיושרת אינה נותרת ריקה למחצה" | `TikkunEngineImpl`/`LineLayout` — lib/tools/tikkun_korim (engine, view; ~30 שימושים ב-line_paginator) | הלולאה רק `print('GAP …')` כשהרווח > 1.5 — אין expect, עוברת תמיד | reader_gap_spacing_test.dart:121 (ממוצע הרווחים); engine_behavior_test.dart 'אף שורה רגילה אינה חורגת מרוחב השורה' | הסרה |
| 2 | 16c014e66 | special_tail_line_test.dart:41,46,51 (שלוש בדיקות על שורת הסיום של ההפטרה) | כנ"ל | אותו setUpAll ואותה שורה; 'לא empty' נגזר מ-layout==shiraZigzag ו-isNotNull מ-`manualCells!` | זו בזו | איחוד לבדיקה אחת; כל ההצהרות נשמרו |

## בדיקות
- `test/tools/tikkun_korim/engine`: בסיס 225 עברו; ענף 222 עברו; 0 נכשלו (הפרש 3 = 1 הסרה + 2 מאיחוד).
- כיסוי (lcov): אף שורה לא איבדה כיסוי.
- analyze נקי על שני הקבצים; שינוי ב-test/ בלבד.

<!-- SUITE -->
