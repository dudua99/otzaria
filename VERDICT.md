READY
#7022 בסבב חדש לפי הסקירה של Y-PLONI שסגרה את #7439. כל ארבעת הממצאים מטופלים: השליחה שייכת ל-showAppReportDialog ולא לטופס, ולכל ממצא יש בדיקה.
ענף: fix/report-send-owned-operation-7022 @ 73c1601b4 (3 קומיטים מעל upstream/dev 389c137e4: בדיקה, תיקון, תיקון QA).
כותרת ה-PR: תיקון issue #7022 — השליחה שייכת לפעולה שמחוץ לטופס, והטופס נסגר בזמן שליחה
Closes #7022.
המשכתי (takeover) את claim/fix-7022e של 00-D (wip/fix-7022e-b) ועשיתי לו rebase על dev הנוכחי, נקי. ב-QA מצאתי ותיקנתי בקומיט נפרד:
- showAppReportDialog המתין ל-await bloc.close(), ו-Bloc.close ממתין למטפלים פתוחים, ולכן התוצאה הגיעה באיחור. 3 בדיקות קיימות ב-app_report_dialog_test נכשלו בגלל זה. התיקון: unawaited, כמו ב-dispose ב-dev.
- שתי בדיקות קיימות ב-qa_app_draft_database_test (7e21f792a) הניחו שטופס שני מאמץ את הטיוטה שבשליחה, וזה בדיוק ממצא 2. התאמתי אותן להתנהגות החדשה, וזה מפורט ב-BODY תחת "להחלטת המתחזקים".
בדיקות חדשות: על dev 2 עוברות ו-4 נכשלות; בענף 6/6.
סוויטות (app_report, reports, settings/panels, personal_tools_responsive, keyboard_shortcuts): dev 1131/0/0, ענף 1137/0/0.
flutter analyze (כל הפרויקט) נקי, format נקי, ui_lint --check: 0 חדשות.
merge-tree מול 52 PR פתוחים: אין קונפליקט חדש. ‏#7547 נוגע ב-crash_report_flow בלבד.
אין הגדרה חדשה.
הערה: הקישור העמוק otzaria://report נחסם עד סוף שליחה שרצה ברקע (_isShowingAppReport), וזה מתועד ב-BODY.
בדיקה ויזואלית: אין שינוי עיצוב. מומלץ לבדוק ידנית ב-Windows עם שני חלונות: לשלוח עם תמונה, לסגור באמצע, לעבור לחלון השני ולוודא שההודעה מופיעה בחלון המקור.
