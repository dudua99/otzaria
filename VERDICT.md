READY
QA עצמאי לענף test/audit-utils-root-ta5-13, ראש 6613c8527 (4 קומיטים על 8e7cad385, קובץ אחד לכל קומיט). לא נוספו קומיטים.
כותרת PR: בדיקות utils: הסרת כפילות ואיחוד בדיקות חוזרות
- ההסרה (toc_parser_test.dart:205): המוטציה \s+ → \s* ב-toc_parser.dart:15 שוחזרה. בקובץ החדש נופלות שתי בדיקות האורקל (‎:237 ו-‎:280), כך שהבדיקה המקבילה אכן מכסה את המסלול. הבדיקה שהוסרה נופלת גם היא תחת אותה מוטציה.
- שלושת האיחודים: כל קלט וכל ציפייה נשמרו (נבדק בקריאת ה-diff). המוטציות שוחזרו: בלי trim ב-book_link_builder.dart:124, הבדיקה המאוחדת של copy_direct_link נופלת. linkSelectedLine: initialIndex ב-book_open_coordinator.dart:271, הבדיקה המאוחדת של external_action_dispatcher נופלת.
- "מי משתמש" נבדק ב-git grep. isHiddenOrSystem: 3 קוראים. buildDirectLinkSubmenuEntries: ‏1. dispatchOpenBookAction: ‏1. ל-parseEntriesFromContent יש 6 קוראים ולא 5 — תוקן ב-BODY.
- test/utils, Flutter 3.50.1: בבסיס 8e7cad385 ‏2647/0/46, בענף 2641/0/46. שוחזר (‎−6).
- כיסוי test/utils: 15904 שורות בשני הצדדים, אותה קבוצה. שוחזר.
- analyze ו-format נקיים. רק test/. אין קבצים מרשימת ה-PR הפתוחים, ואין תגי issue בשורות שהוסרו. merge-tree מול upstream/dev 6693398b7 נקי. הקבצים שנבדקו על dev העדכני: 59/59 עברו.
