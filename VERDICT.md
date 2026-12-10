READY
DRAFT: wording/approach for Y-PLONI and Nathaniel-260 — לפתוח כ-PR טיוטה (כמו 6965f). כל 8 הממצאים של ה-QA טופלו בקומיט אחד נוסף על אותו ענף, בלי rebase.
ענף: fix/plugin-blocked-navigation-message-6965, ראש 1a532ce399, 3 קומיטים מעל upstream/dev 2e0e32d56 (בדיקה, תיקון, תיקוני QA).
כותרת PR (ללא שינוי): תיקון issue #6965 — קישור בתוסף לאתר חסום מציג הודעה של אוצריא ולא דף שגיאה של Edge. Fixes #6965.
1. iframe ב-Windows: בתוך מסגרת הקישור "חזרה" מוסר (top!==self); ה-BODY תוקן: ב-Windows גם iframe ובקשות משנה מקבלים את הדף.
2. "חזרה" בלי היסטוריה: history.back(), ואם אחרי 500ms הדף עדיין כאן — location.replace לדף הכניסה של התוסף (נשמר ב-attachPluginController). history.length לא אמין (נמדד ב-Chromium), לכן טיימר; pagehide מבטל אותו.
3. ערכת נושא: רקע/טקסט/גופן מ-Theme של אוצריא (surface/onSurface/bodyMedium.fontFamily); ה-color-scheme של המערכת הוסר.
4. ההודעה הקופצת: שוב רק אחרי 6 שניות (משך ההודעה), אחרי בדיקת currentAttempt().
5. ה-BODY: ב-Windows צפוי בעיקר הדף (הדיווח הראה 403); ב-Android/macOS הודעה קופצת במקום ביטול שקט — מסומן כהחלטת מתחזקים; "אם שניהם" הוסר.
6. ניסוח: הודעה אחת לשלוש הסיבות; ב-BODY נכתב שבמקרה ההרשאה שלא אושרה ההודעה לא מפנה לתיקון (לשיקול Y-PLONI/Nathaniel-260).
7. בדיקות: הימלטות (נכשלת בלי htmlEscape), שינוי שם בדיקת "(Windows)", בדיקת iframe, בדיקה התנהגותית בלשונית במקום בדיקת מחרוזת (נכשלת בלי currentAttempt ובלי ההגבלה).
8. PluginMessages.back -> websiteBlockedBack; שורה חדשה ב-docs/agent_test_map.md.
בדיקות: סוויטה קשורה 52 קבצים (-j 1, Flutter 3.50.1): ענף 751/4 דולגו/0 נכשלו; dev 739/4 + כשל קומפילציה של הקובץ החדש.
JS של הדף נבדק ב-Chromium (Playwright): חזרה עם היסטוריה, נפילה לדף הכניסה בלי היסטוריה ואחרי location.replace, iframe בלי קישור, צבעים ו-rtl.
analyze/format נקיים; ui_lint 86=86. merge-tree נקי מול dev; אין התנגשות חדשה מול 40 ה-PR הפתוחים.
אין הגדרה חדשה ואין הרשאה חדשה. issue #6965 עדיין פתוח, בלי תגובות חדשות אחרי 9.12 19:25Z.
צילומים: לא צולמו — הבאג הוא של WebView2; לא בניתי את האפליקציה ב-WPE כדי להראות את מראה הדף. REAL SHOTS NEEDED ב-Windows (פירוט ב-BODY).
סיכון ידוע: תוסף legacyFile ב-Windows נטען מ-file://, ו-Chromium חוסם מעבר מדף אינטרנט ל-file:// — אצלו הנפילה לדף הכניסה כנראה לא תעבוד (history.back כן). כתוב ב-BODY.
