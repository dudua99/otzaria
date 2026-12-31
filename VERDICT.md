READY
NEEDS LIBRARY PR: Otzaria/SeforimLibrary from dudua99/SeforimLibrary fix/split-book-names-8642 @ bab0ae11 (base 75318fe; also clean on upstream/otzaria 712e7f0). The app needs no change.
QA בלתי תלוי של prbody/lib8642-fix. קומיט QA אחד: bab0ae11 (הערה בלבד). תיאור הפיצול אמר "No source text ... rewritten", וזה כבר לא נכון אחרי התיקון.
כותרת PR: תיקון issue Otzaria/otzaria#8642 — שורת השם ושורש התוכן של משבצות זהב בשם הספר החדש. השורה Fixes Otzaria/otzaria#8642 נבדקה.
אימות: SefariaPeriMegadimSplitTest עם קוד הבסיס נותן 20/21, והבדיקה החדשה נכשלת. בענף 21/21. :sefariasqlite:jvmTest מלא: בענף 1452/0/0, בבסיס 1451/0/0.
שורש: splitPeriMegadimInTransaction עדכן רק book.title. ספר ששמו שונה מקבל h1 ושורש בשם החדש דרך withBookHeading. התיקון מיישם את אותו כלל בתוך הטרנזקציה של הפיצול.
מה נבדק:
- המזהים יציבים. ה-tocText החדש בא מ-allocator.tocTextId. המייבא (IdAllocatorBindings.upsertTocText) משתמש באותו allocator, ותמונת ה-allocator נלקחת אחרי הפיצול. לכן השלבים שאחריו (Synthesize*) מקבלים את אותו מזהה לאותו טקסט. אם יש התנגשות, ה-check נכשל בקול ולא כותב נתון שגוי.
- הבדיקות של ForDbTitleGate ושל scripts/qa/common.py (load_book_splits) בודקות רק title, heRef ומזהי שורות. התוכן והשורש לא נבדקים שם, ולכן הן לא מושפעות. heRef לא שונה.
- שלבים מאוחרים: אף שלב אחר לא כותב מחדש את ה-h1 (withBookHeading רץ רק בייבוא). contentHash מחושב מחדש אחרי הפיצול.
- מהדורות: version_line מתעדכן רק כשהשורה היא בדיוק הכותרת הישנה. הבדיקה רצה עם versions=true.
- הרצה חוזרת על DB שכבר פוצל: ה-retitle לא רץ (נתיב alreadyApplied). זה תקין, כי כל בנייה מייבאת מחדש ומפצלת פעם אחת.
- אין התנגשות עם upstream/otzaria ועם 7 ה-PR הפתוחים (#309, #345-#347, #349-#351).
לא נבדק כאן: בנייה מלאה של DB ו-patch delta מ-v45. ה-CI של הספרייה מריץ אותם. הדלתא צפויה לשנות שורה 0, את textId של השורש, ולהוסיף tocText אחד.
בנייה מקומית: dl.google.com חסום ו-Maven Central החזיר 429. לכן הוסרו מקומית בלבד תוסף Android ו-compose runtime (במקומו stub של @Stable), ונוספה מראת GCS של Maven Central. שום דבר מזה לא בענף.
צילום מסך אמיתי לא אפשרי לפני שחרור DB חדש.
