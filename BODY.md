## מה השתנה

ארגון קוד בלבד (func40): שלוש מתודות ארוכות נוספות מחולקות למתודות פרטיות עם שם שאומר מה הן עושות. העברה בלבד, באותו סדר, בלי שינוי התנהגות. commit אחד לכל מתודה, וכל commit עומד לבדו.

| קובץ | מתודה | לפני | אחרי | מתודות חדשות |
|---|---|---|---|---|
| lib/text_book/utils/reading_segments.dart | sourceLineIndicesForSegmentViewports | 137 | 80 | ‏_unloadedSegmentLines, ‏_measuredSegmentLines, ‏_weightedSegmentLines, ‏_keepMeasuredVisibleLines |
| lib/plugins/declarative/services/declarative_program_executor.dart | DeclarativeProgramExecutor._executeCommand | 149 | 76 | ‏_readStorage, ‏_findParallelEditions, ‏_resolveBooks |
| lib/android_update/repository/android_release_repository.dart | AndroidReleaseRepository.latest | 120 | 70 | ‏_findAsset, ‏_releaseFromManifest |

- השורות הנראות בקורא: לכל אחת משלוש דרכי החישוב (קטע שעוד לא נטען, קטע שגבולות שורותיו נמדדו, וגבולות משוקללים לפי אורך הטקסט) יש עכשיו פונקציה משלה שמחזירה את הרשימה, והלולאה רק מוסיפה אותה. גם הסינון הסופי לפי המדידה יצא לפונקציה משלו.
- תוכנית של תוסף הצהרתי: שלושת ה-case הארוכים של ה-switch ‏(storage.get, ‏library.parallelEditions, ‏library.resolveBooks) יצאו למתודות, עם אותן שגיאות באותו סדר.
- עדכון באנדרואיד: הפונקציה המקומית find הפכה ל-‏_findAsset, והענף של otzaria-android.json יצא ל-‏_releaseFromManifest. הקריאה היא `return await` בתוך ה-try, ולכן FormatException ו-TypeError עדיין נתפסות ו-client.close() עדיין רץ ב-finally.

כל המתודות החדשות פרטיות. אין שם ציבורי חדש ואף שם לא נעלם.

אין issue. מתאים ל-PR המאוחד של ארגון הקוד.

## בדיקות

- split_check ‏(upstream/dev מול הענף): ‏MISSING code 9, כולן מוסברות: שלוש שורות של find המקומית שהפכו ל-‏_findAsset; שתי שורות של תנאי minSdk ש-dart format חיבר לשורה אחת אחרי ההזחה; שלוש פעמים `sourceIndices.addAll(segment.sourceLineIndices.sublist(` שהפכו ל-`return segment.sourceLineIndices.sublist(`; ו-`measuredViewports![item]!` שהפך ל-`measuredViewports[item]!` (ה-`!` עבר לקורא). שמות ברמת הקובץ 26 → 30, אף שם לא נעלם.
- בדיקת אפיון זמנית (לא נכנסה לענף): ‏sourceLineIndicesForSegmentViewports על 18,000 קריאות אקראיות (3,000 ספרים אקראיים עם כותרות, קטעים טעונים ולא טעונים, רציף ולא רציף, חלונות מחוץ לטווח ובגובה 0, עם ובלי isLineRemnant, עם ובלי מדידה, מדידה שמחזירה null לחלק מהשורות). ה-SHA-256 של כל התוצאות זהה ב-dev ובענף.
- בדיקות קשורות (test/android_update, ‏test/plugins/declarative, ‏test/text_book/utils, ‏test/text_book/bloc, ‏test/text_book/view/combined_view וכל קובץ בדיקה אחר שמייבא את שלושת הקבצים), ‏`flutter test -j 3`:
  - ענף: ‏+2605 ~0 -0
  - dev: ‏+2605 ~0 -0
- ‏`flutter analyze` על כל הפרויקט: שגיאה אחת, והיא קיימת גם ב-dev ואינה קשורה: test/tzurat_hadaf/daf_selection_actions_test.dart:275 משתמש ב-`DafBookLayout.pairs`, שאינו קיים. ‏`dart format` על שלושת הקבצים: 0 שינויים. ‏ui_lint ‏--check: 0 חדשות, ו-baseline.json לא השתנה.
- קונפליקטים: merge-tree מול ה-dev החדש נקי. אין קונפליקט חדש מול אף PR פתוח. אף PR פתוח ואף ענף refactor/perf פתוח שלנו לא נוגע בשלושת הקבצים.

<!-- SUITE -->
