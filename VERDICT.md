READY
QA עצמאי לענף test/audit-utils-root-ta5-14, ראש a117c0544 (קומיט אחד על 8e7cad385). לא נוספו קומיטים.
כותרת PR: בדיקות utils: איחוד בדיקות חוזרות ב-text_manipulation_test.dart
- האיחוד: שלוש הבדיקות קראו ל-replaceHolyNames('ויגביהוהו') בשלושה סגנונות. הבדיקה המאוחדת עוברת על HolyNameStyle.values, כלומר כל הקלטים נשמרו ונוספו סגנונות. לא אבדה אף טענה.
- המוטציה שוחזרה: הסרת if (!_hasHolyNamePrefixBeforeMatch…) continue; ב-text_manipulation.dart:2600 (‎2604 ב-dev העדכני). הבדיקה המאוחדת נופלת, וגם הבדיקה המקבילה ‎:1189.
- text_manipulation_test.dart: בבסיס 167 עברו, בענף 165 (‎−2, תואם 2647→2645 בתיקייה). כיסוי הקובץ: 1523 שורות בשני הצדדים, אותה קבוצה.
- analyze ו-format נקיים. רק test/. הקובץ אינו ברשימת ה-PR הפתוחים. merge-tree מול upstream/dev 6693398b7 נקי.
- למתאם: הענף test/audit-utils-root-ta5-4 (אצווה קודמת, עדיין לא ב-dev) משנה גם הוא את text_manipulation_test.dart. merge-tree בין שני הענפים נקי, אז אין התנגשות.
BODY.md: גוף ה-PR של המתקן, בלי שינוי.
