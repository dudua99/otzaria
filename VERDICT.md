NOT READY
NEEDS REPORTER INFO: שם קובץ ה-PDF (או הקובץ עצמו), נוסח החיפוש המדויק, ערך "מרחק בין מילים" ושאר האפשרויות שנבחרו, ומספר העמוד שבו נמצאת התוצאה החסרה; וגם דוגמה אחת למקרה "מודגש בעמוד אך לא מופיע בחלונית התוצאות".
סיבה: אי אפשר לשחזר בלי מסמך ושאילתה. הגיליון כללי ("קרה לי... במסמכי PDF"), והמדווח עצמו כותב שבמסמכים אחרים תוצאה בשתי שורות כן נמצאה.
מה נבדק בקוד (upstream/dev 0cce7d14b, מנוע otzaria_search_engine בנעיצה ee0555d1):
- ספר PDF נשלח למנוע בעמודים (IndexingRepository._addPdfBookToEngine → addPdfBookBytes); במנוע כל עמוד הוא מסמך אחד (rust/src/api/search_engine.rs add_pdf_pages), כך ששורות שונות באותו עמוד נמצאות באותו מסמך.
- במנוע יש בדיקות קיימות בדיוק לתרחיש שתואר: word_distance_matches_across_the_lines_of_a_page, any_order_matches_across_the_lines_of_a_page, the_reported_search_matches_across_several_lines (pdf_page_tests.rs), ומעבר בין עמודים pdf_pages_join_across_the_page_break_and_read_past_a_dropped_line (cross_line_tests.rs). לפי תיעוד cross_line.rs ביטוי חוצה לכל היותר מעבר אחד, ולא חוצה כותרות/שורות ריקות/שורה שנשמטה בחילוץ — ייתכן שזה ה"קטעים השונים", אבל בלי דוגמה זו השערה.
- גם אם יימצא פגם, התיקון כנראה שייך למנוע (Otzaria/otzaria_search_engine) ולא לאפליקציה.
לא נוצר ענף קוד ולא נדחף תיקון. הגיליון פתוח (חיפוש 3.12), אין PR פתוח שמזכיר אותו.
המלצה למתאם: לבקש מהמדווח את הקובץ והשאילתה, ואז להחזיר לתור עם notes/6600.md.
