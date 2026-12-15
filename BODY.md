## מה השתנה

קובץ אחד, `test/semantic_search/semantic_model_catalog_test.dart`: הוסרה בדיקה אחת שאינה בודקת דבר ("offline and disabled refresh never fetch a catalogue"). נסרקו עוד קבצים בתיקייה (בלי שינוי): `semantic_search_session_test.dart`, `semantic_search_bloc_test.dart`, `semantic_mode_gate_test.dart`, `semantic_query_options_test.dart`, `semantic_search_tab_test.dart`, `semantic_slow_search_log_test.dart`, `semantic_work_status_test.dart`, `semantic_data_ownership_test.dart`, `semantic_personal_scope_engine_test.dart`, `semantic_staged_model_compatibility_test.dart`, `semantic_user_book_concurrency_test.dart`, `semantic_legacy_model_cleanup_test.dart`, `smart_result_highlight_test.dart`.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | e7fd7278a | `semantic_model_catalog_test.dart:722` — "offline and disabled refresh never fetch a catalogue" | `SemanticSearchRepository.refresh()` ו-`_refreshCatalog()` — `refresh()` נקרא מ-`semantic_search_bloc.dart:77` ומ-`semantic_results_source.dart:71` (חישוב מצב הזמינות), `_refreshCatalog()` רק מתוך עבודת ההורדה | קוראת ל-`refresh()` במצב לא מקוון ובודקת `source.calls == 0`. אבל `refresh()` אינו מביא קטלוג מהרשת בכלל (הוא טוען רק מטמון/חבילה), וגם אילו היה מביא — השער `isOfflineMode` ב-`_refreshCatalog` היה חוסם אותו. לכן הבדיקה עוברת בכל מקרה, והמילה "disabled" שבשם לא נבדקת בכלל | `semantic_model_catalog_test.dart:626` "opening an enabled search does not start an update outside the updater" (מצב מקוון ומופעל — חזקה יותר) ו-:578 "catalogue honours background frequency with the same library" | הוסרה. מוטציה: הוספת `await _refreshCatalog();` ל-`refresh()` ב-`semantic_search_repository.dart` — הבדיקה המוסרת עוברת, ארבע בדיקות אחרות נכשלות (כולל שתי המקבילות) |

## קוד מת (לא שונה ב-PR הזה)

לא נמצא.

## בדיקות

כל הבדיקות בתיקייה `test/semantic_search/`, הרצה אחת על `dev` (בלי שינוי) ואחת על הענף:

| | עברו | נכשלו | דולגו |
|---|---|---|---|
| `dev` | 688 | 1 | 0 |
| הענף | 687 | 1 | 0 |

ההפרש (1) הוא בדיוק הבדיקה שהוסרה. הכשל היחיד, `semantic_models_test.dart` "מחיקה שנכשלה באמצע משאירה את סימן הבעלות", קיים גם ב-`dev` וזהה בשתי ההרצות (הבדיקה מסתמכת על הרשאות קבצים ונכשלת כשהריצה היא כ-root).

כיסוי (`lcov.info` של אותן הרצות): 0 שורות מ-`lib/` שכוסו ב-`dev` ואינן מכוסות בענף, 0 שורות נוספו.

`dart analyze` ו-`dart format --output=none --set-exit-if-changed` על הקובץ: נקיים. `git diff --stat upstream/dev...HEAD`: קובץ `test/` אחד; הוא אינו ברשימת הקבצים שפתוח עליהם PR אחר, ואין תג `issue #NNN` בשורות שהוסרו.

<!-- SUITE -->
