READY
QA עצמאי של func40. הענף refactor/func40 @ bec1c5705 (בסיס upstream/dev cc6608c2c; merge-tree מול ה-dev העדכני 1c6c0fe91 נקי). לא נדחפו commits של QA: לא נמצא מה לתקן.
כותרת PR: ארגון קוד: שלוש מתודות ארוכות נוספות מחולקות למתודות פרטיות (func40). אין issue (מתאים ל-PR המאוחד של ארגון הקוד).
קריאת ה-diff שורה-שורה: העברה בלבד, באותו סדר.
- sourceLineIndicesForSegmentViewports: startFraction/endFraction של הקטע הלא-טעון מחושבים מחדש בתוך _unloadedSegmentLines בדיוק כמו קודם (לפני החישוב החיצוני). ה-`!` של measuredViewports עבר לקורא, והמפה אינה null כש-measure אינו null.
- _executeCommand: אין try סביב ה-switch, והקורא עושה await לכל פקודה, ולכן שגיאה מתוך המתודות החדשות מגיעה לאותו מקום. אותן שגיאות באותו סדר.
- latest: הקריאה ל-_releaseFromManifest היא `return await` בתוך ה-try, ולכן TypeError/FormatException עדיין הופכות ל-invalidMetadata ו-client.close() רץ ב-finally רק אחרי ש-_releaseFromManifest מסתיימת. _findAsset סטטית ומקבלת List<Map>, כמו ה-assets.
אפיון עצמאי (קובץ זמני, dev מול ענף, SHA-256 זהה):
- sourceLineIndicesForSegmentViewports: 12,000 קריאות (1,500 ספרים אקראיים, שלושה מצבי מדידה, isLineRemnant, חלונות חריגים).
- AndroidReleaseRepository.latest: 3,000 גרסאות מזויפות; כל שבעת סוגי התוצאה מופיעים (כולל TypeError שנתפס).
בדיקות קשורות (test/text_book כולו, test/plugins/declarative, test/android_update, plugin_text_reader_navigation), -j 2: ענף +4478 ~1 -0, dev (1c6c0fe91) +4486 ~1 -0. ההפרש 8 = בדיקות חדשות של PR #8659 ב-dev (4 קבצי companion: dev +47, ענף +39); בלעדיהן +4439 בשני הצדדים.
flutter analyze על כל הפרויקט: שגיאה אחת שקיימת גם ב-dev 1c6c0fe91: test/tzurat_hadaf/daf_selection_actions_test.dart:275 DafBookLayout.pairs (ה-enum הוא single, cover). שווה תיקון נפרד: analyze של dev אדום.
dart format על שלושת הקבצים: 0 שינויים. ui_lint --check: 0 חדשות, baseline.json לא השתנה.
קונפליקטים: merge-tree מול dev נקי. אף PR שלא מוזג מ-#8350 ומעלה (149 ענפים) לא נוגע בשלושת הקבצים (ה-API של GitHub חסום כאן, ולכן הבדיקה לפי ענפי ה-PR ולא לפי רשימת ה-PR הפתוחים).
שאלות סעיף 8 של QA.md (מצב מול החלטה, רצפים מהירים, חלון שני וכו'): לא רלוונטיות, אין שינוי התנהגות.
בדיקה ויזואלית: לא נדרשת, אף מסך לא השתנה.
