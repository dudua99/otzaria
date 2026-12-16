READY
בדיקה עצמאית (QA) של הענף test/audit-indexing-utils-ta13-16, ראש 992f632c9 (קומיט אחד, רק test/indexing/utils/pdf_indexing_document_test.dart). לא נוספו קומיטים.
כותרת PR: בדיקות indexing/utils: הסרת בדיקה כפולה של סגירת PDF שנפתח באיחור
ההסרה: 'מסמך שנפתח אחרי timeout נסגר בדיוק פעם אחת'. הבדיקה המקבילה '50 פתיחות מאוחרות אינן משאירות מסמכים יתומים' (שורה 484 בענף) מריצה אותו תרחיש עם טענות שוות או חזקות יותר (TimeoutException בכל איטרציה, disposals==1 לכל מסמך, אין טיימרים תלויים).
שלוש מוטציות ב-lib/indexing/utils/pdf_indexing_document.dart, כולן נתפסות בבדיקות שנשארו:
1. `!abandoned && !isCancelled()` → `!isCancelled()` — נכשלות '50 פתיחות מאוחרות…', 'פתיחה חדשה ממתינה לניקוי…', 'כשל סגירה אחרי timeout…'.
2. TimeoutException → StateError (הטענה הייחודית לכאורה של הבדיקה שהוסרה) — נכשלות 6 בדיקות, ביניהן '50 פתיחות מאוחרות…'.
3. סגירה נוספת של מסמך נטוש אחרי דקה — נכשלות '50 פתיחות מאוחרות…' ו-'פתיחה חדשה ממתינה לניקוי…'.
test/indexing/utils: upstream/dev הנוכחי (6693398b7) 72/0/0; הענף 71/0/0 (Flutter 3.50.1).
כיסוי: 2019 שורות lib מכוסות בשניהם; אין שורה של pdf_indexing_document.dart שאבדה (ההבדלים היחידים הם הזזת שורות בקבצים שהשתנו ב-dev מאז בסיס הענף).
dart analyze / dart format נקיים. merge-tree מול upstream/dev הנוכחי נקי. הקובץ לא ברשימת ה-PR הפתוחים. לא הוסר תג issue.
BODY.md: גוף ה-PR של המחבר בלי שינוי.
