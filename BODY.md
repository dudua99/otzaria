## מה

ניקוי של שני קבצים שנארזים בכל התקנה של האפליקציה ואף קוד לא משתמש בהם. אין שינוי התנהגות ואין שינוי בממשק.

1. **`lib/migration/database/sql/Database.sq`** (‏15,416 בתים, 401 שורות). כל קובצי ה-`.sq` נארזים כנכסים (pubspec: `lib/migration/database/sql/`), ו-`QueryLoader.initialize()` טוען ומפרש את כולם בכל פתיחת מסד. בקובץ הזה אין אף שאילתה בשם (אין שורת `name:`), ולכן הוא מתפרש תמיד למפה ריקה, ואף DAO לא ביקש ממנו דבר.
2. **`assets/semantic/meivin-round2-onnx/model.json`** ו-**`assets/semantic/meivin-round2-windows-onnx/model.json`**: זהויות של המודל הסמנטי הקודם. האפליקציה קוראת רק את `identityAsset` של `SemanticVectorsFamily.values` (שלוש משפחות qa491/pardes), והשתיים האלה כבר אינן ביניהן.

## למה זה קוד מת (הוכחה מההיסטוריה)

- `Database.sq` נוצר ב-3e2e0ab1d (2025-11-21, בלי PR) כהעתק של סכמת SQLDelight. `git log --all -S"loadQueries('Database.sq')"` לא מוצא אף קריאה, בשום שלב בהיסטוריה. בכל עשר הגרסאות שלו בהיסטוריה אין בו אף שאילתה בשם. הסכמה האמיתית נוצרת ב-`lib/migration/database/daos/database.dart`. ההעתק חסר כבר 23 טבלאות ואינדקסים שיש שם (`user_*`, ‏`line_ref`, ‏`book_generation` ועוד). הוא עודכן לאחרונה ב-4651efe00 (2026-07-21), ומאז לא עודכן. אותו דפוס כבר הוסר ב-#2149 (`LineRefQueries.sq` ורישומו ב-`QueryLoader`) וב-#3317 (מפתחות `.sq` שאף DAO לא קורא).
- את `model.json` של round2 קראו רק `SemanticVectorsFamily.windows` ו-`anchor`. ‏138dc9a12 (ypl, ‏2026-10-31, "Stage QA491 semantic model") העביר את שתיהן ל-qa491. מאז אין להן קורא ב-`lib/`. מודל round2 שנשאר על הדיסק של משתמש מזוהה לפי שם התיקייה (`kLegacySemanticModelFolderNames`), לא לפי הקובץ הזה. שלוש בדיקות (`semantic_legacy_model_cleanup_test`, ‏`semantic_model_upgrade_test`, ‏`semantic_staged_model_compatibility_test`) קוראות את הזהויות הישנות כנתוני בדיקה. לכן שני הקבצים עוברים ל-`test/semantic_search/fixtures/meivin-round2*-onnx/model.json`, באותו מבנה תיקיות ובאותם בתים, במקום להימחק.
- חיפוש של שם הקובץ, הנתיב והתיקייה ב-lib, ‏test, ‏integration_test, ‏tool, ‏docs (כולל `docs/plugin-sdk`), ‏.github, ‏installer וקובצי ה-native: אין משתמש. אף PR פתוח (47) לא נוגע בקבצים האלה.

## מה השתנה

- נמחק `Database.sq` והשורה שלו ברשימת `QueryLoader.initialize()`: ‏14 → 13 קריאות `rootBundle.loadString` בכל אתחול של `QueryLoader`.
- שתי שורות `assets/semantic/meivin-round2*-onnx/` יצאו מרשימת הנכסים ב-pubspec.yaml (רק ברשימת הנכסים; ‏pubspec.lock לא השתנה).
- שלוש הבדיקות קוראות את הזהויות מהנתיב החדש. ב-`semantic_staged_model_compatibility_test` ‏dart format סידר מחדש את הביטוי ששונה.
- סה"כ שורות ב-`lib/`: ‏−402 (401 של קובץ ה-SQL ושורה אחת ב-Dart).
- חיסכון בחבילה: 16,727 בתים גולמיים (כ-3.5 KB דחוס), בכל פלטפורמה. זה חיסכון קטן, ועיקר הערך הוא הסרה של העתק סכמה שכבר אינו נכון.

