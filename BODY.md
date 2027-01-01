## מה השתנה
איכות קוד (func46): שלוש מתודות ארוכות נוספות פורקו למתודות פרטיות. זו העברה בלבד, באותו סדר ובלי שינוי התנהגות. כל השמות החדשים פרטיים, ואף שם ציבורי לא נוסף או נעלם.

| קובץ | מתודה | לפני | אחרי | מתודות חדשות |
|---|---|---|---|---|
| lib/migration/database/repository/seforim_repository.dart | _buildTocCacheForBook | 229 | 127 | _readTocRows, _titleKey, _titleHeadingId, _responsaAppendices (ו-typedef _TocRow) |
| lib/tzurat_hadaf/view/daf_print.dart | buildDafPrintPdf | 194 | 154 | _sheetPage |
| lib/text_book/view/reader_shamor_zachor_actions.dart | markShamorZachorProgress | 162 | 143 | _sectionAt, _firstFreeColumn |

את השורות ספר ה-analyzer, מתחילת ההצהרה ועד סופה.

בחירה: המתודות הארוכות ביותר שאינן עצי ווידג'טים, בקבצים שאף אחד מ-83 ה-PR הפתוחים לא נוגע בהם, וגם לא הערימה של #8693, ‏split42 ו-func45.

## בדיקות
- השוואת שורות (כל שורה בלי הזחה, כמולטי-סט, לפני ואחרי, בכל קובץ): אף שורה לא נעלמה, חוץ מהקריאות והחתימות שהשתנו בכוונה (למשל "final page = pw.Page(" שהפכה ל-"return pw.Page(" בפונקציה החדשה).
- בדיקות קשורות (כל קובץ בדיקה שמייבא אחד משלושת הקבצים, ‏test/find_ref, ‏test/tzurat_hadaf, ‏test/tools/shamor_zachor, וכל בדיקה שמזכירה את המטמון של תוכן העניינים, את איתור המקורות, את markShamorZachorProgress או את buildDafPrintPdf; ‏197 פריטים), ‏`flutter test -j 2`: בענף ‎+4528 ~18 -6, בבסיס ‎+4528 ~18 -6. אותם שישה כשלים בשני הצדדים (library_update_repository_test, ‏file_sync_document_formats_test ו-file_sync_scan_failures_test): בדיקות של הרשאות קבצים, שנכשלות כשהן רצות כ-root.
- בדיקת מוטציות על הקוד שהועבר: טעות בחיפוש העמודה הפנויה, בחיפוש הקטע הנוכחי, בזיהוי כותרת שם הספר ובמספר העמוד בהדפסת הגיליון נתפסת בבדיקות הקיימות.
- `flutter analyze` על כל הפרויקט: No issues found. ‏`dart format --set-exit-if-changed` על שלושת הקבצים: 0 שינויים. ‏`dart tool/ui_lint_cli.dart --check`: 0 הפרות חדשות. ‏tool/ui_lint/baseline.json לא השתנה.
- `git merge-tree` מול upstream/dev: נקי. אף אחד מ-83 ה-PR הפתוחים לא נוגע בשלושת הקבצים.

<!-- SUITE -->
