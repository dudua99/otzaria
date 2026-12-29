READY
אבחון בלבד (שלב 3 ב-notes/crash29.md), Refs #8458: מקרה בקוד שלנו לא הוכח.
ענף: fix/syscommand-hang-diag-8458 @ 8c8ada219, מבוסס על upstream/dev 26b643ca2, 2 קומיטים (בדיקה ואז תיקון).
כותרת ה-PR: תיקון issue #8458 — רשומת תקיעה מציינת פקודת מערכת ושרשרת המתנה
מה הוכח ב-windows-2025 (workflow זמני; המקור והתוצאות ב-wip/fix-hang8458. ⚠️ הענפים tmp/probe8458-1..4 לא נמחקו: ה-proxy חוסם מחיקת ענפים (git push --delete ו-API). צריך למחוק אותם מקומית):
- popup בבעלות החלון הראשי, שה-thread שלו (מתהליך אחר או מאותו תהליך) אינו שולף הודעות, חוסם את SC_MINIMIZE, SC_MAXIMIZE ו-SC_RESTORE (מהגדלה) לכל משך התקיעה, עם ה-stack של הדיווח, ו-IsHungAppWindow מחזיר TRUE. WS_CHILD מתהליך אחר אינו חוסם.
- WebView2 158 לא חסם אף פקודה. נבדק במצב חלון ובמצב composition, עם השהיה של הדפדפן, של ה-GPU, של ה-renderer ושל כולם יחד, עם renderer עסוק, ועם תפריט הקשר, select ו-tooltip פתוחים (אלה שייכים לחלון של הדפדפן ולא לחלון שלנו). ההשערה לא אומתה.
- ב-runner אין חלון בבעלות החלון הראשי ב-thread אחר.
השינוי: שתי שורות חדשות ברשומת App hang, Last system command ו-UI wait chain. השרשרת נאספת ב-WCT ב-thread נפרד, עד שנייה, ואף פעם לא על ה-thread הראשי. אין טקסט של הודעות ואין כותרות של חלונות.
בדיקות:
- test/windows/ui_wait_chain_test.cpp: על הענף ב-windows-2025 8/8 (הפקודה המדויקת של צעד ה-CI), ב-Linux 6/6. על הבסיס לא מתקמפלת.
- הרצה מקצה לקצה של hang_monitor.cpp האמיתי, עם דגלי ה-runner: errors.txt קיבל את שתי השורות.
- בדיקות Dart קשורות: ענף 38/38, בסיס 38/38.
- tool.ci.test_checkout_flutter_sdk: עובר בשניהם.
שני צעדי CI חדשים ב-flutter_tests.yml, ב-job של Analyze (Linux) וב-job של Windows (MSVC), באותה תבנית כמו activation_gate.
התנגשויות: merge-tree מול 62 ה-PR הפתוחים לא מראה אף התנגשות חדשה לעומת dev.
עדיין לא נבדק: בניית האפליקציה המלאה ל-Windows (קומפלו רק hang_monitor.cpp ו-ui_wait_chain.h). צעד ה-Windows build של ה-CI יבדוק את flutter_window.cpp (שורה אחת).
לבדיקה מקומית, לא חובה: למזער את האפליקציה כשחלון אחר בבעלותה תקוע, ולראות את השורות ב-errors.txt.
