## מה נבדק
תיקיית `test/plugins/services/` (חלקית: סריקה אוטומטית של בדיקות בלי assertion, כפילויות בשם/גוף, ו-`isNotNull`/`findsWidgets` בלבד), 2 בדיקות חוזקו, 0 הוסרו. שאר הבדיקות שנבדקו נמצאו תקינות (KEEP).

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 752624726 | test/plugins/services/plugin_highlight_ink_test.dart:~144, "הדגשה חשופה (רקע אטום) מקבלת אותיות קריאות גם במסגרת" | PluginHighlightRenderer._inkOn — בשימוש ב-smart_text_widget.dart ו-reader_line_spec.dart | `expect(_color(style), isNotNull)` — רק קיום צבע, לא קריאות | אין (הבדיקות האחרות לא מכסות revealed) | חיזוק: ניגודיות >= 4.5 מול #FFEB3B. מוטציה: `if (revealed) return _hex(inkOnDarkBackground)` — הישנה עוברת, החדשה נכשלת |
| 2 | 743be27f2 | test/plugins/services/plugin_section_text_map_service_test.dart:~35, "returns only the requested layer and optional source map" | PluginSectionTextMapService.build — plugin_bridge_adapter.dart | `expect(result['sourceText'], isNotNull)` | חלקית: ב-test/plugins/bridge/plugin_bridge_adapter_test.dart שתי בדיקות ("reader.getSectionTextMap maps the loaded section" ו"שמות הקודש… getSectionTextMap") נכשלות באותה מוטציה דרך הגשר. החיזוק כאן משאיר את הכיסוי גם ברמת השירות עצמו | חיזוק: שווה ל-map.sourceText. מוטציה: `sourceText: ... map.renderedText` — הישנה עוברת, החדשה נכשלת |

## בדיקות
- test/plugins/services: ענף 2257 עברו / 12 דולגו / 0 נכשלו; בסיס (upstream/dev aa2dcb38d) 2257 / 12 / 0 (נבדק שוב ב-QA בלתי תלוי). אין הסרות, ההפרש הוא רק חיזוק assertions.
- מוטציות: בשתי השורות הבדיקה הישנה עוברת והחדשה נכשלת (אומת ב-QA).
- כיסוי: לא רלוונטי, לא הוסרה אף בדיקה.
- dart analyze ו-dart format על הקבצים: נקי. ההפרש מול upstream/dev הוא קבצי test/ בלבד.

<!-- SUITE -->
