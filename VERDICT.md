READY
7004rq: כל 11 הממצאים של ה-QA טופלו בענף refactor/unified-context-menu-7004r. אין שינוי בהתנהגות.
ענף: refactor/unified-context-menu-7004r @ 025b4c7d6. נוספו 3 קומיטים מעל 96e775136, בלי rebase ובלי force push.
- e53eb317b: בדיקות קיבוע. גופן האייקון ב-describeContextMenu (1). רשם לכל callback ב-PDF ולחיצה על כל פריט (2). תת־תפריט קישורים ריק ב-PDF (3). שורת האייקונים של מפרש (5).
- 0f21fd595: הבונים המשותפים עברו ל-lib/book_common/utils/reader_context_menu.dart (10). ContextMenuUtils.buildCommentaryContextMenu בונה את שורת האייקונים דרך buildReaderActionsRow (5).
  שינויי שמות (2, 6): buildReaderIconRow נקרא עכשיו buildTextBookActionsRow; onSearchAllBooks / onSearchInBook; commentatorsRefreshStream.
  buildReaderLinksMenuEntry בוטל והוחלף בקבועים kReaderLinksMenuLabel/Icon (7). פריט הדיווח בצורת הדף חזר ל-reportBook ?? state.book (4). הערות קוצרו או נמחקו (8).
- 025b4c7d6: הקישורים של PDF נבנים דרך buildParagraphLinksMenuChildren, ופריט החלונית והמפריד נשמרים כשאין קישורים (3). הפרמטרים removeNikud ושני האחרים הפכו לאופציונליים (7).
בדיקות הקיבוע (24) עוברות על dev 78925e2d5 ועל הענף. לפני התיקון, בדיקת התת־תפריט הריק של PDF נכשלה בענף, וזה מאשר את ממצא 3.
146 קבצי בדיקה קשורים, -j 1: בענף 1492 עברו / 0 נכשלו; ב-dev 1492 עברו / 0 נכשלו.
analyze ו-format נקיים. ui_lint: ‏86 הערות, זהה ל-dev.
merge-tree נקי מול dev הנוכחי e44bc1dd6.
התנגשויות מול 44 ה-PR הפתוחים: אין חדשה. #7026, #7019, #6918 ו-#6362 נוגעים באותם קבצים ומתמזגים נקי. אף PR לא מוסיף שימוש בשמות שהוסרו.
שורות ב-lib: ‏420 נוספו ו-391 נמחקו (נטו +29; לפני כן +44). מטרת "נטו אפס" לא הושגה: הקובץ החדש כולל imports ותיעוד, ובצורת הדף רוב ה-diff הוא הזחה מחדש.
ממצא 9: שתי חריגות מ-docs/agent_ui_reference.md (book_search בצורת הדף; link של Otzaria בקישור ישיר) נרשמו בגוף ה-PR כהחלטות ל-Y-PLONI. ההתנהגות לא שונתה.
צילומים: לא צולם מחדש, כי בדיקות הקיבוע מוכיחות שהתפריטים לא השתנו. הצילומים הקיימים ב-qa-shots/7004r-real תקפים.
כותרת ה-PR: "ריפקטור: תפריט ההקשר של ספרי טקסט ו-PDF נבנה ממקור אחד". Refs #7004.
הערה: worker אחר החזיק claim/qa-7004r (23:01Z) על אותו ענף. הדחיפות שלי היו fast-forward, ולא נדחפה לענף שום עבודה נוספת מלבד שלי.
