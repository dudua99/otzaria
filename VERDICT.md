READY
ענף: test/audit-ta6, ראש eabbcf2e4 (מוזג עם upstream/dev e34af2750; 7 קומיטים של בדיקות — קובץ אחד וסוג אחד בכל קומיט).
כותרת מוצעת לקטע: בדיקות חיפוש: הסרת כפילויות וחיזוק בדיקות חלשות
תיקייה: search — 6 בדיקות הוסרו (כפילויות), 3 חוזקו (Ctrl+Tab; priming חכם ומתקדם מול המנוע).
27.12 (T2): #8213 מוזג — נקראו ~30 קבצים חדשים/משוכתבים; 3 בדיקות ביטול מול מנוע מדומה הוסרו (אותו ביטול נבדק מול המנוע האמיתי), עם מוטציות.
27.12 (T3, 11:24Z–11:57Z): נקראו 9 הקבצים שנשארו מרשימת T2 (smart_in_book_highlight, search_engine_library, comma_category_facet, html_search_context, search_dialog_build_index_full_library, semantic_search_gateway, tantivy_search_results, index_freshness_update_integration, in_book_search_dialog_isolation): 8 נשארו; ב-smart_in_book_highlight חוזקה "engine smart prime…" (ההדגשה שנבדקה מתקבלת גם בלי priming) — מוטציה ב-seforim_highlight_prime.dart:117: הישנה עוברת, החדשה נכשלת. וגם "engine advanced prime paints the walk's matched terms" (אותה חולשה; קלט חדש: שגיאות כתיב על "טוו") — מוטציה ב-:132: הישנה עוברת, החדשה נכשלת.
כל 176 קובצי test/search ברשומה (search_tree_at_scope_selection ו-search_facet_filtering_rebuild נקראו ונשארו; עכשיו #8306 נוגע בהם — לא שונו).
אימות: test/search בסיס e34af2750 ‏1788/5/2 ← ענף 1782/5/2 (‎-6 = ההסרות); 2 הכישלונות זהים ותלויי root (chmod ב-library_index_life_test). כיסוי test/search כולה 30,614 ← 30,625: 4 שורות שאבדו תלויות-זמן (indexing_repository.dart:2857-2858 השהיה כל 8ms; seforim_backend.dart:726,732 מעקב פעם בשנייה) — מוסבר ב-BODY; seforim_highlight_prime 55 = 55; 4 קבצי הביטול 3838 = 3838 (T2). analyze/format נקיים; רק test/; אף PR פתוח לא נוגע בקבצים.
מוכן ל-QA (qa-ta6-g) — לא T2 ולא T3 (שניהם כתבו קומיטים בקבוצה).
