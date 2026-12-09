NOT READY
הוחלף ע"י 7004rq: הרכז הוסיף לתור את 7004rq (11 ממצאי QA לתיקון באותו ענף) ועובד אחר כבר תפס אותו. ה-QA הזה בלתי תלוי ולא דחף קומיטים. ה-PR ייפתח רק אחרי 7004rq.
ענף: refactor/unified-context-menu-7004r @ 96e775136 (בלי שינוי). BODY.md כאן הוא העותק מ-7004r-fix, ו-7004rq יחליף אותו.
תוצאת הבדיקה העצמאית (קריאה שורה אחר שורה של שלושת התפריטים מול upstream/dev):
- צורת הדף, טקסט ראשי: אותו סדר בדיוק (שורת אייקונים, העתק בתור, קו מפריד, חיפוש, מפרשים, קישורים, מקור ואחים, מילון, קו מפריד, סימניה, דיווח, קו מפריד, העתקת פסקה, תוספים). commentatorItems ריק תמיד בטקסט הראשי (נבנה רק כש-!isMainText).
- צורת הדף, עמודת מפרש/הערות: זהה. התנאי `!isMainText && entries.isNotEmpty` הפך ל-`entries.isNotEmpty` בענף שמגיעים אליו רק כש-!isMainText.
- תצוגה משולבת: זהה, כולל סדר החישוב (sourceEntry מחושב לפני, ו-sibling נבנה אחרי הקישורים, כמו קודם).
- PDF: זהה. paragraphLinksMenuVisibleLinks(links, null) מחזיר את הרשימה כמו שהיא. ההבדל היחיד: כשאין קישורים ו-showOpenLinksPaneEntry=true, הילדים היו [פתח בחלונית, קו מפריד] ועכשיו []. אבל הפריט מושבת (enabled=false), ו-_buildSubmenuEntry ב-otzaria_context_menu לא קורא ל-childrenBuilder של פריט מושבת, ולכן אי אפשר להגיע לזה. זהה לממצא 3 של 7004rq.
- צורת הדף, טקסט ראשי: הדיווח לפי state.book במקום widget.reportBook ?? state.book. בטקסט הראשי (page_shape_screen.dart ~1420) לא מועבר reportBook, ולכן אין שינוי בפועל. זהה לממצא 4 של 7004rq.
בדיקות (152 קבצים שמייבאים את הקבצים שנגעו בהם, flutter test -j 1, ‏Flutter 3.50.1): ענף ‎+1573 ‎-2; בסיס 78925e2d5 עם בדיקות הקיבוע ‎+1573 ‎-2. שני ה-"-2" זהים בשניהם: קבצי fixture בלי main ‏(test/pdf_book/support/pdf_reader_position_fixture.dart, ‏test/support/issue6516_notes_marker_fixture.dart) שנכללו בטעות ברשימה. אין כשל אמיתי.
בדיקות הקיבוע עוברות גם על הבסיס (בלי הריפקטור) וגם על הענף.
analyze נקי; format: 0 שינויים ב-8 קבצים; ui_lint: אותו פלט כמו בבסיס.
התנגשויות: merge-tree מול upstream/dev הנוכחי (e44bc1dd6) נקי. מול 46 ה-PR הפתוחים אין התנגשות חדשה (רשימת הקבצים המתנגשים זהה לזו של upstream/dev).
המלצה: להמשיך ב-7004rq. אין צורך בצילומים נוספים, כל עוד התפריטים לא משתנים.
