READY
ענף refactor/split31-e @ be469044a, על dev ‏df9820af5. חמישה commits, commit אחד לכל קובץ חדש, וכל אחד עומד בפני עצמו (analyze נקי והבדיקות הקשורות עוברות אחרי כל אחד).
כותרת PR: פיצול shamor_zachor_data_provider.dart ו-semantic_search_results_screen.dart לקבצים לפי נושא (העברה בלבד)
הקבצים: shamor_zachor_data_provider.dart ‏1178→767 (+270, ‏76, ‏95), ‏semantic_search_results_screen.dart ‏1146→508 (+240, ‏409). הפירוט ב-TABLE.tsv.
בחירת הקבצים: לקחתי את שני הקבצים החופשיים הארוכים ביותר. אף אחד מ-71 ה-PRs הפתוחים (31.12 ‏14:30Z, ה-diff של כל PR מול ה-merge-base שלו) לא נוגע בהם, וגם split31a-d לא לקחו אותם. split31a-d לקחו את seforim_repository, ‏plugin_runtime_dispatcher, ‏tabs_bloc (שנדחה), ‏openpgp, ‏seforim_backend, ‏shamor_zachor_progress_provider ו-rtl_text_field. לא לקחתי: fluent_icon_resolver (טבלת נתונים אחת) ו-find_ref_repository (הענף של find8237 משנה אותו).
השיטה: part עם extension פרטי, רק למתודות פרטיות. המתודות הציבוריות נשארו במחלקה, כי בבדיקות יורשים מ-ShamorZachorDataProvider. אין tear-off של מתודה שעברה, שעלול לשבור את removeListener. ‏_containsCard הסטטי עבר יחד עם כל מי שקורא לו, כ-static של ה-extension, ולכן לא צריך קידומת. שלושת הבאנרים עברו כמחלקות שלמות. אין שינוי שם.
הוכחות:
1. split_check (‏split_check.txt): names 11→11, אף שם לא נעלם. MISSING code 10 = עשר שורות שמפנות ל-_logger, ‏_trackedBooksKey, ‏_trackedPdfBooksKey ו-pdfCategoryName, ועכשיו כתובות עם הקידומת ShamorZachorDataProvider. (חובה בתוך extension). ADDED = אותן שורות כפי ש-dart format שבר אותן, ושורות part, ‏part of, כותרות extension וסוגריים.
2. ספירות ההפניות שוות לכל השמות שעברו. ‏ShamorZachorDataProvider ‏135→148 (+3 כותרות extension, ‏+10 קידומות), ‏_SemanticSearchResultsScreenState ‏2→4 (+2 כותרות extension).
3. flutter analyze על כל הפרויקט: נקי. dart format: נקי. ui_lint: אפס הפרות חדשות, ‏baseline.json לא השתנה. הרשומה היחידה של הקובץ (_buildResultCounts) נשארה במקומה.
4. CI מלא ב-fork: הענף run 52985514270 (tmp/split31e-probe), ‏dev run 52985300324 (tmp/dead31-dev, אותו df9820af5). שניהם success. shards 0-4: ‏7438/56, ‏8319/35, ‏8256/22, ‏8064/68, ‏8442/14 בשניהם. Responsive ‏8504, ‏Goldens ‏34, ‏Windows ‏25/16, ‏Keyed semantic ‏13 בשניהם. ב-shard 0 של הענף נכשלה בריצה הראשונה בדיקה לא יציבה אחת: library_index_life_test "an update while the first build runs is built too". הבדיקה הזו לא מייבאת שום קובץ שנגעתי בו, והיא עברה כש-CI הריץ אותה שוב. מקומית הקובץ נותן 44/2 בענף וגם ב-dev (שתי בדיקות שנכשלות כאן כי ההרצה היא כ-root).
   בדיקות קשורות מקומית (test/shamor_zachor, ‏test/semantic_search, ‏search_tools_responsive_test): בענף 1590/13/1, וב-dev אותו דבר. הכישלון היחיד (semantic_models_test, הרצה כ-root) קורה גם ב-dev.
5. הפעלת האפליקציה ב-Linux על Xvfb, עם ספריית v41 ובממשק בעברית. בדיקה מקומית שלא נכנסת ל-PR פתחה את שמור וזכור (8 קטגוריות, 386 ספרים, חיפוש "ברכות" החזיר 5, ותוכן העניינים נטען) ואת מסך החיפוש החכם (באנר ההיקף ומסך ההסכמה). אפס שגיאות Flutter. הפלט זהה בענף וב-dev.
6. אין ייבוא חדש. לקבצי part אין ייבוא משלהם.
התנגשויות: git merge-tree מול 71 ה-PRs הפתוחים לא מראה אף התנגשות חדשה לעומת dev. גם מול refactor/split31-a, ‏-b, ‏-c, ‏-d: נקי.
באג או כפילות שנמצאו בדרך: אין.
