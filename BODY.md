## מה השתנה
בתיקיית find_ref: בקובץ find_ref_debounce_test.dart הוסרה בדיקה אחת כפולה, ובקובץ find_ref_repository_test.dart חוזקו שלוש בדיקות שהיו עוברות גם כשההתנהגות נשברת. נבדקו הבדיקות בשני הקבצים בעזרת מוטציות בקוד.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 8aa1bff15 | find_ref_debounce_test.dart:160, הקלדה חדשה במהלך ה-debounce של הקודמת — רק האחרונה מגיעה | FindRefBloc (restartable + debounce), בשימוש ב-window_scope_providers.dart | אותו מסלול ואותה קביעה (calls == ['אבגד']) כמו בבדיקה עם שלוש הקלדות | find_ref_debounce_test.dart:70 (הקלדה מהירה — רק האחרונה מגיעה) ו-:175 | הוסרה — כפילות. מוטציה: restartable()→sequential() ב-find_ref_bloc.dart:76 — שלוש הבדיקות הנותרות הרלוונטיות נכשלות (הקלדה מהירה, הקלדה חדשה תוך כדי fetch, כל הקלדה מבטלת עבודה קיימת), וגם הבדיקה שהוסרה |
| 2 | 40687c54b | find_ref_repository_test.dart:4100, outline entries מקבלים tocLevel=2 | FindRefRepository.findRefs (מסלול outline של PDF) | השאילתה צרכה את כל הכותרת, רשימת הפרקים הייתה ריקה ו-every() על רשימה ריקה עובר תמיד | אין | חוזקה: שאילתה עם טוקן שנותר, 3 פרקים בדיוק ורמה 2. מוטציה: tocLevel 2→1 ב-find_ref_repository.dart:2503 — הישנה עוברת, החדשה נכשלת |
| 3 | 40687c54b | find_ref_repository_test.dart:4171, bookId מועבר נכון לתוצאות ממאגר נתונים | FindRefRepository.findRefs | השאילתה 'בראשית א' עם TOC ריק מחזירה רשימה ריקה, ולכן every() ריק | find_ref_repository_test.dart:4323 (מילה בודדת — בודק רק תוצאת ספר) | חוזקה: שאילתת ספר, בדיוק [7]. מוטציה: bookId: hit.bookId→0 ב-:2029 — הישנה עוברת, החדשה נכשלת |
| 4 | 40687c54b | find_ref_repository_test.dart:4265, FS PDF (bookId=-1) — bookPath נשאר ריק | FindRefRepository (העשרת bookPath) | 'אטלס מפה' בלי outline מחזירה ריק, every() ריק | אין | חוזקה: תוצאה אחת בדיוק ו-bookPath ריק. מוטציה: id > 0 → id > -2 בהעשרת הנתיב — הישנה עוברת, החדשה נכשלת |

## בדיקות
הורצו כל התיקיות find_ref, indexing, semantic_search ו-search_feedback (ביחד, על הענף המאוחד של שלושת השינויים ועל dev): ב-dev — 2610 עברו, 6 דולגו, 1 נכשלה; בענף — 2609 עברו, 6 דולגו, 1 נכשלה. ההפרש הוא בדיוק הבדיקה שהוסרה בקבוצת find_ref; הכישלון (semantic_models_test: "מחיקה שנכשלה באמצע משאירה את סימן הבעלות") קיים גם ב-dev ואינו קשור לשינוי (הרצה כ-root). לא נוספו כישלונות. dart analyze נקי על הקבצים שנגעו, ו-dart format --set-exit-if-changed נקי. השינוי רק בקבצי test/.

בדיקה חוזרת (QA): `flutter test -j 1 test/find_ref` — בענף 1241 עברו, 6 דולגו, 0 נכשלו; בבסיס 85421b55e — 1242 עברו, 6 דולגו, 0 נכשלו. ההפרש הוא הבדיקה שהוסרה. כל ארבע המוטציות שבטבלה שוחזרו: בשלוש הבדיקות שחוזקו הגרסה הישנה עוברת והחדשה נכשלת.

<!-- SUITE -->
