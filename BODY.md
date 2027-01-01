# QA של union0101 — חבילת הביצועים perf/round-0101 (PR #8678) מול dev

## מה נבדק
- הענף `perf/round-0101` @ `65bc22bddf` (26 קומיטים בשרשרת הראשית מעל dev `b9993cfda`, ‏22 קבצים, ‎+1500/‎-141).
- הסביבה: Flutter 3.50.1 (כמו ב-CI), לינוקס, `flutter test -j 2` על כל תיקיית `test/`, פעם בענף ופעם ב-dev `b9993cfda`, באותה מכונה ובאותו זמן.

## תוצאות
| | עברו | דולגו | נכשלו |
|---|---|---|---|
| perf/round-0101 @ 65bc22bddf | 42,316 | 452 | 27 |
| dev @ b9993cfda | 42,291 | 452 | 27 |

- **אין אף כישלון שקיים בענף ולא ב-dev.** 27 הכישלונות הם אותן 27 בדיקות בדיוק בשני הצדדים, ולכן אין זוג קומיטים שגורם לכישלון.
- ההפרש של 25 בדיקות שעברו הוא הבדיקות החדשות של הענף (בדיקות הספירה וה-QA של שמונת ענפי הביצועים).
- `flutter analyze` על כל הפרויקט: No issues found, בענף וב-dev.

### 27 הכישלונות המשותפים (סביבת הענן, לא קוד)
הם תלויים בסביבה: ההרצה היא כ-root, ולכן קבצים ותיקיות "מוגנים מכתיבה" נשארים כתיבים (למשל `app_paths_test`, `library_update_repository_test`), וחסרים כלים במכונה (למשל `zstd` ב-`linux_split_update_packages_test`: `ProcessException: No such file or directory`). הם נכשלים באותו אופן ב-dev.

<details><summary>הרשימה</summary>

- `test/core/app_paths_test.dart` — תיקיית מסדים מוגנת מכתיבה כל המסדים נופלים יחד לאותה תיקייה
- `test/core/app_paths_test.dart` — תיקיית מסדים מוגנת מכתיבה תיקייה מוגנת — המסדים נופלים לאחסון הפנימי עם הנתונים
- `test/empty_library/library_package_import_bloc_test.dart` — ספרייה קיימת כשל ניקוי גיבוי לאחר commit אינו משחזר DB שכבר אינו תואם לאינדקס
- `test/installer/release_packaging_test.dart` — אינדקס מאוחסן מותקן רק כשה-DB וסכמת המנוע של הבנייה תואמים
- `test/installer/release_packaging_test.dart` — ארכיון מפוצל נבנה מחדש ומאומת לפי ה-manifest
- `test/installer/release_packaging_test.dart` — משבצת ה-candidate של סכמת המנוע (-s<schema>) קודמת למשבצת ה-released
- `test/library_update/library_update_repository_test.dart` — SQLITE_READONLY אחרי ההורדה ממופה עם הנתיב (issue #2346)
- `test/library_update/library_update_repository_test.dart` — SQLITE_READONLY לפני ההורדה ממופה עם הנתיב (issue #2346)
- `test/library_update/library_update_repository_test.dart` — תיקייה חסומה עוצרת דלתא לפני הורדה
- `test/library_update/library_update_repository_test.dart` — תיקייה חסומה עוצרת מלאה לפני הורדה
- `test/migration/database/wal_fallback_connection_test.dart` — מסד מצב משתמש קיים ומוגן כתיבה עדיין נקרא
- `test/migration/sync/file_sync_document_formats_test.dart` — כשל קריאה זמני מדווח ומשמר ספר חיצוני ותוכן עניינים לניסיון חוזר
- `test/migration/sync/file_sync_scan_failures_test.dart` — כשל קריאה (הרשאות) לא נזכר: הקובץ נסרק שוב גם בלי שהשתנה
- `test/navigation/navigation_repository_test.dart` — checkLibraryIsEmpty באנדרואיד (#1483) מסד שאינו קריא נחשב ספרייה ריקה
- `test/plugins/bridge/plugin_bridge_adapter_test.dart` — PluginBridgeAdapter fs user files (pick/resolve/read/revoke) כשל באמצע הכתיבה אינו פוגע בקובץ הקיים
- `test/release/linux_split_update_packages_test.dart` — בסיס קודם יחיד עדיין מפיק חבילות מאומתות
- `test/release/linux_split_update_packages_test.dart` — בסיס קודם מפוצל מוזרם לפי המניפסט ומפיק חבילות מאומתות
- `test/release/linux_split_update_packages_test.dart` — חלק חסר אינו מפיק חבילת עדכון
- `test/release/linux_split_update_packages_test.dart` — חלק פגום אינו מפיק חבילת עדכון
- `test/release/linux_split_update_packages_test.dart` — מקור Linux נשמר ב-artifacts גם אחרי פיצול נכסי ההעלאה
- `test/release/release_draft_upload_test.dart` — upload_release_assets.sh macOS hashes and uploads without GNU timeout
- `test/search/seforim/library_index_life_test.dart` — an index that could not be removed has to be reset again
- `test/search/seforim/library_index_life_test.dart` — an update that failed is reported, and offered again
- `test/semantic_search/semantic_models_test.dart` — סבב תיקונים: מודלים מחיקה שנכשלה באמצע משאירה את סימן הבעלות
- `test/settings/services/custom_folders/personal_books_import_service_test.dart` — copyFiles תיקיית יעד ללא הרשאת כתיבה מדווחת כל קובץ ושומרת part קודם
- `test/settings/services/orphan_library_service_test.dart` — delete כשל בסריקת ענף מונע התחלה של מחיקה
- `test/update/verified_artifact_test.dart` — a 0700 directory that cannot be written is not private (foreign owner)
</details>

## מיזוג עם dev העדכני
dev התקדם בינתיים ל-`ca66bd5a2` (#8650, #8657 מוזגו).
- `git merge-tree` של `65bc22bddf` מול `ca66bd5a2`: נקי, בלי קונפליקט. שני קבצים משותפים (`test/find_ref/find_ref_panel_view_test.dart`, `test/pdf_book/pdf_restored_search_pane_test.dart`) התמזגו אוטומטית.
- על עץ המיזוג (`931d64b9c`) הרצתי את קבצי הבדיקה שהשתנו בשני הצדדים ואת כל קבצי הבדיקה שמייבאים קובץ lib ששונה (731 קבצים). ההרצה נעצרה במגבלת הזמן אחרי כ-580 קבצים: 11,505 עברו, 33 דולגו, 12 נכשלו. 10 מהם הם מתוך 27 הכישלונות המשותפים של הסביבה, ו-2 הם שגיאות "loading" של שני קבצים שנקטעו ברגע העצירה (`Cannot close sink while adding stream`). הרצתי את שני הקבצים האלה שוב על עץ המיזוג: ‎+150, כולם עברו. אין כישלון חדש, אבל ההרצה על עץ המיזוג חלקית: כ-150 קבצים לא רצו.

## קבצים
התוצאות המלאות (JSON של שתי ההרצות, `cmp.txt`, סקריפט ההשוואה `cmp.py`, פלט analyze) בענף `wip/qa-union0101` @ `fbe9effb7`.

<!-- SUITE -->
