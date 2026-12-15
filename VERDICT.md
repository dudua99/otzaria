READY
QA בלתי תלוי ל-ta5-4, לפי notes/testaudit.md סעיף 4.
ענף: test/audit-utils-root-ta5-4 @ fd87e8399. בסיס 04dd3bb51. לא נוספו קומיטים.
כותרת PR: בדיקות utils: הסרת כפולות וחיזוק בדיקות חלשות
6 הסרות: כל אחת נקראה מול הבדיקה המקבילה, והמקבילה שווה או חזקה ממנה. מוטציות ל-4 הסרות: talmud (הקובץ נתקע ונעצר; בלי מוטציה הוא עובר), תווית 'מפרשים' (5 נכשלות), תפריט ריק (2), אייקון Word (9).
חיזוקים: הבדיקה הישנה עוברת והחדשה נכשלת בכל המוטציות שצוינו: text_manipulation ×3, move_directory, highlight. otzar_utils נבדק בקריאה (skip).
test/utils: בענף 2639 עברו ו-47 דולגו, בבסיס 2646 עברו ו-46 דולגו. 0 נכשלו. תואם לטבלה.
תיקון קטן ב-BODY: בשורה 4 הקוד הנבדק הוא computeHighlightRanges שב-utils/text/text_manipulation.dart, ולא "highlight_match_policy.dart (לא נמצא)".
רק test/ שונה. אין קובץ מ-openprs, ולא הוסרו תגיות issue. analyze ו-format נקיים. אין התנגשות עם upstream/dev.
אין החלטות פתוחות, ואין צורך בבדיקה חזותית.
