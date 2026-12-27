IN PROGRESS
ענף: test/audit-ta6, ראש 83cf39a32 (מוזג עם upstream/dev e34af2750; 5 קומיטים של בדיקות — קובץ אחד וסוג אחד בכל קומיט).
כותרת מוצעת לקטע: בדיקות חיפוש: הסרת כפילויות וחיזוק בדיקת Ctrl+Tab
תיקייה: search — 6 בדיקות הוסרו (כפילויות), 1 חוזקה.
27.12 (T2): #8213 מוזג (מעבר ל-otzaria_search) — נקראו ~30 קבצים חדשים/משוכתבים (test/search/seforim/*, בדיקות המנוע האמיתי) ושני הקבצים ששוחררו (search_tree_at_scope_selection, search_facet_filtering_rebuild — נשארו; עכשיו #8306 נוגע בהם). 3 בדיקות ביטול מול מנוע מדומה הוסרו: אותו ביטול נבדק מול המנוע האמיתי (lexical_cancellation_real_engine_test, user_regex_engine_test) — 4 מוטציות ב-gateway, בכולן המקבילה נכשלת; קוד המנוע המדומה שרק הן השתמשו בו הוסר איתן.
קוד מת חדש ב-BODY: SearchEngineGateway.count (אין קורא ב-lib/).
אימות: test/search בסיס e34af2750 ‏1788/5/2 ← ענף 1782/5/2 (‎-6); 2 הכישלונות זהים ותלויי root (chmod ב-library_index_life_test); כיסוי 3838 = 3838 בקבצים הנוגעים; analyze/format נקיים; רק test/.
למה IN PROGRESS: חלקים שנכתבו מחדש ב-#8213 בכ-16 קבצים טרם נקראו במלואם (רשימה ב-claim/ta6; סריקה לא מצאה בהם טענות חלשות חדשות).
החלטה לרכז: CLOSE ta6 ב-QUEUE.md (והענף מוכן ל-QA כפי שהוא), או להמתין לריצה הבאה.
