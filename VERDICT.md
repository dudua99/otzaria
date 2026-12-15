READY
חיפוש חכם: שורה קצרה שהמפתח שלה מהטקסט שלה בלבד לא מכסה ספר ולא נמצאת כהעתק בספר שהסט לא ממקם אותה בו (Otzaria/otzaria#7318)
base: Otzaria/otzaria_search_engine refactor @ 14ebd78c2 (עדיין ה-head ב-15.12). ענף ל-PR: fix/semantic-coverage-context-free-heading-7318, ‏head מקומי 8016626.
patches/ = 6 קומיטים (dudua99 <99@9900.co.il>, בלי ייחוס): 0001-0004 מסבב 1-2 בלי שינוי, 0005 הבדיקות של סבב 3, 0006 התיקון של סבב 3. הוחלו נקי על refactor ב-git am.
ממצאי QA סבב 2:
1. (חוסם) תשובה מטקסט לא קריא נשמרה כ"לא לבד" לכל הסשן: תוקן. keyed_alone_short_at מחזיר Option<bool>; ה-resolver שומר רק Some. None: בכיסוי מכסה כמו קודם לקריאה הזו בלבד; ב-drop_alone_short ההגעה נשארת וה-arrivals לא נשמרים ב-view; ב-elsewhere_alone לא מדלג. נספח א נוסף כבדיקה קבועה: נכשלת עם סבב 2, עוברת בענף; מוטציה (לשמור שוב גם None) מכשילה אותה.
2. תיעוד semanticCoverage / books_covered / doc של semantic_coverage: עודכן. גם התנהגות טקסט לא קריא ב-semanticCoveredBooks (README, API, doc).
3. פער Daas: הכלל מוגדר עכשיו כמפתח עצמו (Chunker::embedded_text של החלון == של השורה לבדה, והשורה ממופתחת וקצרה). בדיקת יחידה חדשה על 5 מתכונים × 12 סוגי שכנים × 3 סידורים: נכשלת עם סבב 2 ב-Daas "׃", עוברת בענף.
4. locate(first): הוחלף ב-book(name); מועמד שהספר לא מחזיק (ordinal כפול) מכסה כמו קודם. לא נוספה בדיקה (לא מצאתי דרך פשוטה ליצור ordinal כפול בבדיקה); מתועד בהערה בקוד.
5/6: מתועדים ב-BODY, בלי שינוי.
שינוי בבדיקה קיימת: ב-a_line_keyed_alone_short_is_keyed_from_its_own_text_alone "סוף" (3 תווים, בלי מפתח) כבר לא "לבד", כי הכלל דורש שורה ממופתחת. אין לזה השפעה (רק שורה ממופתחת מכסה).
זמנים (dev, אותה מכונה, חציון 3): מול סבב 2 — covered ראשון 61.8 מול 56.6ms, חוזר 26.4 מול 25.9, חיפושים 327/119/202 מול 306/114/179ms (+5–13%, חישוב embedded_text למועמדים).
CI parity (Linux, rustc 1.97, --no-fail-fast) refactor מול ענף: fmt נקי; clippy default עובר (אותן 2 אזהרות dead code), mock עובר בלי אזהרות; check semantic-integration עובר; test default 1272/0/42 מול 1275/0/42; test mock 1642/0/48 מול 1649/0/49.
לא הורץ: semantic-onnx, release, קורפוס אמיתי.
להחלטת המתחזקים: האפליקציה שומרת את תשובת semanticCoveredBooks לפי setKey; אם תקרא לו לפני configureUserBooksLineSource היא תשמור בעצמה תשובה מטקסט לא קריא (כרגע היא לא קוראת לו).
בלי bump, בלי CHANGELOG, בלי שינוי באפליקציה. אין push ל-Otzaria ואין PR.
