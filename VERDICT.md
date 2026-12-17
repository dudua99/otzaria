READY
QA עצמאי (worker 00-E) ל-7676c: פגם אמיתי — כשל ב-getIndexedFilePaths נחשב "אין אינדקס" (באנר "אינדקס לא קיים" + בנייה מחדש של כל האינדקס). התיקון נכון ומינימלי. לא נדחפו קומיטים.
ענף: fix/indexed-paths-read-failure-7676 @ 5c29eff9f (מעל upstream/dev 48208cfd8 — עדכני, אין צורך במיזוג).
כותרת PR: תיקון issue #7676 — כשל בקריאת הספרים המאונדקסים אינו "אין אינדקס"
Refs #7676 (לא Closes: אין ראיה שזה המסלול במחשב המדווח; issue עדיין פתוח, אין PR פתוח אחר עליו).
סיבת שורש אומתה: 30483f715 הוסיף catch שממשיך באתחול; cbe5e8a25 רק סימן failed באבחון.
כשל על הבסיס: על dev + נקודת ההזרקה (38e358ba2) 2/2 נכשלים (loaded/failed; reopenIndex לא זורק). בענף 2/2 עוברים עם מנוע אמיתי.
סקירת קוראים: כל הקוראים ל-reopenIndex (library_bloc ×2, navigation_repository, _recoverEngineAfterWriteFailure, library_package_importer) עוטפים ב-try/catch; requiresManualReindex מעביר את ה-StateError הלאה (indexResetFailed=false) → IndexingError, לא איפוס; סנטינל ההסגר לא נוגע (הפתיחה הצליחה וכבר מחקה אותו); RetryableInit משחרר את הניסיון שנכשל → הגישה הבאה פותחת מחדש. אין `on StateError` ב-lib שבולע את השגיאה הזו.
טסטים קשורים (54 קבצים, Flutter 3.50.1 כמו ב-CI): ענף +1605 ~2 -1; בסיס (53 קבצים) +1603 ~2 -1. הכשל היחיד זהה: test/support/personal_notes_search_host.dart (קובץ עזר בלי main).
analyze/format נקי; ui_lint — אין חדשות, baseline לא השתנה.
קונפליקטים: merge-tree נקי מול dev; מול 65 ה-PR הפתוחים — אין קונפליקט חדש; אף PR פתוח לא נוגע ב-tantivy_data_provider.dart.
להחלטת המתחזקים (ב-BODY): בכשל מתמשך החיפוש מחזיר שגיאה עד שהקריאה מצליחה, במקום מנוע פתוח בלי רשימת ספרים.
הערה לרכז: גרסת Flutter ב-CI של upstream/dev היא כעת 3.50.1 (לא 3.47.9 כפי שכתוב ב-FIX.md/QA.md).
אין שינוי חזותי — אין צורך בצילומים או בבדיקה חזותית מקומית.
