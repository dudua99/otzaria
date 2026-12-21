READY
QA בלתי תלוי ל-7959: ענף fix/selection-toolbar-follower-finite-7959 @ 295a6ea81 (ללא קומיטים מה-QA; 2 קומיטים מעל upstream/dev a1ec75174 — dev לא זז).
כותרת PR: תיקון issue #7959 — סרגל הבחירה מוסר כשהעמוד יוצא מהמסך. Fixes #7959.
fail-on-base: הבדיקה offscreen_selection_toolbar_test על dev זורקת "Matrix4 entries must be finite" (נכשלת); בענף 1/1.
התיקון: OffscreenSelectionToolbarGuard קורא ל-ContextMenuController.removeAny() רק במעבר מוצג→מחוץ-למסך, בשני ה-PageView (עמודים ראשיים, כרטיסיות עיון). שורש ולא עטיפה: לא נבנה follower מחוץ למסך, אין try/catch סביב ציור. הבחירה נשמרת.
בדיקות -j 1 (test/navigation test/tabs test/widgets/selection test/text_book/view/selection): ענף 2014/-1; dev 2013/-1 (בלי התיקייה החדשה). אותו כשל בשניהם: navigation_repository_test "מסד שאינו קריא" (root).
analyze/format נקיים; ui_lint 0 הפרות חדשות. merge-tree: dev נקי; מול כל ה-PR-ים הפתוחים (כולל 7998/7999/8003/8004) אין התנגשות חדשה.
סקירה: ContextMenuController.removeAny סוגר רק את התפריט היחיד של ContextMenuController (בכל רגע אחד). שימוש נוסף באפליקציה: talmud_daf_view.dart:415 — תפריט שלו ייסגר אם העמוד שלו יוצא מהמסך, וזה רצוי. תפריטי ההקשר של האפליקציה (otzaria_context_menu, OverlayEntry) לא מושפעים. במגע: סרגל של עמוד שיצא לא חוזר מעצמו — לחיצה ארוכה מציגה אותו שוב; לא נאבד סרגל בעמוד המוצג.
מסלול ב: לא שוחזר גם ב-QA. ניתוח (לא מאומת): אזורי הבחירה של המפרשים עוטפים את כל ה-ListView (commentary_list_base.dart:2497), כך שה-leader גלוי; ה-follower הבעייתי במסלול ב הוא כנראה של כרטיסייה שיצאה מהמסך כשהקישור העביר כרטיסייה — וזה מכוסה בשומר של ReadingScreen.
release: לא נבדק. ה-assert רק ב-debug; ב-release הסרגל בדסקטופ ריק, כך שסביר שלא נראה דבר — לא אומת.
אין שינוי ויזואלי (הסרגל שהוסר ריק בדסקטופ) — נכון; אין צורך בצילומים.
בדיקה ידנית מומלצת (Linux debug): מסלול א מהדיווח — המסך מגיב, הבחירה מסומנת, קליק ימני פותח תפריט.
