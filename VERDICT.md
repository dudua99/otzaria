READY
QA של hover8606: ‏#8620 מעל #8606. ענף wip/hover-8605-on8606 @ 43514c652 (בסיס 8d19794b0a = ראש #8606).
תקלה שנמצאה: talmud_daf_strategy.dart לא התקמפל (Undefined name 'AppTokens'), כי #8606 הסיר את theme_exports.dart. תיקנתי ב-commit נפרד, אבל לפני שדחפתי, המתאם כבר החליף את commit התיקון ב-43514c652, שמוסיף את אותו import. ההבדל היחיד הוא סדר שורת ה-import, ולכן ה-commit שלי לא נדחף. הענף נשאר כמו שהמתאם דחף אותו.
diff מול #8620 ‏(bb4abae50): זהה, חוץ מהשורה import app_tokens.
כותרת PR: תיקון issue #8605 — ריחוף על הערה אישית בצורת הדף מציג אותה. Fixes #8605.
בדיקות (-j 1, ‏tzurat_hadaf + commentary_pane + text_book_bloc + compact_spacing): בענף 806/8 דולגו/0 נכשלו, בבסיס 803/8/0. שתי בדיקות הענף לא מתקמפלות בבסיס.
flutter analyze של כל הפרויקט: נקי. format נקי. ui_lint: 0 חדשות, baseline לא השתנה. merge-tree מול dev f7585107a: נקי. אין הגדרה חדשה.
המשמעות מול החלונית המשותפת (CommentaryPaneController / ReaderCommentaryPane):
- לחיצה על ההערה בזמן שהחלונית מוצגת: pointerDown מאפס את הריחוף (scheduleHide), ואז _openNote פותח את לשונית ההערות (_pane.showBookNotes). תנועה הבאה מעל ההערה מציגה שוב.
- חלונית פתוחה או סגורה: הריחוף שייך ל-pager, ולא לחלונית. בפועל עובד בשני המצבים (צילומים).
- מעבר דף: _highlightsChanged שולח רשימה ריקה וסוגר. יציאה מה-pager אל החלונית: onExit סוגר. ‏dispose מבטל את הטיימר וסוגר בחלון שבו החלונית הוצגה.
- מקום משותף לריחוף: אין ב-#8606. ב-ReaderCommentaryPane וב-CommentaryPaneController אין קוד ריחוף. אותו דפוס (Timer(hoverPreviewDelay) → showPersonalNotesPreview → openNoteLink) כתוב כבר 3 פעמים: combined_book_screen.dart:775/842, simple_text_viewer.dart:961/1028, panel_anchor_links.dart:158/160. ‏#8620 מוסיף רביעי. קיצור דורש helper משותף חדש מחוץ להיקף, ומתאים ל-PR המשך.
- הערה, לא חוסם: קישור בתוך ההערה בחלונית הריחוף גולל ב-tab.lines.scrollToLine. לשונית ההערות עצמה (TabbedCommentaryPanel._handleNoteNavigation) גם מסמנת את השורה. כך זה גם ב-#8620 על dev.
צילומים אמיתיים (לינוקס, v45, בראשית א:כט): qa-shots/8605-on8606 @ dd74ad670. בשני המצבים popupTitle=1 popupNoteText=1. בלי ריחוף: 0. ההפרש מול "מחוץ" הוא 30985 פיקסלים בתיבה 390x80, כמו בצילומים הקודמים של #8620. לא פתחתי את התמונות.
