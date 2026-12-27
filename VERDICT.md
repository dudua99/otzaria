READY
ענף: test/audit-ta13e @ 901c09591 (מ-upstream/dev e34af2750, אחרי #8213). 3 קומיטים, 3 קבצים תחת test/ בלבד, +76 −5.
כותרת: בדיקות indexing ו-semantic_search: חיזוק שלוש בדיקות חלשות
נבדקו: 7 קבצים חדשים + עזר שנוספו ב-#8213 (קריאה מלאה) וכל מקרה ש-#8213 שינה ב-test/indexing וב-test/semantic_search. ~115 הגדרות בדיקה: ~112 נשארו, 3 חוזקו (release_index_builder_cli, semantic_keyed_update, indexing_pause_economy), 0 הוסרו.
מוטציה לכל חיזוק: הבדיקה הישנה עוברת, החדשה נכשלת (פירוט ב-BODY).
ריצות: indexing/services+semantic_search ‏916/12/1 בבסיס = בענף (הכישלון בשניהם: semantic_models_test chmod כ-root); indexing/repository ‏333/0/0 = 333/0/0. כיסוי: לא אבדה שורה (+1).
analyze/format נקיים. אין קובץ מ-openprs. keyed_semantic_backend_test דורש SEFORIM_SEMANTIC_TEST_LIBRARY (רץ רק ב-CI) — נקרא, לא הורץ כאן.
צריך QA (qa-ta13e-g) — לא T3.
