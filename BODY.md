## פיצול קבצים ארוכים (split32c)

העברה בלבד, בלי שינוי לוגיקה. שלושה קבצים ארוכים שלא נגע בהם אף PR פתוח, כל אחד חולק לפי נושא. commit אחד לכל קובץ חדש.

| קובץ מקורי | שורות לפני → אחרי | קובץ חדש | שורות | מה עבר |
|---|---|---|---|---|
| `lib/widgets/smart_text/raised_markers.dart` | 904 → 337 | `raised_marker_overlay.dart` | 574 | שכבת הציור של הסימונים המורמים: `RaisedMarkerOverlay`, `RenderRaisedMarkerOverlay`, `RaisedMarkerPlacement`, `sameLineAnchorRect` ועוזרים פרטיים. במקור נשאר פענוח ה-HTML לרשימת סימונים. |
| `lib/search_feedback/search_feedback_queue.dart` | 892 → 255 | `search_feedback_disk_queue.dart` | 645 | צד הדיסק של התור שרץ ב-Isolate: `_DiskQueue` והפונקציות שסביבה. במקור נשארו המחלקות הציבוריות של התור. |
| `lib/search/models/search_engine_types.dart` | 909 → 507 | `search_index_input_types.dart` | 402 | טיפוסי בניית האינדקס: `TextStorage`, `BookStamps`, `LibraryBookInput`, `LibraryBookResult`, `LibraryBookSource`, `LibraryBookStatus`, `DocumentInput`, `BookOrderEntry`, `IndexingCancellationToken`. במקור נשארו טיפוסי התוצאות והבקשות. |

- `raised_markers.dart` ו-`search_engine_types.dart` מייצאים את הקבצים החדשים, אז אף `import` קיים לא השתנה (185 קבצים מייבאים את `search_engine_types.dart`).
- שינוי שם אחד: `_queueDisk` נקראת עכשיו `searchFeedbackQueueDisk`, כי `_queueWorker` בקובץ המקורי קורא לה. היא נשארת בתוך `lib/search_feedback`.
- `calendar_location.dart` (960 שורות) נשאר: זו טבלת נתונים אחת.

## בדיקות
<!-- SUITE -->
- `scripts/split_check.py upstream/dev HEAD`: MISSING code 2 ו-ADDED code 2 — שתיהן רק שינוי השם `_queueDisk` → `searchFeedbackQueueDisk` (ההגדרה והקריאה). MISSING imports 0. שמות ברמה העליונה 52 → 52.
- ספירת הפניות ל-21 השמות שעברו (ציבוריים ופרטיים) ב-lib, test, integration_test ו-tool: זהה ב-dev ובענף, לכל שם.
- `flutter analyze` על כל הפרויקט: נקי. `dart format` על 6 הקבצים: נקי. `ui_lint`: פלט זהה ל-dev, אין חדשות; `baseline.json` לא השתנה.
- הסוויטה המלאה ב-CI (Flutter Tests, 5 רסיסים, לינוקס): ענף 7962/8243/8042/7954/8366 עברו (34/20/38/12/54 דולגו) = dev באותם מספרים. ב-dev בדיקה אחת ב-`library_index_life_test.dart` נכשלה בריצה הראשונה ועברה בניסיון החוזר של ה-CI; בענף הכול עבר בריצה הראשונה. Analyze, Build (Linux/Windows), Goldens, Responsive: עברו.
- 152 קובצי בדיקה שמייבאים את הקבצים שנגעו בהם, מקומית (`-j 2`): ענף +3861 ~14 -3 = dev +3861 ~14 -3. אותן 3 נפילות בשניהם (בדיקות הרשאות קבצים שלא נכשלות רק כשרצים כ-root).
- בדיקת QA עצמאית: 158 הקבצים תחת `test` שמזכירים את ששת הקבצים (כולל 6 קובצי עזר בלי `main`, שנכשלים ב"loading" בשני הצדדים), `-j 2`, ענף ו-dev במקביל: ענף +3858 ~14 -10 = dev +3858 ~14 -10, אותן נפילות בשמן.
- האפליקציה האמיתית בלינוקס תחת Xvfb עם ספריית v41: עולה, פותחת 4 ספרים (בראשית, מיקרופדיה תלמודית, משנה ברורה, ברכות) ושכבת הסימונים המורמים מצוירת במיקרופדיה תלמודית — אותו דבר ב-dev ובענף. אין FLUTTER ERROR.
