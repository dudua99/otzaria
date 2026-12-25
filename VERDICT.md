IN PROGRESS
ענף: test/audit-ta7, ראש b9bef6ff2 (קומיט אחד על upstream/dev 82a2d5085; מתמזג בלי התנגשות עם upstream/dev 8e3de824c).
כותרת מוצעת לקטע: בדיקות צורת הדף: חיזוק בדיקת מקש הרווח
תיקייה: tzurat_hadaf — בדיקה אחת חוזקה (talmud_daf_view_test); 5 בדיקות חדשות אחרות מ-dev (printing/shaped_text, tzurat_hadaf) נשארו.
אימות: test/tzurat_hadaf בסיס 672/0/8 = ענף 672/0/8; כיסוי 0 אבד / 0 נוסף; analyze/format נקיים; רק test/.
25.12 (T2): נבדקו 10 קבצי בדיקה חדשים מ-dev (book_common, bookmarks, pdf_book, printing) ו-15 קבצים עם בדיקות חדשות מאז 82a2d5085 — כולם נשארו, אין קומיט חדש.
למה IN PROGRESS: ארבעה קבצים בתחום עדיין חסומים על ידי PR פתוח (נבדק 25.12, 39 PR פתוחים): link_anchor_markers_test ו-commentary_print_markers_test — #7669; commentator_name_matching_test — #8224; printing_screen_export_profile_test — #3036.
החלטה לרכז: CLOSE ta7 ב-QUEUE.md (והענף מוכן ל-QA כפי שהוא), או לחכות ל-PR-ים האלה.
25.12 18:50Z (T2): נבדקה בדיקה חדשה מ-dev ב-book_common/report_menu_entry_test (#8211) — נשארה, אין קומיט חדש. החסימות בעינן (36 PR פתוחים): גם commentator_links_preview_test (#8114 #8252) ו-pdf_book_bloc_test (#8213).
25.12 21:55Z (T2): נבדק קובץ חדש מ-dev — pdf_book/pdf_outline_collapse_all_test (‏3 בדיקות, issue #8225) — כולן נשארו, אין קומיט חדש. הענף מתמזג בלי התנגשות עם upstream/dev 52cd389b0. החסימות בעינן (31 PR פתוחים): #7669 #8224 #3036 #8213 #8114.
