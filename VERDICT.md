READY
QA בלתי תלוי ל-prbody/7318e4-fix (סבב 4 של תיקון המנוע ל-Otzaria/otzaria#7318). לא שיניתי פאצ'ים. patches/ כאן זהים ל-7318e4-fix (11 קומיטים, dudua99 <99@9900.co.il>, בלי ייחוס). הם הוחלו ב-git am נקי על Otzaria/otzaria_search_engine refactor @ 14ebd78c2, שהוא עדיין ה-head ב-16.12. ‏head מקומי: 0ce99ad.
0001–0009 זהים ל-7318e3-qa (patch-id של 0009 זהה). 0010 היא בדיקה, 0011 התיקון.
כשל על הבסיס: הבדיקה a_plan_made_while_the_text_cannot_be_read_is_not_kept על 9 פאצ'ים + 0010 נכשלת: מסונן ולא מסונן מחזירים ("uid:1","פרשת נשא"/"פרשת במדבר"/"חומש במדבר") במקום ריק. בענף היא עוברת (גוף בתהליך בן, ‏--exact).
מוטציות: שמירה בלי תנאי ב-plan_filtered נכשלת (רק המסונן). שמירה בלי תנאי ב-plan_library נכשלת (רק הלא מסונן). remember_arrivals בלי known_alone נכשלת. זו המוטציה ששרדה בסבב 3, ועכשיו גם היא נתפסת. הוספתי את זה ל-BODY.
תיקון שורשי ומינימלי (40+/26- בקובץ אחד). gather_arrivals מחזיר all_known. תכנון שנשען על תשובת "לבד" לא ידועה לא נשמר ב-ResolverCache. keep_plan שייך ל-LiveResolver של חיפוש יחיד (plans: Vec::new() לכל חיפוש), ולכן לא דולף לחיפוש הבא. נתיבי השגיאה והחריגה מה-cap שומרים None כמו קודם. כשכל התשובות ידועות, ההתנהגות זהה.
CI (Linux, ‏rustc 1.97, ‏--no-fail-fast): fmt נקי. clippy default עובר עם 2 האזהרות של dead code (plain, ensure_semantic_projection), כמו בבסיס. clippy mock נקי. ‏core check --features semantic-integration עובר.
- test default: refactor ‏1272/0/42, ענף 1275/0/42.
- test mock: refactor ‏1642/0/48, ענף 1650/0/52.
כל המספרים זהים למה שהיוצר דיווח.
ה-BODY: הטקסט "לא חוסם/רק במרוץ" תוקן (בסט anchor זה קורה בלי מרוץ, ותוקן). ההאצה של 0009 מצוינת כפי 3.5–4. בדיקת ה-pool מדווחת (15–18ms ליד כיסוי, מול 14–15ms לבד).
לא הורץ: semantic-onnx, release, קורפוס אמיתי, מדידת זמנים חוזרת (התיקון לא נוגע בנתיב החם כשהכול ידוע).
להחלטת המתחזקים (ב-BODY, ללא שינוי): המטמון של semanticCoveredBooks באפליקציה (_loadCovered) מול פתיחה עצלה של user_books.db. זה שינוי באפליקציה.
אין push ל-Otzaria ואין PR. בדיקה חזותית: לא רלוונטי (מנוע בלבד).
