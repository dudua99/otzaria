READY
ענף: test/audit-ta1, ראש 8d3c19e2b (בסיס upstream/dev 1f3cddd86; merge-tree מול dev עדכני 12f37c22c נקי). 21 קומיטים, קובץ אחד וסוג שינוי אחד בכל קומיט; רק test/ (14 קבצים).
כותרת PR: בדיקות text_book: הסרת כפולות וחיזוק בדיקות חלשות
תוכן: 19 הוסרו (18 כפילויות, 1 שלא יכולה להיכשל), 7 חוזקו, 3 אוחדו. הועברו ta1-4 ו-ta1-15; השאר מאצוות חדשות (view/ שורש, page_shape, widgets).
כל קבצי האזור ברשומות claim/ta1 (T3 18.12 השלים את הקבצים שנשארו: anchor_markers_per_book, search_engine_route, screen_actions, search_screen, toc_navigator, selected_line_links, ושלושה קבצים שנשארו חלקיים — הכול נקרא במלואו).
אימות כולל: 156 קבצים ב-view/ + page_shape + widgets — dev 1999/0/0 → ענף 1978/0/0 (‎-21 = 19 הסרות + 2 איחודים). כיסוי: 47390 → 47432; שורה אחת "אבדה" (plugin_system_database.dart:100, פתיחת מסד ברקע — 39 שורות באותו קובץ התהפכו לכיוון השני; תזמון). לכל קובץ שהשתנה בנפרד — 0 שורות אבודות.
analyze/format נקיים על 14 הקבצים. issue tags: #4394, #3690 נשמרו.
רשימת ה-PR-ים הפתוחים (notes/testaudit-openprs.txt) מסמנת שלושה קבצי widgets/ בגלל #6918 — ה-PR הזה נסגר ב-14.12 (נבדק ב-search API), אז אין התנגשות. מומלץ לנקות את #6918 מהרשימה.
שתי הסרות (שורות 12–13) הן כפילויות של test/utils/context_menu_optional_bloc_test.dart (קבוצת utils) — ה-PR של utils אינו מסיר את המקבילות, אין סדר מיזוג נדרש.
נדרש QA לענף המאוחד (qa-ta1-g).
