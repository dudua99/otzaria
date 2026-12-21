READY
WINDOWS-LOCAL-CHECK: לבנות ב-Windows את ענף האפליקציה fix/plugin-blocked-website-6965h ‏(a1f73887c). ההצמדה היא ל-dudua99/flutter_inappwebview 05f85ef6b, ו-flutter pub get מושך אותה. קודם לוודא שה-fork מתקמפל ב-MSVC, כי בענן נבנה רק ה-header עם g++. אחר כך תוסף פיתוח בלי הרשאות רשת, ולבדוק דרך CDP או ידנית, כמו S/run6965.sh: (1) <a href> ל-github: הדף נשאר, ההודעה בחלון של הלשונית, אין "שגיאה בטעינת הקובץ"; (2) location.href, והפניה מאתר מותר ל-github; (3) iframe של github: 403 בתוך המסגרת, בלי הודעה; (4) fetch של HTML מ-github: נכשל, בלי הודעה; (5) שני קליקים מהירים לשני אתרים חסומים: התוסף חי; (6) קליק לאתר חסום ומיד אחריו ריענון של התוסף כשקובץ הכניסה חסר: מוצג מסך השגיאה. ואז צילומים לפי REAL SHOTS NEEDED ב-BODY.
6965h (worker 99-U9): הסבב אחרי ש-Y-PLONI סגר את #7882. זה "מסלול התיקון" מהסקירה, באפשרות של שער הבקשות: זיהוי אמין של המסגרת הראשית ב-fork, ושיוך הביטול ל-NavigationId.
ה-fork: הענף dudua99/flutter_inappwebview fix/blocked-nav-cancel-6965h ב-05f85ef6b, שני קומיטים מעל 003e12add.
- MainFrameNavigationTracker, header עם בדיקה ב-g++ ו-ASan.
- רק בקשת DOCUMENT שתואמת ל-NavigationStarting מסומנת isForMainFrame=true.
- על 204 או על ביטול בשער הניווט (Fetch) ה-NavigationId מסומן, וה-NavigationCompleted שלו לא מדווח ל-Dart.
- לא נפתח PR ל-fork. צריך את אישור הבעלים.
האפליקציה: הענף fix/plugin-blocked-website-6965h, ראש a1f73887c, על upstream/dev a1ec75174. שני קומיטים: bf14a2526 בדיקה, a1f73887c תיקון והצמדה.
- isForMainFrame==true חסום מקבל 204 והודעה בחלון של הלשונית.
- כל השאר מקבל 403. אין Accept, אין חלון זמן, ו-onReceivedError לא השתנה.
כותרת PR: תיקון issue #6965 — ניווט של תוסף לאתר חסום משאיר את דף התוסף ומציג הודעה של אוצריא בחלון שלו
בדיקות: סוויטה קשורה, ‎-j 1‎: בענף 791 עברו, 4 דולגו, 0 נכשלו (53 קבצים). ב-dev ‏781/4/0 (52 קבצים). ההפרש של 10 הוא הבדיקות החדשות. מול הלוגיקה של #7882 נכשלות 2 בדיקות חדשות.
analyze, format ו-ui_lint נקיים. merge-tree מול dev נקי.
התנגשות: רק עם #7843 (palmoni5), בשורות ההצמדה ב-pubspec. ה-fork עובר cherry-pick נקי על b4d1bd2d של #7843.
להחלטת המתחזקים (ב-BODY): מיזוג ה-fork והחזרת ה-url ל-Otzaria, הסדר מול #7843, ההודעה החדשה ב-Android/macOS.
אין הגדרה חדשה.
סיכון: הנחות על סדר האירועים של WebView2 לא נמדדו. אם NavigationStarting מגיע אחרי WebResourceRequested, המסמך לא יסומן כמסגרת ראשית. אז הוא יקבל 403, כמו ב-dev, ולא תהיה נסיגה.
