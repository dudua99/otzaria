READY
LIBRARY: Otzaria/SeforimLibrary — patch ב-patches/ נגד otzaria @ 58f3b91 (2 קומיטים: בדיקה e1bf655, תיקון c0d8a00). Refs Otzaria/otzaria#8094.
- אונקלוס: אין מה לתקן. ב-v44 לחמשת הספרים יש כבר מבנה Parasha עם 7 עליות לכל פרשה. הקוד של dev (loadInlineSectionMarksForTesting על v44) מזריק 84/77/70/70/77, זהה לחומש. המדווח על 0.9.98+99803 בלי #7144 (PR #7228), ולכן לא רואה עליות בכלל.
- "מקרא": אין ספר בשם הזה. הכוונה לחומש, שכבר עובד ב-dev, חוץ מוזאת הברכה.
- נמצא באג נתונים אמיתי: דברים / וזאת הברכה — רק ראשון ושביעי (גם ב-v42). הסיבה: ב-Sefaria Deuteronomy.json ההפניות 1–6 עם מקף בינוני (U+2013); citationRangeStart מפצל רק לפי '-' → נפילה ל-33:1 שכבר תפוס → נזרקות. בכל הייצוא (6,674 schemas, תג v44 2026-12-17_17-12-50085246524-1) יש רק 6 הפניות כאלה, כולן כאן.
- תיקון: שורה אחת ב-SefariaAltTocBuilder.resolveLineForCitation (en dash → '-'), רק במבנים החלופיים; מסלול הקישורים לא שונה. צפוי ב-delta: +5 alt_toc_entry בדברים + line_alt_toc, בלי שינוי בספרים אחרים (לא הורץ build מלא).
- בדיקה: SefariaAltTocEnDashRangeTest נכשלת לפני ([ראשון, שביעי], כמו v44) ועוברת אחרי. :sefariasqlite:jvmTest: ענף 1404/1404, בסיס 1403/1403.
- עקיפות סביבה מקומיות (לא בפאץ'): mirror ל-Maven Central, הסרת Android plugin + stub ל-Stable, JDK Temurin 25.
- יונתן / ירושלמי על התורה: אין להם מבנה פרשה בספריא; גזירה מהחומש = שינוי נפרד (לא בוצע, לא נדרש בבקשה).
- אין שינוי באפליקציה, אין הגדרה חדשה. אין PR פתוח על זה ב-SeforimLibrary / otzaria-library.
