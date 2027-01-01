## מה היה שבור
אחרי הבנייה המלאה הראשונה של אינדקס הספרייה, למשל בהפעלה הראשונה אחרי עדכון מ-0.9.98.3, נכתב ב-errors.txt:
```
Processed: 0/0
Indexed: 0
```
זה נכתב אף שנבנו 8,270 ספרים (נמצא ב-firstup0101). מי שקורא את הדוח לא יכול לדעת שהבנייה עבדה.

## הסיבה
מאז e34af2750 (#8213) המנוע בונה את ספרי הספרייה ב-`_buildLibraryIndex`, מחוץ ללולאת הספרים של `_runIndexing`. הפונקציה מחזירה רק `bool`. אחרי הבנייה הלולאה לא מוצאת ספר שחסר, ומחזירה `0/0`. לכן הספירה של הבנייה לא מגיעה ל-`IndexingRunResult`.
באותה פונקציה היה עוד פגם: `onWorkListReady?.call(total = p.total)`. ההשמה נמצאת בתוך הארגומנט של קריאה null-aware, ולכן כשאין מאזין היא לא רצה, ו-`total` נשאר 0.

## התיקון
- `_buildLibraryIndex` מדווח על מספר הספרים (`onBuilt`) כשהבנייה הסתיימה, ו-`runIndexing` מוסיף אותו ל-processed, ל-total ול-indexed של התוצאה. בנייה שנעצרה לא מדווחת.
- ההשמה ל-`total` יצאה מהקריאה ה-null-aware.
- מי עוד קורא את הספירות: רק `IndexingFailureReporter` (הדוח ב-errors.txt). ‏IndexingBloc קורא מהתוצאה רק את `completed`. הבאנר ופס ההתקדמות מקבלים את הספירה מ-`onProgress`, והם לא השתנו.
- שתי בדיקות קיימות השתמשו ב-`indexedBooks` כמספר הספרים שהלולאה כתבה, ועודכנו: ‏library_index_life_test (ארבעת ספרי הספרייה שהמנוע בונה: 0 ← 4), ו-library_refresh_during_indexing_test (בריצת הבדיקה המנוע בונה את הספר היחיד של הספרייה: ‏[0, 0] ← [0, 1]). ספרי המסד המצורף עדיין לא נכתבים שוב, ו-`written()` נשאר 30.

## בדיקות
- חדשה: `test/indexing/repository/library_build_counts_test.dart`. בנייה ראשונה של ספרייה קטנה, דרך המנוע האמיתי: הדוח לא מכיל `Processed: 0/0`, ו-processed = indexed = total > 0. על dev היא נכשלת (`Processed: 0/0`), ובענף היא עוברת.
- כל test/indexing וכל קובץ בדיקה שמייבא את indexing_repository, ‏indexing_failure_reporter או indexing_run_result (`flutter test -j 2`, ‏Flutter 3.50.4):
  - בענף: ‎+859 -2.
  - ב-dev 0f5df3b1c עם הבדיקה החדשה: ‎+858 -3.
  - שני הכישלונות המשותפים נמצאים ב-library_index_life_test ("an index that could not be removed…", "an update that failed…"). הם מצפים ל-FileSystemException, שלא נזרק כשהבדיקות רצות כ-root.
- QA: בספרייה של 4 ספרים הבנייה הראשונה מחזירה `4/4`, ו-Indexed: 4. כלומר ספרי הבנייה לא נספרים פעמיים, גם לא כשהלולאה עוברת אחריה על אותם ספרים. ‏test/indexing, ‏library_index_life_test ו-library_refresh_during_indexing_test (`flutter test -j 2`, ‏Flutter 3.50.4): בענף ‎+612 -2, וב-dev 0f5df3b1c עם הבדיקה החדשה ‎+611 -3. הכישלונות הם אותם שניים של root, ובבסיס נוספת עליהם הבדיקה החדשה.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים ששונו: נקי. ‏ui_lint: יציאה 0.
- `git merge-tree` מול dev: נקי. ‏#8719 נוגע ב-indexing_repository.dart, ו-#8735 נוגע ב-library_index_life_test.dart. שניהם מתמזגים נקי על dev עם הענף, ואף אחד מהם לא קורא את הספירות.

<!-- SUITE -->

Refs #8213
