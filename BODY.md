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
- הסוויטה המלאה ב-CI של ה-fork (Flutter Tests, ריצה 53045505860, workflow_dispatch על הענף): כל 18 המשימות ירוקות, כולל 5 הרסיסים של Linux, Test (Windows), Analyze, Build (Linux/Windows), Goldens ו-Responsive.
- הרצה מקומית מקבילה של הסוויטה המלאה על הענף ועל dev (עד כ-15,000 בדיקות בכל אחד, ואז נעצרה כי ה-CI כבר הסתיים): 12 הכשלים של dev נכשלים גם בענף. בענף לבד נכשלו 7 בדיקות של תצוגת PDF מקדימה, בדיוק בזמן שבניית האפליקציה ל-Linux רצה באותה תיקייה. כשהורצו לבדן הן עברו, 7 מתוך 7.
- האפליקציה (`flutter build linux --debug`) עלתה תחת Xvfb בעברית ורצה 60 שניות בלי FLUTTER ERROR. לא הייתה ספרייה במכונה, ולכן ההודעות היחידות הן על ספרייה חסרה.
- `git merge-tree` מול 76 ה-PRים הפתוחים: אין אף התנגשות חדשה.
