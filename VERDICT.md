READY
7022f: ה-CI של #7649 תוקן. הבעיה הייתה בבדיקה, לא בהתנהגות. נוסף קומיט אחד בדחיפת fast-forward לאותו ענף.
ענף: fix/report-send-owned-operation-7022 @ 5b442b93c (קודם 73c1601b4; 4 קומיטים מעל 389c137e4).
שורש: הבדיקה "returning from the app report form refreshes its tab badge" סגרה את הטופס ב-pop עם AppReportDeliveryResult סינתטי. מאז 0437f6516, ‏showAppReportDialog מחזיר את התוצאה מה-bloc ולא את ערך ה-pop.
בדקתי את כל הקוראים ל-showAppReportDialog ואת כל AppReportDeliveryResult( ב-lib: אף קוד לא סוגר את הטופס עם תוצאה. ההתנהגות למשתמש (רענון המונה ושורת התור אחרי שליחה או שמירה בתור) תקינה, ולכן לא שיניתי קוד מוצר.
הבדיקה עוברת עכשיו במסלול האמיתי: מילוי הטופס, "שמור בתור", AppReportService אמיתי, והטופס נסגר מעצמו. הבדיקה לא נחלשה. שתי מוטציות מכשילות אותה: ‏(1) _refresh ב-app_reports_panel מתעלם מהתוצאה; (2) showAppReportDialog מחזיר null.
סוויטות (test/settings + test/app_report + test/reports, ‏-j 1): בסיס 2023/2 דילוגים/2 כשלים, ענף 2029/2/2. שני הכשלים זהים בשניהם: בדיקות הרשאת כתיבה שנכשלות כ-root.
מיזוג עם upstream/dev הנוכחי e0293da15: נקי. test/settings/dialogs + test/app_report ‏708/0.
flutter analyze (כל הפרויקט) נקי, dart format נקי, ui_lint --check: 0 חדשות.
ארבעת הממצאים של Y-PLONI עדיין מטופלים, כי קוד המוצר לא השתנה.
BODY.md: נוסף סעיף "תיקון CI" ומספרי הסוויטה.
אין הגדרה חדשה ואין שינוי ויזואלי.
