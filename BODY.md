## מה השתנה

ארגון קוד בלבד (func39): שלוש מתודות ארוכות נוספות מחולקות למתודות פרטיות עם שם שאומר מה הן עושות. העברה בלבד, באותו סדר, בלי שינוי התנהגות. commit אחד לכל מתודה, וכל commit עומד לבדו.

| קובץ | מתודה | לפני | אחרי | מתודות חדשות |
|---|---|---|---|---|
| lib/tools/tikkun_korim/engine/tikkun_processor.dart | processTorah | 157 | 63 | ‏_tokenizeTorahBooks, ‏_setPageWidths, ‏_shareShiraPageWidths |
| lib/utils/file/sfnt_metadata_reader_io.dart | readMetadataSync | 136 | 46 | ‏_readFaceDirectory, ‏_compactMetadata |
| lib/semantic_search/repository/semantic_release_locator.dart | SemanticVectorsReleaseLocator._parseRelease | 127 | 94 | ‏_pickManifestAsset, ‏_publishedManifestSha256 |

- בעימוד התורה של תיקון קוראים: האסימונים של חמשת החומשים, רוחב הדפים, והרוחב המשותף של דפי שירה סמוכים יצאו כל אחד למתודה משלו. הפונקציה המקומית pageFactor עוברת כפרמטר, ולכן החישוב זהה.
- בקריאת המטא־דאטה של גופן: קריאת ספריית הטבלאות של פנים אחד ובניית הקובץ הקומפקטי יצאו למתודות נפרדות. ‏continue של הלולאה החיצונית הפך ל-return null, והקורא מדלג על null. ה-try/catch/finally וסגירת הקובץ נשארו במתודה הראשית.
- באיתור גרסת הווקטורים של החיפוש הסמנטי: בחירת המניפסט מנכסי הגרסה ובדיקת ה-SHA-256 שפורסם יצאו למתודות סטטיות פרטיות, עם אותן שגיאות באותו סדר. בדיקות הגרסאות של המניפסט נשארו במקום (הן מחזירות שני ערכים).

כל המתודות החדשות פרטיות. אין שם ציבורי חדש ואף שם לא נעלם.

אין issue. מתאים ל-PR המאוחד של ארגון הקוד.

## בדיקות

- split_check ‏(upstream/dev מול הענף): ‏MISSING code 7, כולן מוסברות: שלוש פעמים `continue` שהפך ל-`return null`, ‏`faces.add(` / `_FaceDirectory(` / `),` שהפכו ל-`return _FaceDirectory(`, ו-`final manifestAsset = kind == 'delta'` שהפך ל-`return kind == 'delta'`. שמות ברמת הקובץ 35 → 40, אף שם לא נעלם.
- בדיקות אפיון זמניות (לא נכנסו לענף):
  - ‏processTorah על התורה כולה מה-fixtures: שתי מידות רוחב (אחידה ומשתנה) × ארבע שיטות עימוד (בלי שיטה, ramah, ramach, rambamRosh) × שני נוסחים. ה-hash של כל השורות (פריסה, רוחב, תקציב, מקדם רווח, עליות, פרשות, מילים) זהה ב-dev וב-ענף ב-16 הצירופים.
  - ‏readMetadataSync על 126 קובצי גופן (assets ו-/usr/share/fonts, כולל TTC): הבייטים זהים ב-dev וב-ענף.
- בדיקת QA עצמאית (בדיקות אפיון זמניות נפרדות, לא נכנסו לענף), זהות בייט-בייט בין dev לענף:
  - ‏processTorah על התורה כולה: 40 צירופים — שלושה מודלי רוחב (אחיד, ומדידה אמיתית של גופני הסת"ם האשכנזי והספרדי) × ארבע שיטות עימוד (בלי שיטה, ramah, ramach, rambamRosh) × שני נוסחים, ועוד שלוש צורות הטעמים של עשרת הדיברות ותורה שחסרים בה שני חומשים. ההשוואה כוללת לכל שורה את הפריסה, רוחב התצוגה, התקציב, מקדם הרווח, הפרק והפסוק, העליות, הפרשות וכל המילים.
  - ‏readMetadataSync על 126 גופנים, ועל 1,260 עותקים קטועים או משובשים שלהם (511 מהם מגיעים למסלולי ה-null וה-continue).
- בדיקות קשורות (test/tools/tikkun_korim, ‏test/semantic_search, ‏test/utils/file, ‏test/theme, ‏library_mirror_semantic_vectors_test), ‏`flutter test -j 2`:
  - ענף: ‏+3206 ~56 -1
  - dev: ‏+3206 ~56 -1
  - הכשל זהה בשני הצדדים: semantic_models_test, "מחיקה שנכשלה באמצע משאירה את סימן הבעלות" (הריצה היא כ-root, ולכן המחיקה אינה נכשלת).
- ‏`flutter analyze` על כל הפרויקט: נקי. ‏`dart format` על שלושת הקבצים: 0 שינויים. ‏ui_lint ‏--check: 0 חדשות, ו-baseline.json לא השתנה.
- קונפליקטים: merge-tree מול dev נקי. אין קונפליקט חדש מול ה-PR הפתוחים, חוץ משלושה PR ישנים מאוד (#3925, ‏#5515, ‏#6540) שכבר מתנגשים עם dev ביותר מ-6,700 קבצים. אף PR פתוח אחר ואף ענף refactor/perf שלנו לא נוגע בשלושת הקבצים.

<!-- SUITE -->
