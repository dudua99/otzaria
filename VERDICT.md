IN PROGRESS
ענף: test/audit-ta7, ראש a38bf40eb (מוזג עם upstream/dev 29ee380c6; 6 קומיטים של בדיקות — קובץ אחד וסוג אחד בכל קומיט).
כותרת מוצעת לקטע: בדיקות PDF, סימניות וצורת הדף: הסרת כפילויות וחיזוק בדיקות חלשות
תיקיות: pdf_book ‏-7 (full_journey ‏-2, scrollbar ‏-5) + 2 חוזקו (pdf_commentary_lazy_list, 3 מקרים; pdf_reader_position, 3 מקרים), bookmarks ‏-1, tzurat_hadaf — 1 חוזקה; printing — הקובץ החדש נקרא, הכול נשאר.
26.12 19:50Z (T1): dev זז ל-29ee380c6 (#8246, #8260). נקראו הבדיקות החדשות: pdf_reader_position (4) — חוזקו 3 מקרי 'לפני הפריסה הראשונה' (נבדק רק העמוד הסופי; מוטציה: הסרת pendingPageJump מ-_initialViewerPage — ישנה 3/3 עוברת, חדשה נכשלת ב-2; אף בדיקה אחרת לא תופסת); printing_screen_open_preview_count (4) — נשארו, כל מקרה נכשל לבדו במוטציה משלו.
26.12 06:50Z (T2): חוזקו בדיקות קיצור הדיווח #2678 ב-pdf_commentary_lazy_list_test (הערה פתוחה מהריצה הקודמת): עכשיו נבדק שהקיצור מתחיל את הדיווח (קריאת תוכן המפרש), לא רק שהמקש נצרך. מוטציה: הסרת _reportCommentaryError — ישנה 3/3 עוברת, חדשה 3/3 נכשלת.
הערה (לא תוקן, מחוץ לתחום — text_book מוזג): text_book/view/commentary_right_click_selection_test:499 עם אותה חולשה; אפשר לחזק באותה דרך (Link שסופר קריאות של content).
אימות: שלוש התיקיות בסיס 29ee380c6 ‏2123/9/0 ← ענף 2115/9/0 (‎-8); כיסוי: 0 אבד (pdf_commentary_lazy_list זהה לפני/אחרי), 62 שורות של tabs_bloc מכוסות ב-test/tabs/bloc; analyze/format נקיים על 6 הקבצים; רק test/; אף PR פתוח (35) לא נוגע בהם.
למה IN PROGRESS: קבצים בתחום עדיין חסומים על ידי PR פתוח (26.12 19:50Z, 35 PR פתוחים): link_anchor_markers_test + commentary_print_markers_test (#7669), commentator_name_matching_test (#8224), printing_screen_export_profile_test (#3036), commentator_links_preview_test (#8114), pdf_book_bloc_test + history_capture_on_close_test (#8213).
החלטה לרכז: CLOSE ta7 ב-QUEUE.md (והענף מוכן ל-QA כפי שהוא), או לחכות ל-PR-ים האלה.
