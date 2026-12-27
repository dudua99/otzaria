## test/indexing/, test/semantic_search/ — בדיקות שנוספו או השתנו עם מנוע החיפוש החדש (#8213)

## מה השתנה
שלוש בדיקות חוזקו, אחת בכל קובץ; לא הוסרה אף בדיקה ולא שונה קוד ב-lib.
- `test/indexing/services/release_index_builder_cli_test.dart` — בדיקת הנתיבים המוחלטים בודקת עכשיו את שלושת הנתיבים ולא רק את נתיב האינדקס.
- `test/semantic_search/semantic_keyed_update_test.dart` — בדיקת "רק קובץ מודל תקין מוצע למנוע" בודקת עכשיו גם שקובץ תקין אכן מוצע, וגם קובץ באותו גודל עם SHA אחר.
- `test/indexing/repository/indexing_pause_economy_test.dart` — בדיקת "מעביר את הדגל ושומר אותו לריצות הבאות" בודקת עכשיו מה נשמר בהגדרה.

מה נבדק: כל הבדיקות בקבצים ש-#8213 הוסיף ל-test/indexing ול-test/semantic_search (7 קבצים חדשים ועזר אחד: user_pdf_index_engine_test, app_semantic_host_scope_test, embedded_text_test, keyed_semantic_backend_test, resolved_result_list_test, vector_line_resolver_test, semantic_keyed_update_test, vector_set_fixture) נקראו במלואן, וגם כל בדיקה ש-#8213 שינה בשאר הקבצים של התיקיות האלה (indexing_bloc, indexing_repository, library_batch_indexing, load_text_book_source, orphan_official_index_entries_native, release_index_builder_cli, indexing_pause_economy, semantic_personal_scope_engine, smart_result_highlight ועוד). כ-115 הגדרות בדיקה (חלקן לולאות): כ-112 נשארו כמו שהן, 3 חוזקו.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | cb4fa7379 | `test/indexing/services/release_index_builder_cli_test.dart:62` the build gets absolute paths and succeeds | `ReleaseIndexBuilderCli._parse` (‏`release_index_builder_cli.dart:127`) — נקרא מ-`ReleaseIndexBuilderCli.run`, ש-`lib/main.dart:1607` מריץ בבניית אינדקס ההפצה | השם מבטיח נתיבים מוחלטים, אבל הבדיקה בדקה רק את `seen!.indexPath`; נתיב הספרייה ונתיב הנתונים יכלו להישאר יחסיים או להתחלף בלי שהבדיקה תיכשל | אין (הבנייה האמיתית בקובץ מקבלת נתיבים מוחלטים מראש) | חוזקה: משווה את שלושת הנתיבים ל-`p.absolute('a'/'b'/'c')`. מוטציה: `libraryPath: libraryPath!` (בלי `p.absolute`), או `dataPath: p.absolute(indexPath!)` — הבדיקה הישנה עוברת, החדשה נכשלת |
| 2 | a507533ca | `test/semantic_search/semantic_keyed_update_test.dart:307` offers the engine only an intact model file | `_downloadedModelFiles` (‏`semantic_keyed_update.dart:278`) — נקרא פעם אחת, ב-`:230`, כשמורידים סט וקטורים חדש ומודל שכבר הורד בעבר נמצא בדיסק (חוסך הורדה של 146MB) | הבדיקה התקינה קובץ מודל של בייט אחד מול 146MB בקטלוג ובדקה רק ש-`localFiles` ריק. לכן אף בדיקה לא בדקה שקובץ תקין **מוצע**, וגם בדיקת ה-SHA לא נבדקה (גודל שגוי נפסל עוד לפניה) | אין | חוזקה: קטלוג שקובץ המודל שלו 5 בתים (‏`_catalogueWithGraph` מעדכן גם את checksum החבילה ואת קובץ הזהות כדי שהקטלוג ייקרא): קובץ בגודל אחר — לא מוצע; אותו גודל ו-SHA אחר — לא מוצע; קובץ תקין — מוצע לפי הכתובת שלו בקטלוג. מוטציות: (1) מחיקת `found[...] = local` (‏`:291`); (2) `_verifyModelFile` מחזירה `true` בלי להשוות SHA (‏`semantic_search_repository.dart`) — בשתיהן הבדיקה הישנה (וכל הקובץ) עוברת, החדשה נכשלת |
| 3 | 901c09591 | `test/indexing/repository/indexing_pause_economy_test.dart:154` מעביר את הדגל למנוע ושומר אותו לריצות הבאות | `IndexingRepository.setEconomyIndexing` (‏`indexing_repository.dart:218`) — נקרא מ-`IndexingBloc` (‏`indexing_bloc.dart:562`) כשהמשתמש לוחץ על לחצן החיסכון | השם מבטיח שמירה לריצות הבאות, אבל הבדיקה לא קראה את ההגדרה; הבדיקה המקבילה בודקת רק `'normal'`, כך ששמירה של `normal` גם כשבוחרים חיסכון לא נתפסה | `indexing_pause_economy_test.dart:89` automatic resource choice is not persisted as a manual override (בודקת רק `false` → `'normal'`) | חוזקה: בודקת `'economy'` אחרי `true` ו-`'normal'` אחרי `false`. מוטציה: לשמור תמיד `IndexingResourceMode.normal` (‏`:223`) — הבדיקה הישנה, שאר הקובץ ו-`indexing_bloc_test` עוברים, החדשה נכשלת |

## בדיקות
- `test/indexing/services` + `test/semantic_search` (כל הקבצים בתיקיות): בסיס e34af2750 — 916 עברו / 12 דולגו / 1 נכשלה; הענף — 916 / 12 / 1. הכישלון זהה בבסיס ובענף (`semantic_models_test.dart` "מחיקה שנכשלה באמצע משאירה את סימן הבעלות"): הוא משתמש ב-chmod כדי שמחיקה תיכשל, וכאן הבדיקות רצו כ-root, שמוחק בכל זאת. לא קשור לשינוי.
- `test/indexing/repository` (כל הקבצים): בסיס 333 / 0 / 0, הענף 333 / 0 / 0.
- כיסוי (`--coverage`, אותן תיקיות): אף שורה ב-lib שכוסתה בבסיס לא נעלמה בענף. test/indexing/services + test/semantic_search: ‏19,880 → 19,881 (נוספה `semantic_keyed_update.dart:291`, ההצעה של קובץ מודל תקין); test/indexing/repository: ‏7,452 → 7,452.
- `dart analyze` על שלושת הקבצים — No issues found; `dart format --output=none --set-exit-if-changed` — ללא שינוי.
- `git diff --stat e34af2750...HEAD`: רק 3 קבצים תחת test/ ‏(+76 −5).

<!-- SUITE -->