## מה נבדק ונשאר

כל 90 הקבצים שה-pubspec אורז (‏9.68 MB) נבדקו. לכל גופן, לוגו, svg, ‏json, תעודה, פריימי ה-splash ואייקון יש משתמש. לא נמצאו שני קבצים זהים (sha256). תמונות גדולות בהרבה מגודל התצוגה שלהן, לדיווח בלבד (לא הומרו, כי זה דורש בדיקה ויזואלית):
- `assets/icon/icon.png`: ‏1024×1024, ‏1.1 MB (ה-splash של Windows ורישום הפרוטוקול של התוספים)
- `assets/logos/notnim_gav.png`: ‏2480×3508, ‏140 KB, מוצג בתוך 50×50
- `achim_anachnu.png` ‏353 KB, ‏`ezram_maginam.png` ‏315 KB, ‏`hachotfim_higiu.jpg` ‏287 KB, ‏`kele_1000.png` ‏207 KB, ‏`hatzala_leachim.png` ‏157 KB: כולם מוצגים בתוך 50×50 בחלון "אוצריא מתגייסת"
- `assets/logos/am_kadosh.jpg` הוא בעצם קובץ PNG

## להחלטת המתחזקים

`Database.sq` עודכן בעבר יחד עם `database.dart`, כמעין תיעוד של הסכמה: ‏54bdeacbe ו-4651efe00 (palmoni5), ‏f0dcac2cc (נתנאל_26), ‏ca84809ec. מאז 21.7 נוספו ל-`database.dart` טבלאות בתשעה commits לפחות (למשל 16a055ff3, ‏1195bd2ba, ‏357610dfc של palmoni5, ‏d61bd779d של ypl), ואף אחד מהם לא עדכן את `Database.sq`. כלומר ההרגל נזנח, וההעתק כבר אינו נכון. אין החלטה כתובה לשמור אותו. אם רוצים בכל זאת תיעוד סכמה, הסכמה האמיתית היא `lib/migration/database/daos/database.dart`. אם מעדיפים לא להסיר את הקובץ, אפשר לוותר על ה-commit השני (11c02fcfb) בלבד ולהשאיר את ניקוי round2.

Refs #1692

## בדיקות

- `test/migration/database/query_loader_files_test.dart` (חדש): כל קובץ `.sq` שבתיקייה נטען, ויש בו לפחות שאילתה אחת בשם. על dev הבדיקה נכשלת עם `['Database.sq']`, ועל הענף היא עוברת.
- `test/semantic_search/semantic_identity_assets_test.dart` (חדש): כל `model.json` שבתיקייה `assets/semantic` הוא `identityAsset` של משפחת וקטורים, ולהפך. על dev הבדיקה נכשלת עם שני קובצי round2, ועל הענף היא עוברת.
- `flutter test -j 1 test/migration test/semantic_search test/data_providers test/theme/fonts_test.dart test/plugins/bridge/plugin_semantic_api_test.dart`: בענף 1906 עברו, 4 דולגו, 4 נכשלו. על dev באותה סביבה: 1904 עברו, 4 דולגו, אותם 4 נכשלו. ההפרש הוא שתי הבדיקות החדשות. ארבעת הכשלים הם בדיקות הרשאות קבצים (wal_fallback_connection, ‏file_sync_document_formats, ‏file_sync_scan_failures, ‏semantic_models "מחיקה שנכשלה באמצע") שנכשלות כשמריצים כ-root.
- `flutter analyze` על כל הפרויקט: No issues found.
- QA בלתי תלוי: שתי הבדיקות החדשות הועתקו ל-upstream/dev 4d8293300 ונכשלו שם (`['Database.sq']`, ושני קובצי round2); ההרצה החוזרת של כל הרשימה נתנה בדיוק את אותם מספרים (ענף 1906/4/4, ‏dev 1904/4/4).
- `git merge-tree` מול ה-PR-ים הפתוחים: אין התנגשות חדשה, ואף אחד מהם לא נוגע ב-pubspec.yaml, ב-`query_loader.dart`, ב-`sql/`, ב-`assets/semantic` או בשלוש הבדיקות שהשתנו.
- `dart format --set-exit-if-changed` על הקבצים שהשתנו: נקי. `dart tool/ui_lint_cli.dart`: אפס הפרות חדשות.

<!-- SUITE -->
