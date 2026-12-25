READY
QA קבוצה (T1, 25.12 19:35Z) של prbody/ta1b-g-fix העדכני — ענף test/audit-ta1b, ראש b1c033244 (מיזוג upstream/dev 6aa6162c1 + 7 קומיטים חדשים על ea8f76c84). לא נוספו קומיטים; BODY.md זהה לשל היצרן.
כותרת הקטע: בדיקות ספרי טקסט: חיזוק בדיקות חלשות והסרת כפילויות
שורה 1 עברה QA ב-11:12Z (לא השתנתה). כאן שורות 2–10. כל המוטציות שוחזרו בעותק נפרד של הקוד, הבדיקות הישנות מ-dev לצד בדיקות הענף:
חיזוקים — בכל אחת הישנה עוברת והחדשה נכשלת:
  2 מחיקת resetInlineNotesStateForNewBook() מ-LoadContent; 4 ‎\S+‎ → ‎[^ ]+‎ (הישנה נכשלת רק דרך בדיקות #3727 כמתואר); 5 בטקסט בלי מילים מוחזר ''; 6 lastIndexOf בחיפוש הכללי; 7 indexOf בלי lineStart; 9 ‎if (opened)‎ → ‎if (true)‎.
הסרות/איחוד — בכל אחת בדיקה שנשארה נכשלת:
  3 (page_shape, 4 הסרות, 5 מוטציות ב-commentatorBaseName): "על" מוחזר שלם; בלי הסרת שם הספר; בלי מילה משותפת → המילה הראשונה; הלולאה מסירה את כל המילים; בלי השמירה על שם זהה לשם הספר. הבדיקות המקבילות קוראות לאותה עטיפה (PageShapeSettingsManager.extractBaseCommentatorName) באותם קלטים.
  8 (איחוד): הקשר בלי מילים במסלול המוצלח (wordsBefore/After = 0) — הבדיקה המאוחדת (:650) נכשלת.
  10: גובה שלילי לדיאלוג בלי עורך תיקון — בדיקת #3615 ו-4 בדיקות הסגירה; כותרת אחרת — "לא קורס במסך צר".
"מי משתמש" (נבדק ב-git grep): resetInlineNotesStateForNewBook ב-LoadContent (text_book_bloc:947); commentatorBaseName דרך page_shape_settings_manager:380 ו-category_commentators_service; resolveSelectionContext/buildContextAroundSelection ב-error_report_dialog:1121/:1129. נכון.
ספירות שוחזרו: text_book/bloc + view (שורש) + view/page_shape בסיס 6aa6162c1 ‏2284/0/0 → ענף 2278/0/0. כיסוי: אף שורה לא אבדה ב-text_book_bloc, error_report_dialog, commentator_name_matching, page_shape_settings_manager; הפרשים רק בקוד רקע תלוי-תזמון (לוח שנה, מסד התוספים, app_paths) — error_report_dialog_test לבדו: כיסוי זהה בבסיס ובענף (69 → 67 בדיקות).
analyze — אין בעיות; dart format --set-exit-if-changed נקי על 4 הקבצים; רק test/; אין תגיות issue בשורות שהוסרו.
התמזגות: merge-tree מול upstream/dev 0d913ce4e נקי. PR-ים פתוחים (36): אף אחד לא נוגע בקובצי הבדיקה. #8224 (commentator_name_matching), #8079 (error_report_dialog — רק דיווח קישור), #8213/#7939/#7528/#6319/#6220/#3036 (text_book_bloc) — לא נוגעים בפונקציות שהבדיקות שחוזקו בודקות; אין התנגשות.
