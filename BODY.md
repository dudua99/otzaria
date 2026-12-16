## מה השתנה
בקובץ `test/semantic_search/semantic_search_repository_test.dart` בדיקה אחת שהייתה עותק של לולאה סמוכה אוחדה לתוך הלולאה. לא אבד אף מקרה קלט, ונוספה טענה אחת למקרה שאוחד.

נקראו במלואם 21 קבצים בתיקייה `test/semantic_search/`: tokenizer_zip, model_upgrade, search_repository_lifecycle, compact_pardes, update_frequency, retire_previous, results_restart_races, results_source, in_book_semantic_search_dialog, passage_model_download, engine/onnx_semantic_engine_adapter, release_locator, staged_import, results_bloc ו-search_repository. בכולם נמצאה רק הכפילות הזו.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | 7ba7c8a3c | semantic_search_repository_test.dart:1129 `chunking שהמנוע דוחה בהתקנה — נרשם ולא מורד שוב` | ההחלטה לדלג על release ב-`SemanticSearchRepository` (lib/semantic_search/repository/semantic_search_repository.dart, ענף `artifactIncompatible` ב-`_installRelease`), שבה משתמש עדכון הווקטורים ברקע | זו אותה הכנה, אותה התקנה שנכשלת ב-`artifactIncompatible` ואותן טענות (release נרשם כמדולג ואינו יורד שוב) כמו בלולאה שמתחתיה. ההבדל היחיד הוא השדה `model.chunking_identity` וטקסט ההודעה. ב-lib ההחלטה תלויה בשדה בלבד (`{'segment_id', 'model.chunking_identity', 'store.store_format_version', 'store.vector_precision'}.contains(failure.field)`). | אותו קובץ:1165 `$field שהמנוע אינו קורא — נרשם ולא מורד שוב` | אוחדה. הלולאה עוברת עכשיו על רשומות (שדה, הודעה) ומכסה את שלושת השדות, כל אחד עם ההודעה המקורית שלו. מקרה ה-chunking מקבל גם את הטענה `installRequests hasLength(1)` שהייתה חסרה בו. |

## בדיקות
- `test/semantic_search/` כולה, Flutter 3.50.1: בבסיס (upstream/dev 7ebeda0f2) 688 עברו ו-1 נכשלה. בענף 688 עברו ו-1 נכשלה. מספר המקרים לא השתנה: בדיקה אחת הוסרה ומקרה אחד נוסף ללולאה. הכישלון היחיד זהה בבסיס ובענף, `semantic_models_test.dart` 'מחיקה שנכשלה באמצע משאירה את סימן הבעלות'. הוא נובע מהרשאות בסביבת הריצה (root), לא מהשינוי הזה.
- כיסוי (`--coverage` על התיקייה): זהה בבסיס ובענף, 13929 שורות lib מכוסות.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקיים.
- השינוי רק ב-test/. לא הוסר תג issue.

<!-- SUITE -->
