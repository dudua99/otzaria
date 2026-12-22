READY
WINDOWS-LOCAL-CHECK: לבנות ב-Windows (MSVC debug) את fix/plugin-blocked-website-6965k @ 6e5055671 עם ההצמדה של dev (Otzaria/flutter_inappwebview 221e46ed2, בלי שינוי ב-pubspec). להשתמש בתוסף פיתוח בלי הרשאות רשת, בעותק נייד נקי, דרך CDP כמו ב-#7946. תרחישים: (1) <a href> ל-github: הדף נשאר, history=1, ההודעה מופיעה בחלון של הלשונית, ואין "שגיאה בטעינת הקובץ". (2) location.href: אותו דבר. (3) iframe של github: חסום ובלי הודעה. (4) fetch('https://github.com/'): נכשל ובלי הודעה. (5) שני ניווטים מהירים: ההודעה מופיעה פעם אחת והתוסף חי. (6) ריענון כשקובץ הכניסה חסר: מוצג מסך השגיאה. (7) iframe חסום בטעינה הראשונה: התוסף מגיע ל-ready. בנוסף, ב-dev על אותו מחשב: לחיצה על הקישור מציגה את דף ה-Edge.
6965k (worker 99-U9): החלק של האפליקציה מ-#7946, הפעם בלי שינוי ב-pubspec. git diff upstream/dev -- pubspec.yaml pubspec.lock ריק.
ענף fix/plugin-blocked-website-6965k @ 6e50556710b30291e2af90e62506f7300aacf302, על upstream/dev f25feaa3b. 7b22af5d3 בדיקה (cherry-pick של bf14a2526), 6e5055671 תיקון (a1f73887c בלי ההצמדה, וההודעה עודכנה).
כותרת PR: תיקון issue #6965 — ניווט של תוסף לאתר חסום משאיר את דף התוסף ומציג הודעה של אוצריא בחלון שלו. Fixes #6965.
הספרייה הממוזגת 221e46ed2 נקראה בקוד:
- isForMainFrame הוא true/false/null, לפי Sec-Fetch-Dest, NavigationStarting והחרגת מסגרות משנה.
- ביטול על 204 או ב-shouldOverrideUrlLoading מסומן לפי NavigationId ולא מדווח.
- האפליקציה בודקת == true. לכן null ו-false מקבלים 403. לא נדרש שינוי בקוד האפליקציה.
מקרה שנשאר (ב-BODY): מסמך שמסומן true בלי התאמה ייחודית ל-NavigationId יציג "שגיאה בטעינת הקובץ" במקום דף ה-Edge. זה נדיר, ואין נסיגה.
ממצאי הסקירות על #7405, #7882 ו-#7946 טופלו. אין Accept ואין חלון זמן. ההודעה מוצגת בחלון של הלשונית. אין fork אישי.
נכשל על dev: הבדיקות החדשות לא מתקמפלות (אין onBlockedWebsite). מול #7882 נכשלות 2 בדיקות.
test/plugins -j 1:
- בענף: 5097 עברו, 17 דולגו, 1 נכשלה.
- ב-dev: 5087 עברו, 17 דולגו, 1 נכשלה.
- זו אותה בדיקה בשתי הריצות: chmod 555 לא חוסם root בענן. לא קשור לשינוי.
analyze, format ו-ui_lint נקיים.
merge-tree מול dev נקי. אין התנגשות חדשה עם PR פתוח. ההתנגשות של #7919 קיימת גם מול dev.
UiSnack נשאר. העיצוב (mmichaelush) רשום כשאלה פתוחה ב-BODY, יחד עם Android ו-macOS.
תוצאות Windows ב-BODY מסומנות "נמדד עם 05f85ef6b, לפני מיזוג הספרייה".
