IN PROGRESS
ענף: test/audit-ta7, ראש f6c0ac881 (מוזג עם upstream/dev f742cba60; 5 קומיטים של בדיקות — קובץ אחד וסוג אחד בכל קומיט).
כותרת מוצעת לקטע: בדיקות PDF, סימניות וצורת הדף: הסרת כפילויות וחיזוק בדיקות חלשות
תיקיות: pdf_book ‏-7 (full_journey ‏-2, scrollbar ‏-5) + 1 חוזקה (pdf_commentary_lazy_list, 3 מקרים), bookmarks ‏-1, tzurat_hadaf — 1 חוזקה.
26.12 06:50Z (T2): חוזקו בדיקות קיצור הדיווח #2678 ב-pdf_commentary_lazy_list_test (הערה פתוחה מהריצה הקודמת): עכשיו נבדק שהקיצור מתחיל את הדיווח (קריאת תוכן המפרש), לא רק שהמקש נצרך. מוטציה: הסרת _reportCommentaryError — ישנה 3/3 עוברת, חדשה 3/3 נכשלת.
הערה (לא תוקן, מחוץ לתחום — text_book מוזג): text_book/view/commentary_right_click_selection_test:499 עם אותה חולשה; אפשר לחזק באותה דרך (Link שסופר קריאות של content).
אימות: שלוש התיקיות בסיס 2119/9/0 ← ענף 2111/9/0 (‎-8; הורץ שוב אחרי החיזוק); כיסוי: 0 אבד (pdf_commentary_lazy_list זהה לפני/אחרי), 62 שורות של tabs_bloc מכוסות ב-test/tabs/bloc; analyze/format נקיים; רק test/; 28 ה-PR הפתוחים לא נוגעים בקובץ החדש.
למה IN PROGRESS: חמישה קבצים בתחום עדיין חסומים על ידי PR פתוח (26.12, 28 PR פתוחים): link_anchor_markers_test + commentary_print_markers_test (#7669), commentator_name_matching_test (#8224), printing_screen_export_profile_test (#3036), commentator_links_preview_test (#8114), pdf_book_bloc_test + history_capture_on_close_test (#8213).
החלטה לרכז: CLOSE ta7 ב-QUEUE.md (והענף מוכן ל-QA כפי שהוא), או לחכות ל-PR-ים האלה.
