READY
‏QA בלתי תלוי ל-7631: לא נדרשו תיקונים, לא נדחפו קומיטים.
ענף: fix/link-preview-report-target-7631 @ 713a8922f (ללא שינוי), על dev e0293da15. merge-tree מול upstream/dev נקי.
כותרת PR: תיקון issue #7631 — דיווח על יעד הקישור מחלונית הקישור הצפה. ‏Refs #7631 (עוגנים בטקסט מפרש — panel_anchor_links — לא כוסו, מוסבר ב-BODY).
הוכחת כישלון על dev: 2 הבדיקות החדשות ב-combined_book_screen_test (קורא משולב + צורת הדף) נכשלות על dev (הכפתור לא נמצא) ועוברות בענף.
סוויטות (-j 1, Flutter 3.50.1 — גרסת ה-CI): test/text_book/view test/widgets test/reports test/book_common/view — ענף 5285/0 נכשלו/0 דילוג; dev 5283/0/0. ההפרש = 2 החדשות.
‏dart analyze + dart format על 6 הקבצים: נקיים. ui_lint: 0 חדשות.
התנגשויות (57 PR פתוחים): קונפליקט חדש אחד בלבד, עם PR #7535 (שלנו) ב-simple_text_viewer.dart — _handlePreviewHover הפך שם לפונקציה פנימית show(); הפתרון שורה אחת: onReportTarget: _reportTargetAction(state, link) בתוך show(). מי שמתמזג שני מעדכן.
סקירת קוד: שימוש חוזר ב-ContextMenuUtils.linkTargetReportAction ו-linkTargetReportContextForText הקיימים (אין זרימת דיווח חדשה); ההקשר נלכד מה-context של הקורא, לא של החלונית שנסגרת לפני הקריאה — נכון. קישור "מקור הסעיף" בצורת הדף הוא קישור אמיתי מהמאגר (declaredSectionSourceForLine), ולכן הדיווח מתאים לו; inline-link מקבל null ואין כפתור — כמו בתפריטים.
הערה קלה (לא חוסמת): הבדיקה מאמתת שהכפתור קיים ושהלחיצה סוגרת את החלונית, אך לא שנפתח דיאלוג הדיווח; הצילום after_2_report_dialog מראה שהוא נפתח באפליקציה האמיתית. המסלול בהערות מוטמעות (commentary_list_items) לא מכוסה בבדיקה.
להחלטת המתחזקים: מיקום הכפתור (קצה שורת הכותרת) — עיצוב, לנתנאל.
בדיקה חזותית: צילומים אמיתיים קיימים (qa-shots/7631-real @ 961e2b237); בדיקה מקומית לא הכרחית.
