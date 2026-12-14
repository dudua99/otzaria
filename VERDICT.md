READY
QA בלתי תלוי ל-ta2-1 (notes/testaudit.md סעיף 4). ענף test/audit-plugins-services-ta2-1 @ 743be27f2, מעל upstream/dev aa2dcb38d. לא נדחפו קומיטים חדשים.
כותרת PR: בדיקות plugins/services: חיזוק בדיקות חלשות
שורת FIX-WEAK 1 (plugin_highlight_ink_test): המוטציה `if (revealed) return _hex(inkOnDarkBackground);` ב-_inkOn חזרה על עצמה. הבדיקה הישנה (upstream/dev) עברה 6/6, והחדשה נכשלה. שאר test/plugins/services לא תפס את המוטציה, כלומר הטענה "אין בדיקה מקבילה" נכונה.
שורת FIX-WEAK 2 (plugin_section_text_map_service_test): המוטציה `sourceText: ... map.renderedText` חזרה על עצמה. הבדיקה הישנה עברה 9/9, והחדשה נכשלה.
תיקון בגוף ה-PR: עמודת "בדיקה מקבילה" בשורה 2 אמרה "אין", וזה לא נכון. שתי בדיקות ב-test/plugins/bridge/plugin_bridge_adapter_test.dart נכשלות באותה מוטציה: "reader.getSectionTextMap maps the loaded section" ובדיקת "שמות הקודש… getSectionTextMap". BODY.md כאן מתוקן. החיזוק עדיין שווה, כי הוא מכסה את השירות עצמו.
עמודת "מי משתמש היום" אומתה ב-git grep: PluginHighlightRenderer משמש ב-smart_text_widget.dart וב-reader_line_spec.dart, ו-PluginSectionTextMapService משמש ב-plugin_bridge_adapter.dart.
רק test/ השתנה (2 קבצים). אף קובץ מ-testaudit-openprs.txt. לא הוסרו תגיות.
בדיקות test/plugins/services: ענף 2257 עברו / 12 דולגו / 0 נכשלו; בסיס upstream/dev 2257 / 12 / 0 (Flutter 3.50.1).
dart analyze ו-dart format על שני הקבצים: נקי. merge-tree מול upstream/dev: נקי, כי הענף כבר מעל dev.
אין שינוי חזותי, ואין צורך בבדיקה מקומית.
