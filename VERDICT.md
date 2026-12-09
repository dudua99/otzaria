READY
QA בלתי תלוי של prbody/6946-fix. לא נוספו קומיטים.
ענף: fix/selection-kept-on-resize-6946, ראש 0a647d46e0ca32667d1df12e71ddae8a21e02fe9 (2 קומיטים מעל upstream/dev abb5a3b41, שהוא גם ה-dev העדכני).
כותרת PR: תיקון issue #6946 — הבחירה בספר נשמרת במעבר להגדרות וחזרה
Refs #6946 (לא Closes). החלק של שינוי גודל החלון לא שוחזר ולא תוקן.
הבדיקה החדשה, main_window_selection_keep_test, מריצה MainWindowScreen אמיתי. היא נכשלת על upstream/dev (הבחירה ריקה כבר במסך ההגדרות), ועוברת בענף.
התיקון: שתי שורות ב-KeepSelectionOnWindowBlurFocusNode. כשהפוקוס אבד כי אחד האבות חוסם פוקוס (ExcludeFocus של עמוד מוסתר, abd4a7305), הבחירה לא מתנקה.
בדקתי ב-Flutter: canRequestFocus של צומת הוא false רק כשלאחד האבות יש descendantsAreFocusable=false. ModalRoute משנה רק את canRequestFocus של ה-scope שלו, ולכן דיאלוגים לא מושפעים. פוקוס לשדה אחר באותו עמוד ממשיך לנקות את הבחירה.
אין דרך עם פחות שורות. התיקון מרחיב את הצומת הקיים של #1585/#5925, ואין כאן עטיפה.
סוויטה קשורה (178 קבצים: tabs, navigation, וכל מה שמשתמש ב-SelectableRegion/selectAll/KeepSelection): בענף 2517 עברו ו-1 נכשלה. בבסיס (177 קבצים) 2516 עברו ו-1 נכשלה. הכשל זהה בשניהם: navigation_repository_test "מסד שאינו קריא", כי הסביבה רצה כ-root.
analyze ו-format נקיים. ui_lint: 86, ללא שינוי.
התנגשויות: מתמזג נקי עם dev. מול 38 ה-PR הפתוחים אין התנגשות חדשה.
ה-issue פתוח, בלי תגובות ובלי PR אחר (בדקתי 9.12 09:15Z).
NEEDS REPORT (לחלק של resize): לבדוק בדוח המלא או בלוגים אם בזמן שינוי גודל חלון ב-Windows (גרירת הקצה) יש אובדן פוקוס של החלון או שינוי lifecycle. על Linux, בבדיקות, הבחירה נשמרה.
אין הגדרה חדשה. אין שינוי חזותי. בדיקה ידנית מומלצת ב-Windows: לבחור טקסט, לעבור להגדרות, לחזור, ולהעתיק ב-Ctrl+C.
