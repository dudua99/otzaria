READY
QA עצמאי לענף test/audit-indexing-repository-ta13-15. ראש חדש 9a3d0e282: קומיט QA אחד על fdac8c049, ובסך הכול 5 קומיטים על upstream/dev 7ebeda0f2.
כותרת PR: בדיקות indexing/repository: איחוד כפילות וחיזוק בדיקת טביעה
תיקון QA (קומיט 9a3d0e282): ההסרה של 'whenIdle includes preflight before the first indexed book' (c58feac06) זהה אות באות להסרה בענף test/audit-indexing-ta13-6, שכבר READY ועבר QA. לכן ההסרה בוטלה כאן, indexing_lifecycle_test.dart זהה עכשיו ל-dev, והשורה הוסרה מה-BODY. כך אין שני PR עם אותו שינוי.
- איחוד (attached_library_index_test): אותו קלט, והטענה המאוחדת היא הקבוצה המדויקת {db:lib-a:99, db:gone:5}, כך ששלוש הטענות הקודמות נשמרו.
- חיזוק (library_batch_indexing_test): המוטציה שוחזרה, contentFingerprint(text: bytes) → const [] ב-indexing_repository.dart:2773. הבדיקה הישנה עוברת (36/36), החדשה נופלת. בלי מוטציה הקובץ החדש עובר.
- test/indexing/repository: בבסיס 7ebeda0f2 ‏335/0/0, בענף 334/0/0 (‎−1, המקרה שאוחד).
- כיסוי: האיחוד מריץ את אותו קלט, והחיזוק רק מוסיף קריאות, לכן אין שורה שיכולה לאבד כיסוי. דיווח המתקן (6043 בשני הצדדים) לא הורץ מחדש.
- analyze ו-format נקיים. רק test/. אין קבצים מרשימת ה-PR הפתוחים. merge-tree נקי מול upstream/dev 6693398b7 ומול ענף ta13-6.
