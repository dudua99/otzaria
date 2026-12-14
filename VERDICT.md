READY
QA בלתי תלוי (notes/testaudit.md סעיף 4) של test/audit-search-ta6-2 @ 613eca41835e9bcce3db0fe00becbd127fee307f — לא נדחפו קומיטים.
כותרת PR: בדיקות search: חיזוק בדיקה חלשה (1) (נושא הקומיט).
אין שורות REMOVE. שורת FIX-WEAK אחת — המוטציה שוחזרה: SizedBox.shrink() ב-ExternalResultsPositionControl הוחלף ב-SizedBox(width: 10, height: 10). הקובץ הישן: 5/5 עוברות. הקובץ החדש: "בלי ספק חיצוני פעיל הפקד מסתיר את עצמו" נכשלת (4/1).
"מי משתמש היום": תוקן ב-BODY.md — הפקד אינו בהגדרות אלא בסרגל מסך החיפוש המלא (tantivy_full_text_search.dart:593); עדיין מקום אחד. שאר העמודות נכונות.
רק test/ השתנה (קובץ אחד, +4/-1); לא ברשימת testaudit-openprs.txt; שם הבדיקה ללא שינוי.
test/search בענף (flutter 3.50.1, -j 1): 1598 עברו / 4 דולגו / 0 נכשלו — תואם. הקובץ: 5/5.
dart analyze + format: נקי. merge-tree מול upstream/dev 46dd7454f: נקי.
אין החלטות פתוחות. אין צורך בבדיקה ויזואלית.
