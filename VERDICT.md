IN PROGRESS
ענף: test/audit-ta7, ראש 50a48fc51 (מוזג עם upstream/dev 6e2933a3e; 10 קומיטים של בדיקות — קובץ אחד וסוג אחד בכל קומיט).
כותרת מוצעת לקטע: בדיקות PDF, סימניות, היסטוריה וצורת הדף: הסרת כפילויות וחיזוק בדיקות חלשות
תיקיות: pdf_book ‏-8 (full_journey ‏-2, scrollbar ‏-5, pdf_book_bloc ‏-1) + 2 זוגות אוחדו (pdf_book_bloc) + 5 חוזקו (pdf_commentary_lazy_list, pdf_reader_position, pdf_book_bloc ×3), bookmarks ‏-1, tzurat_hadaf — 1 חוזקה, history — 1 חוזקה.
28.12 (T2): dev 6e2933a3e (ספרייה/איתור/חיפוש כחלוניות צד) שינה 11 קבצים בתחום (סימניות, היסטוריה, book_common) — כולם נקראו: התאמות לממשק החדש בלי טענה שאבדה, הכול נשאר; history_time_test.dart החדש — חוזקה אחת (גבול אתמול/שלשום לא נבדק משני צדדיו; מוטציה ‎-1←‎-2: ישנה עוברת, חדשה נכשלת).
אימות: ארבע התיקיות (pdf_book, bookmarks, tzurat_hadaf, history) בסיס 6e2933a3e ‏2313/9/0 ← ענף 2303/9/0 (‎-10: 9 הוסרו, 2 נעלמו באיחוד, +1 מקרה לולאה); כיסוי test/history זהה (פרט לשורה תלוית תזמון ב-error_log_file.dart:202); analyze/format נקיים על 8 הקבצים; רק test/.
למה IN PROGRESS: קבצים בתחום עדיין חסומים על ידי PR פתוח (28.12, 79 PR פתוחים): link_anchor_* + commentary_print_markers_test + tur_seif_print_test (#7669), commentator_name_matching_test (#8224), printing_screen_export_profile_test + word_export_service_test (#3036), commentator_links_preview_test (#8114, #8313).
החלטה לרכז: CLOSE ta7 ב-QUEUE.md (והענף מוכן ל-QA כפי שהוא), או לחכות ל-PR-ים האלה.
