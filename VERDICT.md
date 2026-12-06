READY
QA בלתי תלוי ל-6706r (rebase של PR #6706, issue #6610). לא נדרשו קומיטים חדשים.
ענף: fix/inline-markers-single-render-6610-v2, ראש 289e6a35acbdca51c4c36683e774d0f4831c62c7 (4 קומיטים מעל upstream/dev 16521c1fc, בלי merge).
כותרת PR: תיקון issue #6610 — הצגת הטקסט בפתיחה רק עם ציוני המפרשים. Closes #6610.
נאמנות ה-rebase: diff -w מול הענף הישן זהה, חוץ מהזחת ה-Stack בתוך TrackpadPinchListener של dev (#3975). קוד dev לא שונה.
הבדיקה החדשה על dev: לא מתקמפלת (awaitingInitialLinks לא קיים ב-TextBookLoaded). בענף: 3/3 עוברות.
סוויטה: test/text_book + test/tabs + 5 הקבצים הנוספים (middle_click_autoscroll, touch_pinch_scale_recognizer, design_system_hot_paths_perf, view_switch_reuses_open_tab, text_reader_responsive):
ענף 4685 עברו, 2 דולגו, 1 נכשלה; בסיס 4682 עברו, 2 דולגו, 1 נכשלה (4491/2/1 + 191/0/0). ההפרש = 3 הבדיקות החדשות.
הכישלון זהה בשניהם: page_shape_super_commentary_wait_test (קיים ב-dev, עובר בהרצה נפרדת).
analyze ו-format נקיים; ui_lint 0 הפרות חדשות.
merge-tree: נקי גם מול upstream/dev העדכני (e5a695d0c); מול 71 ה-PR הפתוחים — אין התנגשות חדשה.
Flutter 3.50.1. #6706 סגור; הרכז פותח PR מחליף מהענף -v2. ה-BODY הוא של היצרן, ללא שינוי.
בדיקה חזותית: אין שינוי חזותי חדש לעומת #6706.
