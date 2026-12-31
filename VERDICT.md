READY
NEEDS LIBRARY PR: Otzaria/SeforimLibrary from dudua99/SeforimLibrary fix/split-book-names-8642 @ 92b3d5c (base 75318fe). The app needs no change; the search card is right after the next library release.
התיקון בגנרטור: הפיצול של פרי מגדים (SefariaPeriMegadimSplit.kt) נותן לספר הנשאר 3875 את שמו גם בשורת ה-h1 ובשורש התוכן (רמה 0), כמו withBookHeading בספר ששמו שונה. מזהי השורה והרשומה לא משתנים.
heRef לא שונה בכוונה. זו כתובת ספריא, כינוי של אינדקס ההפניות וזהות הפיצול (validatePeriMegadimIdentity, ForDbTitleGate). שינוי שלו שובר אותם, ואין בו צורך כדי שהכרטיס יציג שם אחד. אם הבעלים רוצים גם heRef בשם החדש, זו החלטה של מתחזקי הספרייה.
כותרת PR: תיקון issue Otzaria/otzaria#8642 — שורת השם ושורש התוכן של משבצות זהב בשם הספר החדש
קומיטים: a6d85ff (בדיקה בלבד, נכשלת) ו-92b3d5c (תיקון ועדכון הבדיקה הקיימת שבודקת שהשורות לא משתנות).
בדיקות הפיצול: בבסיס 20/21 (הבדיקה החדשה נכשלת), בענף 21/21.
:sefariasqlite:jvmTest מלא: בענף 1452/1452, ב-upstream 75318fe 1451/1451, אפס כשלונות בשניהם.
v45: 50 שורשים שונים משם הספר. 48 מהם ספרי מהרש"א עם קידומת מחבר (מנגנון אחר, מכוון), 2 של פרי מגדים. רק 3875 שגוי, ויש רשומת פיצול אחת בלבד.
לא נבדק כאן: patch delta מ-v45 (השורה 0 וה-textId של השורש ישתנו, ויהיה tocText חדש) ובנייה מלאה של DB. ה-CI של הספרייה מריץ אותם.
בנייה מקומית: dl.google.com חסום, ולכן תוסף Android ו-compose runtime הוסרו מקומית בלבד. הם לא בענף.
לא נבדק צילום מסך אמיתי: צריך DB חדש מהספרייה.
