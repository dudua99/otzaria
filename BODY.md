## מה השתנה

קובץ אחד, `test/semantic_search/semantic_model_catalog_test.dart`: הוסרה בדיקה אחת ("offline and disabled refresh never fetch a catalogue") — בדיקה חזקה יותר באותו קובץ כבר בודקת את אותו דבר. שאר הקבצים בתיקייה נקראו ולא שונו: `semantic_search_session_test.dart`, `semantic_search_bloc_test.dart`, `semantic_mode_gate_test.dart`, `semantic_query_options_test.dart`, `semantic_search_tab_test.dart`, `semantic_slow_search_log_test.dart`, `semantic_work_status_test.dart`, `semantic_data_ownership_test.dart`, `semantic_personal_scope_engine_test.dart`, `semantic_staged_model_compatibility_test.dart`, `semantic_user_book_concurrency_test.dart`, `semantic_legacy_model_cleanup_test.dart`, `smart_result_highlight_test.dart`.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | e7fd7278a | `semantic_model_catalog_test.dart:722` — "offline and disabled refresh never fetch a catalogue" | `SemanticSearchRepository.refresh()` — נקרא מ-`semantic_search_bloc.dart:77` ומ-`semantic_results_source.dart:71` (חישוב מצב הזמינות) | קוראת ל-`refresh()` במצב לא מקוון ובודקת `source.calls == 0`. `refresh()` לא מביא קטלוג מהרשת באף מצב (הוא טוען רק את המטמון). הבדיקה המקבילה עושה את אותה קריאה ואותה בדיקה במצב **מקוון ומופעל**, ולכן תופסת כל הבאה מתוך `refresh()` — גם כזו שהבדיקה שהוסרה לא הייתה תופסת, כי השער `isOfflineMode` ב-`_refreshCatalog` חוסם אותה במצב לא מקוון. את המצב "disabled" שבשם הבדיקה לא בדקה בכלל | `semantic_model_catalog_test.dart:626` "opening an enabled search does not start an update outside the updater"; ולשער הלא-מקוון: "switching offline during the DB version read prevents a catalogue request" | הוסרה. מוטציות ב-`refresh()`: (א) הוספת `await _refreshCatalog();` — הבדיקה שהוסרה עוברת, 4 בדיקות נשארות נכשלות; (ב) הוספת `await _catalog?.refresh();` (עוקף את השער) — 6 בדיקות נשארות נכשלות, כולל המקבילה; (ג) הסרת השער `isOfflineMode` מ-`_refreshCatalog` — "switching offline…" נכשלת |

## קוד מת (לא שונה ב-PR הזה)

לא נמצא.

## בדיקות

כל הבדיקות בתיקייה `test/semantic_search/`, הרצה אחת על `dev` (בלי שינוי) ואחת על הענף:

| | עברו | נכשלו | דולגו |
|---|---|---|---|
| `dev` | 688 | 1 | 0 |
| הענף | 687 | 1 | 0 |

ההפרש (1) הוא בדיוק הבדיקה שהוסרה. הכשל היחיד, `semantic_models_test.dart` "מחיקה שנכשלה באמצע משאירה את סימן הבעלות", קיים גם ב-`dev` וזהה בשתי ההרצות (הבדיקה מסתמכת על הרשאות קבצים ונכשלת כשהריצה היא כ-root).

כיסוי (`lcov.info`): 0 שורות מ-`lib/` שכוסו ב-`dev` ואינן מכוסות בענף; ב-`semantic_model_catalog_test.dart` לבדו — 1759 שורות מכוסות בשני הצדדים, זהות.

`dart analyze` ו-`dart format --output=none --set-exit-if-changed` על הקובץ: נקיים. השינוי נוגע רק בקובץ `test/` אחד; אין תג `issue #NNN` בשורות שהוסרו.

<!-- SUITE -->
