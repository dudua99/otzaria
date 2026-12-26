IN PROGRESS
ענף: test/audit-ta6, ראש f2569d737 (מוזג עם upstream/dev f742cba60; 3 קומיטים של בדיקות).
כותרת מוצעת לקטע: בדיקות חיפוש: הסרת כפילויות וחיזוק בדיקת Ctrl+Tab
תיקייה: search — 3 בדיקות הוסרו (כפילויות), 1 חוזקה.
26.12 (T2): נקראו במלואם 4 הקבצים ש-T3 סימן כקריאה חלקית (scope_tree, facet_filter_banner, typing_layout_fix_suggestion, in_book_snippet_style): 2 כפילויות הוסרו ב-scope_tree_test, Ctrl+Tab ב-typing_layout_fix_suggestion_test חוזקה (מוטציה), השאר נשארו.
אימות: test/search בסיס 1650/4/0 ← ענף 1647/4/0 (‎-3); כיסוי 0 אבד בקבצים הנבדקים; analyze/format נקיים; רק test/.
למה IN PROGRESS: test/search/search_tree_at_scope_selection_test.dart עדיין נערך ב-PR הפתוח #8213 (נבדק 26.12, 28 PR פתוחים).
החלטה לרכז: CLOSE ta6 ב-QUEUE.md (והענף מוכן ל-QA כפי שהוא), או לחכות ל-#8213.
