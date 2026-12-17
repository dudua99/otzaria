READY
QA בלתי תלוי ל-prbody/7022f-fix (תיקון ה-CI של #7649). לא נדחפו קומיטים. הענף fix/report-send-owned-operation-7022 נשאר @ 5b442b93c, וזה גם ה-head של #7649 (פתוח, לא טיוטה).
כותרת ה-PR לא משתנה: תיקון issue #7022 — השליחה שייכת לפעולה שמחוץ לטופס, והטופס נסגר בזמן שליחה. Closes #7022 (ה-issue פתוח).
שחזור: הבדיקה "returning from the app report form refreshes its tab badge" נכשלת ב-73c1601b4 (כמו ב-CI) ועוברת ב-5b442b93c. היא עברה 5 פעמים ברצף.
השורש מאומת: כל ה-pop של AppReportDialog ב-lib (שורות 202, 211, 217, 577, 585) הם בלי ערך. AppReportDeliveryResult( נוצר רק ב-bloc וב-service. לכן ה-pop הסינתטי בבדיקה הישנה לא קיים באפליקציה, והשינוי בבדיקה בלבד נכון. קוד המוצר לא השתנה.
הבדיקה לא נחלשה. היא עוברת עכשיו במסלול האמיתי: מילוי הטופס, "שמור בתור", AppReportService והטופס נסגר מעצמו.
מוטציות: (1) ‏_refresh ב-app_reports_panel מתעלם מהתוצאה: נכשלת. (2) ‏showAppReportDialog מחזיר null: נכשלת רק כשמשנים את שורה 75 (return result כשאין navigator לחלון). רק בשורה 78 (המסלול עם הודעה) היא שורדת, כי ב-harness הזה אין AppWindowKeys navigator והפונקציה יוצאת בשורה 75. מסלול ההודעה מכוסה ב-app_report_send_operation_test. זה דיוק קטן לניסוח ב-BODY, לא פגם.
סוויטות (‏flutter test -j 1 test/settings test/app_report test/reports):
- dev e0293da15: ‏+2035 ~2 -2
- ענף 5b442b93c: ‏+2029 ~2 -2 (הבסיס שלו 389c137e4, כמו שהמפיק דיווח)
- הענף ממוזג עם e0293da15: ‏+2041 ~2 -2 (= 2035 + 6 החדשות)
שני הכשלים זהים בכולם: personal_books_import_service_test ו-orphan_library_service_test. אלה בדיקות הרשאת כתיבה שנכשלות כ-root.
dart analyze ו-dart format על 11 הקבצים שנגעו: נקי. ui_lint --check: 0 חדשות. אין שינוי ב-tool/ או ב-docs/.
קונפליקטים: מיזוג עם upstream/dev e0293da15 (28 קומיטים קדימה) נקי. מול 55 ה-PR הפתוחים: אין קונפליקט חדש לעומת dev.
אין הגדרה חדשה ואין שינוי ויזואלי, ולכן אין צורך בבדיקה חזותית.
BODY.md: גוף ה-PR של המפיק, ובסעיף "תיקון CI" נוספו המספרים מול dev הנוכחי.
