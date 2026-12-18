READY
בדיקה עצמאית של ענף test/audit-book-common-report-menu-ta7-22, ראש 951899000 (בסיס upstream/dev 926007d86). לא נוספו קומיטים.
כותרת PR: בדיקות book_common: הסרת בדיקה כפולה בתפריט הדיווח
ההסרה נכונה: הבדיקה שהוסרה (מפרש מספר אישי, אין שורת "דווח על שגיאה") זהה בקלט ובבדיקה ל-context_menu_optional_bloc_test.dart:127 ול-commentary_right_click_selection_test.dart:421.
3 מוטציות ב-lib (return null בשורה 93; isOfficial||isUser בשורה 163; linkTargetReportAction תמיד זמין) — בכל אחת נכשלות בדיקות שנשארו (2–4).
test/book_common (37 קבצים): בסיס 540/0/0, ענף 539/0/0 — שוחזר. כיסוי: 1773 קבצים בשני הדוחות, 0 שורות lib אבדו — שוחזר.
analyze/format נקיים; רק test/ השתנה (7-); הקובץ לא ברשימת הקבצים של PRים פתוחים; git merge-tree מול upstream/dev העדכני (546f08dc0) נקי.
תוקן ב-BODY.md: עמודת "מי משתמש" (נכתב שהפונקציה נקראת מ-simple_text_viewer ומתפריטי הספר — בפועל הקורא היחיד הוא buildCommentaryContextMenu, שמשמש את commentary_list_items, links_list_view ו-pdf_commentary_panel); מספר הקבצים בתיקייה 37 ולא 9; נוספו שלוש המוטציות.
