READY
NEEDS LIBRARY MERGE: dudua99/flutter_inappwebview fix/engine-teardown-messenger-8447 @ 083f5a886 (מעל Otzaria/flutter_inappwebview master 7db7001, ה-pin של dev). PR אל Otzaria/flutter_inappwebview, ואחריו קידום ה-pin באוצריא.
QA עצמאי, בלי קומיטים חדשים. ראש הענף נשאר 083f5a886.
כותרת PR: תיקון Otzaria/otzaria#8447 — אין גישה ל-messenger אחרי שהמנוע ניתק אותו. ‏Fixes Otzaria/otzaria#8447.
שחזור משלי על Windows אמיתי (windows-2025, ‏Flutter 3.50.1 כמו באוצריא, לא 3.44.9 של המחבר). runs 52556446442, 52556637509, 52558412419 ב-dudua99/otzaria:
- בבסיס 7db7001 כל 18 ההרצות קרסו (0xC000041D): WebView רגיל, מצב HWND, WebMessageListener, Headless, וסגירה רגילה ואחריה WebView חדש. ב-cdb אותה מחסנית כמו בדיווח (CustomPlatformView cc:226).
- עם התיקון כל 18 ההרצות יצאו ב-0.
- סגירה רגילה עדיין מסירה את ה-handler: קריאה ישירה לערוץ ה-WebView עונה לפני הסגירה, ואחריה מחזירה MissingPluginException. כך בבסיס ובתיקון, ובשני המצבים (texture ו-HWND).
ctest native עם 3.50.1: commit הבדיקה 107/108 (נכשלת רק engine_teardown_test, ‏SEH 0xc0000005). עם התיקון 108/108.
קריאת הקוד: כל `registrar->messenger()` הוחלפו (grep: לא נשאר אף אחד). ה-messenger מוגדר לפני ה-managers, ולכן הוא נהרס אחריהם. חתימת ה-C API לא השתנתה, והקוד הנייטיב של אוצריא לא קורא ל-RegisterWithRegistrar.
merge-tree: נקי מול master ומול ה-PRs הפתוחים #92 ו-#93.
אין הגדרה חדשה ואין שינוי חזותי. אין צורך בבדיקה חזותית.
ממצא צדדי (קיים כבר בבסיס, לא קשור לתיקון): קריאה ישירה לערוץ של WebView עם arguments ‏null מפילה את התהליך (0xC0000409). ה-Dart של ה-plugin תמיד שולח map, ולכן זה לא קורה בשימוש רגיל.
ניקוי: ה-proxy חוסם מחיקת ענפים. נא למחוק את tmp/qa-crash8447-1798559332 ב-dudua99/otzaria, וגם את מה שהמחבר ביקש: tmp/crash8447-1798556100 ו-fix/windows-engine-teardown-8447 ב-dudua99/flutter_inappwebview.
