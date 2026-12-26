READY
QA בלתי תלוי (T2) של prbody/ta1d-g-fix — ענף test/audit-ta1d @ e3e9ac40d (קומיט אחד של T1 על upstream/dev f742cba60). אין קומיטי תיקון.
כותרת הקטע: בדיקות ספר טקסט: חיזוק בדיקת קיצור הדיווח על טעות במפרש
1. חיזוק: המוטציה שוחזרה ב-worktree נפרד — הסרת הקריאה ל-_reportCommentaryError ב-context_menu_utils.dart:459 (התוצאה נשארת handled): הקובץ הישן 15/15 עובר, בענף 3 מקרי #2678 נכשלים (+12 -3).
2. "מי משתמש היום" נכון: reportCommentaryErrorShortcut (context_menu_utils.dart:443) ← commentary_list_base.dart:2519 ו-pdf_commentary_panel.dart:1316.
3. אין דליפת מצב: הבדיקה מאפסת את LibraryProviderManager באמצע, אבל setUp/tearDown של הקובץ מאפסים אותו לפני ואחרי כל בדיקה; Link.clearContentCache לפני הלחיצה מונע המתנה לתוכן ממטמון של בדיקה אחרת.
4. ספירות: test/text_book/view (כולל תת-תיקיות) בסיס 2785/0/0 = ענף 2785/0/0. כיסוי הקובץ לבדו: 3839 → 3874 שורות, 0 אבדו (context_menu_utils.dart 43 → 50).
5. analyze/format נקיים; רק test/; הענף על ראש dev (merge-tree נקי); אף אחד מ-28 ה-PR הפתוחים לא נוגע בקובץ; תג #2678 נשאר.
שינוי ב-BODY: עמודת "בדיקה מקבילה" עודכנה — התאום ב-PDF (pdf_commentary_lazy_list_test:490) חוזק באותה דרך על test/audit-ta7 (f6c0ac881, קטע PDF).
