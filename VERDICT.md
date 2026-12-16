READY
סבב 4 של תיקון המנוע ל-Otzaria/otzaria#7318. בסיס: Otzaria/otzaria_search_engine refactor @ 14ebd78c2 (עדיין ה-head ב-16.12 04:40Z). patches/ = 11 קומיטים (dudua99 <99@9900.co.il>, בלי ייחוס). 0001–0009 זהים לסדרה של prbody/7318e3-qa (patch-id זהה), ועוד 2:
0010 (בדיקה) a_plan_made_while_the_text_cannot_be_read_is_not_kept — נספח א של ה-QA המקומי, בדפוס הבידוד של 0007 (wrapper + גוף #[ignore] בתהליך נפרד, --exact). סט production_chunking().anchor() עם עמודה.
0011 (תיקון) gather_arrivals מחזיר גם all_known (&= התשובה של drop_alone_short). plan_filtered ו-plan_library שומרים ב-ResolverCache רק תכנון שכל תשובות "לבד" שלו ידועות. keep_plan של החיפוש הנוכחי נשאר. 38+/25- ב-semantic_resolver.rs. זה התיקון שהוצע ב-notes/in/7318e3qa-fix-unknown-plan-not-cached.diff, הוחל בלי שינוי חוץ מניסוח ההערות.
כשל על הבסיס: על 9 הפאצ'ים (9d66de1) הבדיקה החדשה נכשלת: מסונן ולא מסונן מחזירים ("uid:1","פרשת נשא"), ("uid:1","פרשת במדבר"), ("uid:1","חומש במדבר") במקום ריק. בענף עוברת (1 passed, הגוף בתהליך הבן).
ממצא 1 של ה-QA תוקן: ב-VERDICT של 7318e3-qa נכתב שזה "רק במרוץ". זה לא נכון לסט anchor (discovery לא קורא טקסט); BODY עודכן בהתאם.
CI (Linux, rustc 1.97, --no-fail-fast), refactor / 9 פאצ'ים / ענף:
- fmt נקי. clippy default: אותן 2 אזהרות dead code. clippy mock נקי. check --features semantic-integration עובר.
- test default: 1272/0/42 / 1275/0/42 / 1275/0/42.
- test mock: 1642/0/48 / 1649/0/51 / 1650/0/52.
זמנים (1500 ספרים אישיים, 3 הרצות לסירוגין): כיסוי ראשון 110–115ms / 304–314ms / 297–335ms; חוזר 108–112 / 118–122 / 115–120ms; חיפוש לא מסונן 1.12–1.14s / 0.79–0.83s / 0.79–0.82s; מסונן 1.14–1.21s / 0.81–0.86s / 0.78–0.79s. התיקון לא משנה זמנים.
0009: פי 3.5–4 בכיסוי (ה-BODY מציין את שני המספרים). בדיקת ה-pool (notes/in/7318e3qa-pool_test.rs.txt, עם עזרים qa9_* שכתבתי מחדש, לא נשמרה בענף): חיפוש קל במנוע אחר 14–15ms לבד, 15–18ms ליד כיסוי של 1500 ספרים. הכיסוי לא חוסם. (ליד חיפוש כבד: 252–259ms, לא קשור לשינוי.)
לא הורץ: semantic-onnx, release, קורפוס אמיתי.
להחלטת המתחזקים (ללא שינוי, ב-BODY): המטמון של semanticCoveredBooks באפליקציה (_loadCovered) מול פתיחה עצלה של user_books.db.
אין push ל-Otzaria ואין PR. בדיקה חזותית: לא רלוונטי (מנוע בלבד).
