READY
ענף ל-PR: test/audit-external-catalog-ta13-21b, ראש b9be53398. זה ענף חדש ונקי של QA: שני קומיטים על upstream/dev a25131627, קובץ אחד, 5+/29-.
‼ אסור לפתוח PR מהענף המקורי test/audit-external-catalog-ta13-21 (c55c73750). הוא מכיל 44 קומיטים מעל dev ונוגע ב-35 קבצים. 42 מהקומיטים שייכים לאצוות ביקורת אחרות (plugins/services, tabs, indexing, utils/toc_parser ועוד), וכנראה נוצר מענף עבודה מקומי ולא מ-dev. ב-VERDICT של המתקן כתוב "שני קומיטים", וזה לא נכון.
התיקון: cherry-pick של שני הקומיטים של האצווה (f62a9a43e ו-c55c73750, הם 238168962 ו-b9be53398) על upstream/dev. לא היה force-push. הענף המקורי נשאר כמו שהוא.
כותרת PR: בדיקות external_catalog: הסרת בדיקה כפולה וחיזוק בדיקה חלשה
1. ההסרה (:1046 'getHebrewBooksByIds מחזיר רק את המזהים המבוקשים'): המקבילה היא :1655 'טעינת הקטלוג שומרת על מיפוי...', עם getHebrewBooksByIds([9, 8]) ובדיקה של כל השדות. מוטציה: ב-_queryBooks נכנסים למסלול המזהים רק לקבוצה ריקה, ולכן רשימה לא ריקה טוענת את כל הטבלה. :1655 נכשלת.
2. החיזוק (:1075, קבוצה ריקה): נוספה שורה לטבלה. מוטציה: idList.isNotEmpty בשורה 866. הקובץ הישן עובר (64/64), והבדיקה החדשה נכשלת.
משתמשים בייצור (נבדק ב-git grep): file_system_data_provider.dart:251, plugin_external_book_loader.dart:43. נכון.
test/external_catalog + test/dependencies, Flutter 3.50.1: בבסיס 65/0, בענף הנקי 64/0. שוחזר.
analyze ו-format נקיים. merge-tree נקי. הקובץ לא ברשימת ה-PR הפתוחים.
BODY.md: גוף המתקן, עם ה-SHA של הענף הנקי.
להחלטת המתאם (מהמתקן): להוסיף את test/external_catalog/ ואת test/dependencies/ לטבלת האזורים.
