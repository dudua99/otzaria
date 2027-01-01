READY
ענף refactor/func40 @ bec1c57055 (בסיס upstream/dev cc6608c2c; merge-tree מול 1c6c0fe91 נקי), 3 commits:
- c1e5455d7 sourceLineIndicesForSegmentViewports: 137 → 80 (_unloadedSegmentLines, _measuredSegmentLines, _weightedSegmentLines, _keepMeasuredVisibleLines)
- 0caab5b33 DeclarativeProgramExecutor._executeCommand: 149 → 76 (_readStorage, _findParallelEditions, _resolveBooks)
- bec1c5705 AndroidReleaseRepository.latest: 120 → 70 (_findAsset, _releaseFromManifest)
העברה בלבד, באותו סדר. כל המתודות החדשות פרטיות. אין שם ציבורי חדש ואף שם לא נעלם.
בחירה: המתודות הארוכות ביותר שאינן עץ וידג'טים, שאינן בקבצים של 71 ה-PR הפתוחים או של ענפי refactor/perf פתוחים שלנו מ-10 הימים האחרונים, ושאינן בטבלאות של func32 עד func39. מתודות שבדקתי ולא נגעתי בהן, עם הסיבה, ב-TABLE.tsv (שלוש מהן מועמדות לסבב הבא).
split_check: ‏MISSING code 9, כולן מוסברות ב-BODY.md. שמות 26 → 30. הפלט ב-SPLIT_CHECK.txt.
אפיון: sourceLineIndicesForSegmentViewports זהה ל-dev ב-18,000 קריאות אקראיות (SHA-256 זהה).
בדיקות קשורות: ענף = dev = ‏+2605 ~0 -0.
analyze של כל הפרויקט: שגיאה אחת שקיימת גם ב-dev (DafBookLayout.pairs ב-test/tzurat_hadaf/daf_selection_actions_test.dart:275) — כדאי לבדוק ב-fresh0101. format נקי, ui_lint 0 חדשות, baseline.json לא השתנה.
קונפליקטים: אין קונפליקט חדש מול אף PR פתוח.
את האפליקציה לא הרצתי תחת Xvfb: אף מסך לא השתנה.
כותרת PR מוצעת: ארגון קוד: שלוש מתודות ארוכות נוספות מחולקות למתודות פרטיות (func40)
