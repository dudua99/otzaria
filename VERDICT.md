IN PROGRESS
ענף: test/audit-ta6, ראש f85f278cd (קומיט אחד על upstream/dev 8e3de824c). ענף קבוצה חדש — ta6-3 כבר ב-dev (c4be98e89), אין מה להעביר.
כותרת מוצעת לקטע: בדיקות חיפוש: הסרת בדיקה כפולה בעץ הניווט
תיקייה: search — בדיקה אחת הוסרה (search_navigation_tree_test:1166, כפולה של :1319; מוטציה בהיפוך מצב הכפתור — המקבילה נכשלת).
נבדקו 25.12: שני קבצים חדשים מ-dev (search_scope_menu_select_all_matches, search_scope_menu_toggle) ושלושה ששוחררו כי ה-PR שחסם אותם נסגר (#7085, #6969): search_navigation_tree, search_facet_filtering_book_filter, search_scope_menu_search_actions; ובדיקות חדשות ב-scope_tree_test. כל השאר נשארו.
נשקל ונדחה: «"נקה הכל" לא מוצג כשאין שום בחירה» (search_scope_menu_search_actions) נראתה כפולה של select_all_matches_test, אבל עם תוצאה אחת היא עוברת בענף `facets.length < 2` — מסלול אחר; נשארה.
אימות: test/search בסיס 1650/4/0 ← ענף 1649/4/0 (‎-1); כיסוי 0 אבד; analyze/format נקיים; רק test/.
רוב test/search (כ-120 קבצים) נערך כרגע ב-PR הפתוח #8213 — הקבצים האלה דולגו (כולם כבר ביומן מסבבים קודמים, חוץ מהקובץ החדש search_tree_at_scope_selection_test).
למה IN PROGRESS: קובץ אחד חדש בתחום, test/search/search_tree_at_scope_selection_test.dart, לא נבדק כי #8213 הפתוח עורך אותו (כמו ב-ta7).
החלטה לרכז: CLOSE ta6 ב-QUEUE.md (והענף מוכן ל-QA כפי שהוא), או לחכות ל-#8213.
