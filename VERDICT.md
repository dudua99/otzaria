READY
בדיקה עצמאית (QA) של הענף test/audit-semantic-repo-ta13-17, ראש 7ba7c8a3c (קומיט אחד, רק test/semantic_search/semantic_search_repository_test.dart). לא נוספו קומיטים.
כותרת PR: בדיקות semantic_search: איחוד בדיקת דילוג על release ללולאת השדות
האיחוד נבדק שורה-שורה: הבדיקה שהוסרה ('chunking שהמנוע דוחה בהתקנה…') הייתה זהה לגוף הלולאה פרט לשדה ולהודעה; שניהם נשמרו כרשומה בלולאה, ונוספה למקרה הזה הטענה installRequests hasLength(1). אף טענה לא אבדה. בשם הבדיקה אין תג issue.
מוטציה ב-lib/semantic_search/repository/semantic_search_repository.dart:1811 — 'model.chunking_identity' הוצא מרשימת השדות שמדלגים עליהם: הבדיקה המאוחדת 'model.chunking_identity שהמנוע אינו קורא — נרשם ולא מורד שוב' נכשלת. בלי מוטציה הקובץ עובר 72/72.
test/semantic_search: upstream/dev הנוכחי (6693398b7) 688 עברו, 1 נכשלה; הענף 688 עברו, 1 נכשלה. הכישלון זהה בשניהם (semantic_models_test 'מחיקה שנכשלה באמצע משאירה את סימן הבעלות' — הרשאות root בסביבה), לא קשור לשינוי.
dart analyze / dart format נקיים. merge-tree מול upstream/dev הנוכחי נקי. הקובץ לא ברשימת ה-PR הפתוחים.
BODY.md: גוף ה-PR של המחבר בלי שינוי.
