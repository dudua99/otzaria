READY
QA בלתי תלוי (T1) של test/audit-ta6 @ eabbcf2e4 (תוצאת היצרן prbody/ta6-g-fix). לא נדרשו קומיטים חדשים.
כותרת הקטע: בדיקות חיפוש: הסרת כפילויות וחיזוק בדיקות חלשות
הסרות (6/6 נבדקו במוטציה, כולן נתפסות בבדיקות שנשארו):
- 1 search_navigation_tree: היפוך isCollapsed (:368) → 8 נכשלות כולל 'פתיחה ידנית…' (המקבילה; expectButton בודקת שתי תוויות + סמל).
- 3 scope_tree isFacetCovered: אח נחשב מכסה → 14 נכשלות; אב אינו מכסה → 7 נכשלות (כולל :171, :214, :222).
- 4 scope_tree מטמון: fromLibrary בלי _cache → 5 נכשלות (כולל :747, :570).
- 5/6 lexical cancellation: ספירה בולעת ביטול / זרם מאבד מזהה → lexical_cancellation_real_engine_test נכשלת ×3 מצבים.
- 7 user_regex: ספירת /…/ בולעת ביטול / זרם /…/ מאבד מזהה → user_regex_engine_test 'רג'קס שבוטל…' נכשלת.
הבדיקות המקבילות מול המנוע האמיתי מדולגות רק בלי מנוע, וב-CI הוא נדרש (OTZARIA_REQUIRE_SEARCH_ENGINE: '1').
חיזוקים (3/3 חזרו, הקובץ הישן מ-dev עובר והחדש נכשל רק בבדיקה): הסרת !isControlPressed (old 7/0, new 6/1); smart terms {w:[w]} (old 12/0, new 11/1); advanced perWord=[[w]] (old 12/0, new 11/1). בדיקות החיזוק שומרות את הטענות הישנות (הטקסט נשאר akuo).
ספירות test/search: בסיס e34af2750 ‏1788/5/2 → ענף 1782/5/2 (‎−6 = ההסרות; אותם 2 כישלונות root ב-library_index_life_test) — זהה למדווח.
כיסוי test/search: ‏30,614 → 30,612; אבדו רק indexing_repository.dart:2857-2858 (ההמתנה אחרי slice ≥ 8ms, תלוי זמן; הענף לא נוגע ב-indexing; בריצת test/indexing של קבוצה אחרת הן כוסו דווקא בענף).
analyze/format נקיים על 6 הקבצים; רק test/; תגי issue: אין בשורות שהוסרו (ההערה עם #3103 נשארה). הענף מכיל את upstream/dev e34af2750.
להחלטת המתאם: search_navigation_tree_test.dart רשום ב-testaudit-openprs.txt בשביל #7085, אבל #7085 נסגר בלי מיזוג ב-20.12, ואף אחד מ-62 ה-PR הפתוחים היום לא נוגע באף אחד מששת הקבצים → אין חסימה (הרשומה ישנה).
"מי משתמש היום" נבדק דגימתית: fromLibrary — אין קורא ב-lib (רק fromLibraryAsync/cachedFor); SearchEngineGateway.count — אין קורא ב-lib. נכון, כמו ב"קוד מת".
סעיף 8 של QA.md — לא רלוונטי: שינוי בבדיקות בלבד.
