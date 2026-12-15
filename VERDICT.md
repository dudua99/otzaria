READY
QA בלתי תלוי ל-ta11-5. לא נדרשו קומיטים: הענף test/audit-core-info-ta11-5 נשאר ב-bd4639f04 (קומיט אחד מעל dev 04dd3bb51).
כותרת PR: בדיקות core/info: הסרת שתי בדיקות כפולות מ-CLI
2 הסרות, נבדקו שתיהן:
- AppInfoCli.run רק מעביר את הדוח מ-collect המזויף ל-encode→report.toJson(), ולכן שתי הבדיקות בדקו בפועל רק את toJson.
- ההרצה בלי ארגומנטים נשארת מכוסה: parseArgs([])→all ב-:40, ו-run+encode בבדיקות ה-CLI האחרות.
- מוטציה 1 (הוצאת InfoTopic.plugins מ-all.sections): נכשלות 3 בדיקות שנשארו (report, topic, dialog) וגם זו שהוסרה.
- מוטציה 2 (toJson מחזיר settingsLoaded=true תמיד): נכשלות app_info_report_test:39 וגם זו שהוסרה.
- "מי משתמש היום": toJson נקרא מ-app_info_cli.dart:107 (encode) — נכון.
ספירות (Flutter 3.50.1, ‏11 קבצי core/info): ענף 135 עברו / 0 נכשלו; dev ‏137 / 0 (הקובץ: 22 מול 24).
כיסוי: הקובץ לבדו לפני ואחרי — 694 שורות lib בשניהם, אף שורה לא אבדה.
analyze ו-format נקיים. רק test/ השתנה; הקובץ לא ברשימת ה-PRs הפתוחים; אין תגיות issue בשורות שהוסרו.
קונפליקטים: merge-tree מול dev 1b20b6096 נקי; אף אחד מ-66 ה-PRs הפתוחים לא נוגע בקובץ.
BODY.md: נוספו הערה על מספרי השורות ופסקת האימות החוזר.
אין החלטות פתוחות. אין שינוי חזותי.
