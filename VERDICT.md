IN PROGRESS
ענף: test/audit-ta7, ראש aeb1bf26e (מוזג עם upstream/dev 58c150322; 11 קומיטים של בדיקות — קובץ אחד וסוג אחד בכל קומיט).
כותרת מוצעת לקטע: בדיקות PDF, סימניות, היסטוריה, צורת הדף וציוני מפרשים: הסרת כפילויות וחיזוק בדיקות חלשות
תיקיות: pdf_book ‏-8 (full_journey ‏-2, scrollbar ‏-5, pdf_book_bloc ‏-1) + 2 זוגות אוחדו (pdf_book_bloc) + 5 חוזקו (pdf_commentary_lazy_list, pdf_reader_position, pdf_book_bloc ×3), bookmarks ‏-1, tzurat_hadaf — 1 חוזקה, history — 1 חוזקה, book_common/utils ‏-4 (link_anchor_markers).
28.12 22:05Z (T2): ‏#7669 נסגר בלי מיזוג — link_anchor_markers_test (52) ו-commentary_print_markers_test (6) נקראו במלואם. 4 כפילויות הוסרו מ-link_anchor_markers (קומיט aeb1bf26e; לכל אחת מוטציה שנתפסת בבדיקות שנשארו: 2/26/3/24 נכשלות); commentary_print_markers — הכול נשאר.
אימות: חמש התיקיות (pdf_book, bookmarks, tzurat_hadaf, history, book_common/utils) בסיס 58c150322 ‏2569/9/0 ← ענף 2555/9/0 (‎-14: 13 הוסרו, 2 נעלמו באיחוד, +1 מקרה לולאה). כיסוי book_common/utils ‏4277 = 4277 שורות (link_anchor_markers.dart ‏347 = 347). analyze/format נקיים על 9 הקבצים; רק test/; אף PR פתוח (69, 22:00Z) לא נוגע בהם.
למה IN PROGRESS: קבצים בתחום עדיין חסומים על ידי PR פתוח: commentator_name_matching_test (#8224), printing_screen_export_profile_test + word_export_service_test (#3036), commentator_links_preview_test (#8114, #8313).
החלטה לרכז: CLOSE ta7 ב-QUEUE.md (והענף מוכן ל-QA כפי שהוא), או לחכות ל-PR-ים האלה.
