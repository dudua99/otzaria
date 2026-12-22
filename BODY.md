(אין PR — ראו VERDICT. ניתוח: מה נדרש בשרת ובחוזה לדיווח "קישור חסר כאן".)
SERVER: דיווח "קישור חסר כאן" שיגיע לאוצריא (גם בספרי ספריא) דורש סוג דיווח חדש בחוזה ובשרת. אי אפשר לממש אותו נכון בצד הלקוח בלבד.
הראיות (upstream/dev f4a5074dc + feat/link-report-no-target-7976):
- החוזה (packages/otzaria_report_contract) מכיר 3 סוגים: free_text, text_correction, link_target.
- הניתוב לספריא נקבע לפי source_folder שמכיל 'sefaria' (direct_error_report_service.dart:479-483, "זהה לניתוב המייל בשרת getEmailRecipients"). רק link_target יוצא מהכלל הזה.
- דיווח טקסט חופשי חסום בכוונה לדיווחי ספר: test/reports/no_free_text_report_test.dart, "דיווח על טעות בספר נשלח רק כהצעת תיקון מובנית". text_correction מספר מספריא נשלח לספריא, וזו בדיוק התלונה של Y-PLONI ב-16.12.
- link_target דורש link_context של קישור קיים: targetBook.title/path, targetLines ו-connectionType הם חובה (link_target_report.dart _validateContext). בקישור חסר אין יעד. מילוי יעד מזויף היה מטעה את העורך ואת ה-digest שהאתר מאמת מול הפיקסצ'ר המשותף.
מה צריך כדי לממש (הצעה, לפי הדפוס של link_target מ-#4614, שהיה 47 קבצים):
1) בחוזה: report_kind 'missing_link' עם missing_link: {version, sourceBook (כמו ב-link_context), sourceLines first/last, sourceReference, selectedText (חובה, עד 20000), selectionStart/End ב-utf16 על visible_text_with_notes, proposedTarget (רשות, עד 2000)}; digest ופיקסצ'ר משותף; README.
2) בשרת/אתר: לקבל את הסוג, לנתב תמיד לאוצריא (לא לפי source_folder), ולהחזיר missing_link_supported:true. כך הלקוח לא יסמן כנשלח מול שרת ישן, כמו link_target_supported.
3) בלקוח: פריט "קישור חסר כאן" בתת-התפריט "דווח על שגיאה" (reader_context_menu.dart buildReportMenuEntry), פעיל רק עם טקסט מסומן; טופס בחלון הקיים (שדה יעד רשות + הסבר + אימייל); kind תור מוגן חדש (כמו pending_link_targets); גיבוי; סקריפטי שליחה; עריכה בניהול הדיווחים.
4) במעדכן האופליין: גרסה שמכירה את ה-kind (עד אז רק סקריפט שליחה).
ההחלטה על החוזה ועל פריסת השרת צריכה לבוא לפני הלקוח. לא נכתב קוד. אין הגדרה חדשה. Refs #7372.
