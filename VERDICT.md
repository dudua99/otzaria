READY
ענף refactor/func45 @ 7b9492bf3 (בסיס b8db7ec7a = refactor/func44 @ 9bd3c5dee ועליו מיזוג של refactor/split41 @ 01c44dd3c, לפי jan01: "refactor/func44 plus split41"). חמישה commits: פורמט אחד ומתודה אחת בכל commit:
- 7ba791110 פורמט: dart format על raw_asset_extractor.dart (רק שני ה-typedef, הקובץ כמו ב-dev)
- 244683f79 _extractAsset: ‏109 → 28 (_extractPlain, _extractZstd, _extractTarZstd)
- 24ff14525 cleanRawText: ‏110 → 39 (_markChapters, _applyTraditionNotes, _markLetterSizes, _markKetivQere)
- 859b18386 TabBackgroundPainter.paint: ‏113 → 34 (_bodyPath, _flareOutlinePath, _borderPath)
- 7b9492bf3 SearchResultsExportAction._open: ‏123 → 51 (_exportFormatter, _printBuilder, _reservedPrintText)
ספירת השורות נעשתה ב-analyzer (parseString, מתחילת ההצהרה ועד סופה), גם לפני וגם אחרי.
העברה בלבד, באותו סדר. כל השמות החדשים פרטיים. אין שם ציבורי חדש, ואף שם לא נעלם.
בחירה: המתודות הארוכות ביותר (בלי עצי ווידג'טים) בקבצים שאף אחד מ-80 ה-PR הפתוחים (01.01 08:45Z) לא נוגע בהם, וגם לא ענפי refactor/perf/tests שלנו מאז 27.12 (כולל הערימה, split42 ו-speed64–66 שרצים עכשיו). אף אחת מהן לא הופיעה בטבלאות של func32 עד func44.
השוואת שורות (כל שורה בלי הזחה, כמולטי-סט, בסיס מול ראש): אף שורה לא נעלמה, חוץ מהשורות שהשתנו בכוונה: "final x = Ctor(" שהפך ל-"return Ctor(" או לקריאה, ו-canvas.drawPath(path/outline) שהפך לקריאה עם ה-Path.
בדיקות קשורות (כל מי שמייבא את ארבעת הקבצים + התיקיות שלהם: test/tools/tikkun_korim, test/empty_library, test/navigation, search_results_export_* ו-print, tantivy top bar, library_setup_dialog), ‎flutter test -j 2 כ-root:
- ענף: ‎+1833 ~1 -2; בסיס: ‎+1833 ~1 -2. אותם שני כשלונות בשני הצדדים (library_package_import_bloc_test "כשל ניקוי גיבוי לאחר commit...", navigation_repository_test "מסד שאינו קריא נחשב ספרייה ריקה"), בדיקות של הרשאות קבצים שנכשלות כ-root (לא הרצתי אותן כמשתמש רגיל).
flutter analyze (כל הפרויקט): No issues. dart format על ארבעת הקבצים: 0 שינויים. ui_lint_cli --check: 0 חדשות, baseline לא השתנה. pubspec.lock לא השתנה.
התנגשויות: merge-tree מול 80 ה-PR הפתוחים: אותה תוצאה בבסיס ובראש, ואף אחד מהם לא נוגע בארבעת הקבצים. מול upstream/dev 1eb40eb62: נקי.
לא נגעתי: extractLibraryPackage, mergeHebrewBooksIntoLibrary, BiographiesRepository.filter, AttachedUpdateFetcher.downloadParts, _registerTalmudSynopsis (הסיבות ב-TABLE.tsv).
אין שינוי חזותי (ב-TabBackgroundPainter אותם Path, אותו סדר ציור) ואין הגדרה חדשה. אין צורך בצילומים.
כותרת PR מוצעת: איכות קוד: ארבע מתודות ארוכות נוספות מפורקות למתודות פרטיות (func45). בלי Fixes/Refs, ל-PR המאוחד של ארגון הקוד.
