IN PROGRESS
ענף: test/audit-ta1, ראש 8d3c19e2b (בסיס upstream/dev 1f3cddd86). 21 קומיטים, קובץ אחד וסוג שינוי אחד בכל קומיט; רק test/ (14 קבצים, +‏/− ראו BODY).
כותרת PR: בדיקות text_book: הסרת כפולות וחיזוק בדיקות חלשות
תוכן: 19 הוסרו (18 כפילויות, 1 שלא יכולה להיכשל), 7 חוזקו, 3 אוחדו. הועברו ta1-4 ו-ta1-15; השאר מאצווה חדשה (view/ שורש).
בדיקות: view/ שורש + page_shape + widgets — בסיס 1999/0/0, ענף 1984/0/0. כיסוי 0 שורות אבודות. analyze/format נקיים. אף PR פתוח (55 נבדקו) לא נוגע בקבצים.
T3 18.12 17:04Z: נוספו 2 קומיטים ב-text_book_search_engine_route_test.dart (הסרה + איחוד; 53→51, כיסוי 0 אבד); anchor_markers_per_book_test.dart נקרא — הכול נשאר. text_book_screen_actions_test.dart נקרא במלואו (63) — איחוד אחד (76→75, כיסוי 0 אבד), השאר נשאר. text_book_search_screen_test.dart הושלם — 2 חיזוקים (27/27, כיסוי 0 אבד). note_error_report / section_source_link / text_book_title_overflow — נקראו, הכול נשאר. toc_navigator_screen_test הושלם — חיזוק אחד (39/39, כיסוי 0 אבד). selected_line_links_view_test הושלם — 3 הסרות וחיזוק אחד (119→116, כיסוי 0 אבד). כל קבצי האזור ברשומות; אימות כולל רץ.
עדיין IN PROGRESS: 13 קבצים ב-test/text_book/view/ (שורש) לא נקראו עד הסוף (רשימה ביומן claim/ta1) — הריצה הבאה ממשיכה.
שתי הסרות (שורות 12–13) הן כפילויות של test/utils/context_menu_optional_bloc_test.dart, שנמצא בקבוצת utils (prbody/ta5-g-fix). ה-PR של utils אינו מסיר את הבדיקות המקבילות האלה, כך שאין סדר מיזוג נדרש.
