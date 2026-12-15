## מה השתנה

קובץ אחד: `test/plugins/bridge/plugin_search_api_test.dart` — 17 הצהרות דחייה חוזקו, 3 בדיקות חוזקו ובדיקה כפולה אחת אוחדה לבדיקה המתויגת. בלי שינוי ב-`lib/`. נקראו במלואם כל 31 קובצי התיקייה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה כיום מיותרת / לא בודקת | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 2c7892294 | 17 מקומות בקובץ (למשל `:155` offset שלילי, `:251` limit שברי/NaN, `:264` distance שלילי, `:275` distance גדול, `:285` wordMatchCount ללא atLeast, `:566`, `:658`, `:682`, `:709`, `:732`, `:800`) — `throwsA(isA<Exception>())` | `PluginSearchRequest.fromArgs` (קורא `plugin_bridge_adapter.dart:3222`), `PluginSearchApi.resolveFacets` (`plugin_bridge_adapter.dart:3225`, `plugin_semantic_api.dart:369`), `PluginOpenSearchTabSettings.parse` (`plugin_bridge_adapter.dart:3651`) | כל חריגה מספקת, גם אם הדחייה נעשתה מסיבה אחרת (בלולאות כל קלט יכול להיכשל מסיבה שונה); בדיקות סמוכות כבר דורשות `error.invalid_params` | הבדיקות החזקות באותו קובץ (למשל `:133`, `:199`, `:318`) | הוחלף ב-matcher משותף שדורש `error.invalid_params`. מוטציה: בדיקות הטווח של limit/distance זורקות `Exception('x')` — הישנות עוברות, ארבע בדיקות חדשות נכשלות |
| 2 | 9806db724 | `:622` ספר מתורגם ל-facet של הספר; `:773` היקף עובר באותו תרגום של search.query | `PluginSearchApi.resolveFacets` | `startsWith('/תנך/תורה/')` — הערך המדויק ידוע | `:632` (bookUid לבדו) כבר משווה לערך המדויק | הושוו ל-`FacetHelper.buildBookFacet('/תנך/תורה', book)`. מוטציה: נוסף `<נתיב>/wrong` במקום מפתח הספר — הישנות עוברות, החדשות נכשלות |
| 3 | e9f19c08a | `:910` ספר שלא זוהה נופל ל-type לפי isPdf ו-id ריק | `PluginSearchApi.resultToJson` (קורא יחיד `plugin_bridge_adapter.dart:3332`) | שם הבדיקה מבטיח נפילה "לפי isPdf", אך הקלט היחיד הוא `isPdf: false` | אין (`:917` מכסה רק אחים מאוחדים שזוהו) | נבדקים `false→text` ו-`true→pdf`. מוטציה: `type` קבוע `'text'` — הישנה עוברת, החדשה נכשלת |
| 4 | 806574788 | `:1043` שדות התוצאה עצמם נשמרים גם כשהזהות נדחתה | `PluginSearchApi.resultToJson` | אותה קריאה `resultToJson(buildResult(), TextBook(id: 7, …))` ואותן הצהרות (`id` null, `bookId`) כמו הבדיקה המתויגת; מוסיפה רק `reference`, `text`, `index` | `:965` רגרסיה #774/#712 | אוחדה: שלוש ההצהרות הועברו ל-`:965` והכפולה הוסרה. מוכחה: `reference` מוחלף בריק — הבדיקה המאוחדת נכשלת |

## בדיקות

- `flutter test test/plugins/bridge/`: בבסיס 1100 עברו (1 דולגה, 1 נכשלה); בענף 1099 עברו (1 דולגה, 1 נכשלה) — ההפרש הוא הבדיקה שאוחדה. הכישלון הקיים (`כשל באמצע הכתיבה…`) זהה בשניהם ונובע מהרצה כ-root.
- בדיקה שהוסרה אוחדה לבדיקה שמכסה את אותו קוד, ולכן לא ירד כיסוי.
- `dart format --set-exit-if-changed`: נקי.

<!-- SUITE -->
