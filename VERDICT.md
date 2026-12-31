READY
ענף: refactor/split35 @ 50889c9ab7 (2 קומיטים של העברה בלבד מעל upstream/dev 7758b738e)
קבצים: plugin_database_service.dart 1086->845 (+plugin_database_query_worker.dart 248), alt_toc_flat_entry.dart 875->376 (+global_alt_toc_selection.dart 511). פירוט ב-TABLE.tsv.
קבצים שדילגתי עליהם: calendar_location.dart (960 שורות, כולן טבלת נתונים אחת של ערים), plugin_webview_host.dart (mixin אחד). הקבצים של split33 ושל split34 (attached_libraries_panel, google_calendar_repository) לא נגעתי בהם.
שינויי שמות: _DatabaseQueryRequest->PluginDatabaseQueryRequest, _runDatabaseQueryWorker->runPluginDatabaseQueryWorker, _estimateValueBytes->estimatePluginDatabaseValueBytes (נשארים בתוך lib/plugins/database).
ייבוא: alt_toc_flat_entry.dart מייצא (export show) את 7 השמות שעברו. אף קובץ שמייבא אותו לא השתנה (find_ref_db_isolate.dart נמצא ב-PR פתוח). בין שני קבצי ה-database יש ייבוא הדדי: ה-worker צריך את PluginDatabaseException.
הוכחה 1, split_check: MISSING code 11 = רק 3 שינויי השמות, ולכל אחד שורה מקבילה ב-ADDED. ADDED 18 = 11 אלה ועוד 7 שמות ה-show. מספר השמות ברמה העליונה: 40 לפני, 40 אחרי.
הוכחה 2: מספר ההפניות ב-lib/test/integration_test/tool זהה לכל 11 השמות הציבוריים ול-3 השמות שהשתנו. השמות הישנים לא נשארו בשום מקום. אף בדיקה לא קוראת את הקבצים כטקסט, ו-workflows ו-docs לא מזכירים אותם.
הוכחה 3: flutter analyze על כל הפרויקט נקי, dart format נקי, ui_lint 0 חדשות, baseline.json לא השתנה.
הוכחה 4: CI של ה-fork, ריצה 53045505860 על הענף: success בכל 18 המשימות (5 רסיסים, Windows, Analyze, Build). ריצה מקומית מלאה מקבילה עד כ-15,000 בדיקות: הכשלים של הענף זהים ל-12 הכשלים של dev, חוץ מ-7 בדיקות של תצוגת PDF מקדימה שנכשלו בזמן בניית Linux באותה תיקייה ועברו 7/7 כשהורצו לבדן. לא הרצתי ריצת CI של dev להשוואה.
הוכחה 5: הבנייה עלתה תחת Xvfb בעברית ורצה 60 שניות בלי FLUTTER ERROR. אין ספרייה במכונה, ולכן חיפוש המקורות ומסד התוספים לא הופעלו מתוך האפליקציה. הבדיקות שמכסות אותם הן plugin_database_service_test (ה-isolate האמיתי על sqlite) ו-test/find_ref.
הוכחה 6: אין ייבוא חדש בנתיב של main.dart. הקבצים החדשים מיובאים רק דרך הקבצים הישנים.
התנגשויות: merge-tree מול 76 PRים פתוחים, 0 חדשות. שני ה-PRים החדשים (8667, 8668) לא נוגעים בקבצים.
