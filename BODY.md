# פיצול קבצים ארוכים (split35): מסד התוספים ו-AltToc הגלובלי

העברת קוד בלבד. לא שונתה שום לוגיקה. כל שורה שעברה נשארה כמו שהייתה, כולל ההערות שלה.

| קובץ מקורי | לפני | אחרי | קובץ חדש | שורות | מה עבר |
|---|---|---|---|---|---|
| `lib/plugins/database/plugin_database_service.dart` | 1,086 | 845 | `plugin_database_query_worker.dart` | 248 | ה-isolate שמריץ שאילתה של תוסף על המסד: בקשת השאילתה, ההפעלה עם זמן קצוב, הביצוע, הערכת גודל ערך |
| `lib/find_ref/repository/alt_toc_flat_entry.dart` | 875 | 376 | `global_alt_toc_selection.dart` | 511 | בחירת תוצאות ה-fallback הגלובלי של AltToc: הבקשה ל-worker, התקרות לכל ספר, הדירוג והגיזום, קידוד מפתח התוצאה |

## שינויי שמות (בתוך `lib/plugins/database` בלבד)
השירות והקובץ החדש צריכים להכיר את השמות האלה, ולכן הם הפכו לגלויים:
- `_DatabaseQueryRequest` ← `PluginDatabaseQueryRequest`
- `_runDatabaseQueryWorker` ← `runPluginDatabaseQueryWorker`
- `_estimateValueBytes` ← `estimatePluginDatabaseValueBytes`

שמות שאף קובץ אחר לא צריך נשארו פרטיים בקובץ החדש (`_DatabaseQueryWorkerMessage`, `_databaseQueryWorkerMain`, `_executeDatabaseQuery`).

## ייבוא
`alt_toc_flat_entry.dart` מייצא את השמות הציבוריים שעברו (`export ... show`). לכן אף קובץ שמייבא אותו לא השתנה. אחד מהם, `find_ref_db_isolate.dart`, נמצא ב-PR פתוח.

## בדיקות
- `scripts/split_check.py upstream/dev HEAD`: אחת-עשרה השורות ב-MISSING הן שלושת שינויי השמות בלבד, ולכל אחת יש שורה מקבילה ב-ADDED. שבע שורות נוספות ב-ADDED הן רשימת ה-`show` של ה-export. מספר ההצהרות ברמה העליונה: 40 לפני, 40 אחרי.
- מספר ההפניות ב-lib/test/integration_test/tool לכל אחד מ-11 השמות הציבוריים שנגעו בהם ולשלושת השמות שהשתנו שווה לפני ואחרי.
- `flutter analyze` על כל הפרויקט: נקי. `dart format`: נקי. ui_lint: 0 חדשות. `tool/ui_lint/baseline.json` לא השתנה.
<!-- SUITE -->
- הסוויטה המלאה מקומית (`flutter test -j 2`, Linux): בענף ‎+42,320 ~452 -27, ב-dev ‎+42,322 ~452 -27. 27 הכשלים זהים בשמם בשני הצדדים (הרשאות כשרצים כ-root בקונטיינר, סקריפטי שחרור). שתי הבדיקות העודפות ב-dev הן הבדיקות החדשות של `word_export_service_test` מ-#8648, שנכנס ל-dev אחרי שהענף נוצר (‏64 מול 62 בקובץ הזה).
- הסוויטה המלאה ב-CI של ה-fork (ריצה 53045505860 על הענף): כל 18 המשימות ירוקות.
- האפליקציה (`flutter build linux --debug`) עלתה תחת Xvfb בעברית ורצה 60 שניות בלי FLUTTER ERROR.
- `git merge-tree` מול 73 ה-PRים הפתוחים: אין אף התנגשות חדשה, ואף PR לא נוגע בארבעת הקבצים.
