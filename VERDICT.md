READY
חיפוש חכם: שורה קצרה שהמפתח שלה מהטקסט שלה בלבד לא מכסה ספר ולא נמצאת כהעתק בספר שהסט לא ממקם אותה בו (Otzaria/otzaria#7318)
base: Otzaria/otzaria_search_engine refactor @ 14ebd78c2 (עדיין ה-head ב-15.12). ענף ל-PR: fix/semantic-coverage-context-free-heading-7318, ‏head מקומי 6e29f6f.
patches/ = 4 קומיטים (dudua99 <99@9900.co.il>, בלי ייחוס): 0001-0002 מהסבב הראשון (בדיקה, תיקון), 0003 הבדיקות של סבב 2 (נספחים א/ג מ-QA, ו-B כבדיקה עם ignore), 0004 התיקון של סבב 2.
ממצאי ה-QA:
1. שורה ריקה אחרי כותרת: תוקן. הכלל לפי מה שהמתכון מצרף בפועל (שורות ה-section בחלון, עד שבירה, ריקות אחרי trim). הבדיקה החדשה נכשלת עם הסבב הראשון ועוברת בענף (עם עמודה ובלעדיה).
2. עלות: arrivals בודק רק ערכים שהסט מחזיק, אחרי החיפוש בסט. הקריאה מאוגדת (loader אחד, קריאת טקסטים אחת לקבוצה, עמודת ה-section של ה-resolver), ותשובות נשמרות במטמון ב-BookLines. כיסוי במקביל.
   מדידה (dev, ‏3000 כותרות): החיפושים כמו ב-refactor (243/97/154ms מול 212/86/159ms). semantic_covered_books ראשון בסשן 39ms מול 16ms (פי 2.4, קריאה חד-פעמית של הטקסט של 3000 כותרות; אי אפשר לדעת מהעמודות אם שורה קצרה). חוזר 20ms מול 13ms. הסבב הראשון היה 536–1201ms.
3. טקסט שזז: בדיקה קבועה. מוטציה: ביטול elsewhere_alone מכשיל אותה, וביטול drop_alone_short מכשיל 3 בדיקות.
עוד תוקן: README/API_DOCUMENTATION/doc של semantic_covered_books; טקסט Unavailable נחשב "לא לבד" (מכסה כמו קודם) במקום כשל; ההערות בקוד אומרות Otzaria/otzaria#7318.
CI parity (Linux, rustc 1.97, --no-fail-fast): fmt נקי; clippy default/mock עובר (2 אזהרות dead code זהות ב-refactor); check semantic-integration עובר.
בדיקות: mock 1647/0/49 (refactor 1642/0/48), default 1274/0/42 (refactor 1272/0/42). ה-flaky הידועים עברו בשני הצדדים בהרצה הזו.
לא הורץ: clippy semantic-onnx (עבר בסבב 1, ולא נוספה תלות), release, קורפוס אמיתי.
בלי bump גרסה, בלי CHANGELOG, בלי שינוי באפליקציה. אין push ל-Otzaria ואין PR.
