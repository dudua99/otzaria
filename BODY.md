## מה השתנה

פיצול של שני קבצים ארוכים לקבצים לפי נושא. העברה בלבד: אין שינוי בהתנהגות, אין שינוי שם, ואין קוד חדש.

| קובץ | לפני | אחרי | קבצים חדשים |
|---|---|---|---|
| `lib/tools/shamor_zachor/providers/shamor_zachor_data_provider.dart` | 1178 | 767 | `shamor_zachor_category_tree.dart` (270), `shamor_zachor_toc_sections.dart` (76), `shamor_zachor_tracked_lists.dart` (95) |
| `lib/semantic_search/view/semantic_search_results_screen.dart` | 1146 | 508 | `semantic_search_result_opening.dart` (240), `semantic_search_results_body.dart` (409) |

- **שמור וזכור, ספק הנתונים:** בניית עץ הקטגוריות (מה-worker, מהמסד כשה-worker נכשל, וקטגוריית ספרי ה-PDF שבמעקב), בניית פרקי תוכן העניינים, וקריאה ושמירה של רשימות המעקב.
- **מסך התוצאות של החיפוש החכם:** פתיחת תוצאה בקורא והתצוגה המקדימה, וגוף המסך: הרשימה, הכרטיסים, "טען עוד", חלונית התצוגה המקדימה והבאנרים.

השיטה: קובץ `part` עם `extension` פרטי, רק למתודות פרטיות. המתודות הציבוריות נשארו במחלקה, כי בבדיקות יורשים מ-`ShamorZachorDataProvider` ודורסים אותן. שלושת הבאנרים הפרטיים עברו כמחלקות שלמות. נתיבי הייבוא הציבוריים לא השתנו, ולקבצי ה-part אין ייבוא משלהם.

השינויים היחידים בשורות קוד: הפניה למשתנה סטטי של המחלקה מתוך extension חייבת קידומת. לכן `_logger`, ‏`_trackedBooksKey`, ‏`_trackedPdfBooksKey` ו-`pdfCategoryName` נכתבים עכשיו `ShamorZachorDataProvider.<שם>` (עשר שורות), ו-`dart format` שבר שלוש מהן לשורות נוספות.

commit אחד לכל קובץ חדש, וכל commit עומד בפני עצמו (analyze נקי והבדיקות הקשורות עוברות אחרי כל אחד).

## בדיקות

- `split_check.py` (השוואת שורות בין dev לענף): שמות ברמה העליונה 11→11, אף שם לא נעלם. MISSING code 10: רק עשר שורות הקידומת שלמעלה.
- ספירת ההפניות לכל השמות שעברו (35 מתודות, משתנים ומחלקות), ב-lib ו-test: שוות. ‏`ShamorZachorDataProvider` ‏135→148 (שלוש כותרות extension ועשר קידומות), ‏`_SemanticSearchResultsScreenState` ‏2→4 (שתי כותרות extension).
- `flutter analyze` על כל הפרויקט: נקי. `dart format`: נקי. `dart tool/ui_lint_cli.dart`: אפס הפרות חדשות, ‏baseline.json לא השתנה.
- בדיקות קשורות (`test/shamor_zachor`, ‏`test/semantic_search`, ‏`test/design_system/responsive/search_tools_responsive_test.dart`), ‏`flutter test -j 4`: בענף 1590 עברו, 13 דולגו, 1 נכשלה. ב-dev אותו דבר בדיוק. הכישלון היחיד (`semantic_models_test.dart`: "מחיקה שנכשלה באמצע משאירה את סימן הבעלות") נובע מהרצה כ-root, וקורה גם ב-dev.
- הפעלת האפליקציה האמיתית ב-Linux על Xvfb, עם ספריית v41: נפתחו שמור וזכור (8 קטגוריות, 386 ספרים, חיפוש ספר ותוכן עניינים) ומסך החיפוש החכם (באנר ההיקף ומסך ההסכמה). אפס שגיאות Flutter. הפלט זהה ל-dev.
- בדיקה עצמאית (QA): `split_check.py` הורץ שוב ונתן אותה תוצאה (שמות 11 ← 11; 10 השורות שחסרות הן אותן שורות, עם הקידומת `ShamorZachorDataProvider.` שחובה בתוך extension). `dart analyze` נקי אחרי כל אחד מחמשת ה-commits בנפרד. tear-off של מתודה שעברה יש רק ב-`_closePreview` (3 מקומות). `BookPreviewPanel`, `AdaptiveSidePane` ו-`SearchResultsLayout` רק קוראים לו ולא משווים אותו, ואין `addListener` / `removeListener` עם מתודה שעברה. יומני ה-CI של שתי הריצות נקראו מחדש: אותם מספרים בכל רסיס. ב-shard 0 של הענף נכשלה בריצה הראשונה בדיקה אחת, `library_index_life_test` ("an update while the first build runs is built too", ‏seforim.db is held for an external write), ועברה בריצה החוזרת. הבדיקה הזו לא נוגעת בקבצים שפוצלו. מקומית: `test/shamor_zachor`, `test/semantic_search` וכל 39 קבצי הבדיקה שמזכירים את שני הקבצים (כולל אלה שיורשים מ-`ShamorZachorDataProvider`): בענף וגם ב-dev ‏2,267 עברו, 13 דולגו ונכשלה אחת. זו אותה בדיקה בשני הצדדים, והיא נכשלת רק כשמריצים כ-root.
- המיזוג עם dev ‏7c7efc06c נקי, ו-dev לא שינה את הקבצים מאז בסיס הענף. מול 74 ה-PR הפתוחים אין התנגשות חדשה. ‏#8630 (ניקוי קוד) נוגע ב-`shamor_zachor_data_provider.dart`, אבל רק מחוץ לקוד שעבר. מיזוג של שניהם יחד נקי, ו-`dart analyze` עליו נקי.
<!-- SUITE -->
