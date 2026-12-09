READY
QA בלתי תלוי ל-5853x (הסרת ההגדרה "שחזר את כל החלונות בהפעלה" לבקשת Y-PLONI, 8.12). הקוד נכון ומינימלי, ולא נוספה שום הגדרה.
ענף: fix/remove-restore-all-windows-setting-5853 @ 52e9a9871. נוסף קומיט QA אחד: ניקוי הערה ב-view_window_opener.dart ושם קבוצת בדיקות שעדיין הזכירו את שם ההגדרה. בלי שינוי התנהגות.
כותרת PR: הסרת ההגדרה 'שחזר את כל החלונות בהפעלה' — כל החלונות משוחזרים תמיד (#5853). Closes #5853. issue 5853 עדיין פתוח, ואין PR מתחרה.
נכשל על הבסיס: restore_all_windows_setting_removed_test נכשל ב-2 מ-2 בזמן ריצה. window_session_test לא מתקמפל (prepareStartupWindowSessions לא קיים).
סקירה: בכל מקום שבו canOpenWindows=true תמיד compactWindowSessions; בחלון יחיד (macOS) adopt כמו קודם. אין שאריות של המפתח, האירוע או השדה ב-lib, test, tool ו-docs. ערך ישן שנשמר לא נקרא ולא גורם לקריסה.
בדיקות test/settings + test/tabs + test/core/windowing + test/navigation (+flutter_markdown_plus_compatibility): ענף 3504/4 דולגו/3 נכשלו; בסיס 34fbed7eb 3500/4/3, אותם 3 כשלים (root: הרשאות כתיבה וקריאה).
dart analyze ו-format נקיים. ui_lint: 50 שורות בענף ו-50 בבסיס. upstream/dev התקדם ל-abb5a3b41 (WebView, #6934), ו-merge-tree מולו נקי. אין קונפליקט חדש מול 39 ה-PRs הפתוחים.
צילומים: ניסיתי לצלם באפליקציה האמיתית ב-Linux, אבל שם canOpenWindows=false, כך שהשורה מוסתרת גם לפני השינוי. צריך צילום ב-Windows (ההערה REAL SHOTS NEEDED נשארת ב-BODY).
מומלץ לבדוק מקומית ב-Windows: לפתוח 2–3 חלונות, "יציאה מכל החלונות", ולהפעיל שוב. כל החלונות צריכים לחזור.
