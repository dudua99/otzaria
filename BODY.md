## פיצול קבצים ארוכים (split43)

שני קבצים ארוכים חולקו, כך שלכל קובץ נושא אחד. **העברה בלבד**: אין שינוי בהתנהגות, בסדר או בטקסטים. commit אחד לכל קובץ חדש.

| קובץ מקורי | לפני | אחרי | קובץ חדש | שורות | מה עבר |
|---|---|---|---|---|---|
| `lib/tzurat_hadaf/repository/daf_source_coverage.dart` | 802 | 559 | `daf_covered_sources.dart` | 250 | מודל הכיסוי של מקורות הדף (`DafSourceKey`, `DafCoveredSource`, `DafCoveredRun`, `DafSourceCoverage`). קוד טהור, בלי גישה למסד |
| `lib/search/utils/scope_tree.dart` | 808 | 722 | `scope_node.dart` | 95 | צומתי העץ של היקף החיפוש (`ScopeNode`, `CategoryScopeNode`, `BookScopeNode`, `ScopeSearchResultItem`) |

בקובץ `daf_source_coverage.dart` נשארו אימות המקורות מול הספרייה, מדיניות הפלט (`DafOutputPolicy`) וחישוב ההגנה של בחירה. בקובץ `scope_tree.dart` נשארו בניית העץ, אלגוריתמי הבחירה והחיפוש.

- נתיב הייבוא הישן ממשיך לעבוד: כל קובץ ישן מייצא (`export ... show`) את השמות שעברו ממנו. אף קורא לא שונה.
- שני שינויי שם, שניהם בקובץ `scope_node.dart`, כי הם נקראים מ-`ScopeTree` שנשאר בקובץ אחר: ‏`CategoryScopeNode._pruned` → `CategoryScopeNode.pruned`, ‏`BookScopeNode._aliasesAt` → `BookScopeNode.aliasesAt`. בקובץ `daf_covered_sources.dart` אין שינוי שם.
- `tool/ui_lint/baseline.json` לא השתנה, ואין בו רשומה לאף אחד מארבעת הקבצים.

## בדיקות
- `split_check.py` (הבסיס מול הענף): ‏NAMES ‏27 → 27, בלי שם שנעלם ובלי שם חדש ברמה העליונה. מה שחסר (4 שורות) הוא רק שני שינויי השם (ההגדרה והקריאה של כל אחד). מה שנוסף (4 שורות) הוא אותן שורות עם השם החדש. ‏MISSING imports: 0.
- ההפניות לכל שם שעבר (ב-lib, ‏test, ‏integration_test ו-tool, בלי שורות import/export/show): אותו מספר לפני ואחרי. למשל `DafSourceCoverage` ‏114/114, ‏`DafCoveredSource` ‏82/82, ‏`ScopeNode` ‏41/41, ‏`BookScopeNode` ‏21/21, והשמות הפרטיים שעברו (`_isValid`, ‏`_verified`, ‏`_displayed`, ‏`_anchoredRuns`) גם הם זהים.
- `flutter analyze` על כל הפרויקט: No issues found. ‏`dart format` נקי. ‏`ui_lint --check`: אין הפרות חדשות.
- 207 קבצי בדיקה קשורים (כל מי שמייבא את שני הקבצים, או קובץ שמייבא אותם, עד שתי רמות): בענף ‎+5297 ~13 -7, ובבסיס ‎+5297 ~13 -7. שבעת הכשלונות זהים בשני הצדדים, וכולם בדיקות של תיקייה או מסד שאינם ניתנים לכתיבה, שלא נכשלות כשמריצים כ-root (library_update_repository, ‏navigation_repository, ‏library_index_life).
- CI של ה-fork (Flutter Tests, ענף 53121304948, בסיס 53121307104): כל 18 ה-jobs עוברים בשני הצדדים. ה-shards: ‏7734/19, ‏7769/44, ‏8253/11, ‏8410/82, ‏8553/47 (עברו/דולגו). בבסיס נכשלה פעם אחת library_index_life_test ועברה בריצה החוזרת של ה-CI; בענף לא נכשלה אף בדיקה; רק השלב Native report clipboard and keyboard של Build (Windows) נתקע בריצה הראשונה (בדיקת integration נייטיב של הלוח, בלי קשר לקבצים שזזו), ועבר בהרצה החוזרת של ה-job.
- האפליקציה נבנתה (`flutter build linux --debug`) ורצה 80 שניות תחת Xvfb ‏(he_IL, בלי ספרייה) בלי FLUTTER ERROR.
- merge-tree מול 83 ה-PR הפתוחים: אין התנגשות חדשה לעומת הבסיס. מול dev ‏32216a1b2: נקי.

Refs #1692

<!-- SUITE -->
