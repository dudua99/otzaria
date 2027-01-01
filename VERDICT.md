READY
ענף refactor/func43 @ 5b32e57c7 ללא שינוי (לא נדרש commit של QA). בסיס 02cbf251d = refactor/split-round-0101 @ b81219b95 + split39 @ f2f30c489 + func42 @ e65c3d60a.
כותרת PR מוצעת: ארגון קוד: שלוש מתודות ארוכות נוספות מחולקות למתודות פרטיות (func43). אין issue (ללא Fixes/Refs), מיועד ל-PR המאוחד של ארגון הקוד.
קריאה שורה-שורה של שלושת ה-commits: העברה בלבד.
- _validateValue → _referenceKind: כל השמה ל-actualKind הפכה ל-return של אותו ערך; הקורא עדיין עושה _assertKind; depth ו-allowRow עוברים כמו שהם (depth + 1 נשאר בפנים).
- locateTalmudDaf → _entriesCoveringLine, _locationFromSources: toc מועבר כפרמטר כמו שהוא (toc ?? const [] בפנים); verifySource/landsOn נשארו בקורא באותו סדר.
- planPersonalNotesQuery → _unsupportedOptions, _supportedPlan: אותה קבוצה, אותה החזרה מוקדמת; input.configuration הוא שדה final.
split_check (בסיס מול ענף): MISSING code 10, זהות לרשימה של המחבר (6 השמות actualKind → return, 4 שורות putIfAbsent שהתאחדו). אין שם ציבורי חדש או חסר; כל השמות החדשים פרטיים.
בדיקות קשורות (test/plugins/declarative, test/personal_notes, test/tzurat_hadaf, test/search; אף בדיקה מחוץ להן אינה מייבאת את שלושת הקבצים), flutter test -j 2:
- ענף: +3826 ~15 -2; בסיס: +3826 ~15 -2. אותם שני כישלונות ב-library_index_life_test (בדיקות הרשאות שנכשלות כ-root) בשניהם.
- plugin_extended_validator_startup_test: +104 בשניהם.
flutter analyze (כל הפרויקט): No issues. dart format על 3 הקבצים: 0 שינויים. ui_lint_cli --check: 0 חדשות, baseline.json לא השתנה.
merge-tree מול upstream/dev 1c6c0fe91: נקי. אף PR פתוח (83 refs/pull/*/merge, 01.01 07:10Z) אינו נוגע בשלושת הקבצים — אין התנגשות חדשה.
סעיף 8 של QA.md (snapshot/רצפים/חלון שני וכו'): לא רלוונטי — אין שינוי התנהגות.
אין שינוי במסך ואין הגדרה חדשה; אין צורך בבדיקה חזותית מקומית.
הערה לסביבה: בניית super_native_extensions בבדיקות דורשת libgtk-3-dev בקונטיינר.
