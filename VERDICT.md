READY
ענף: test/audit-ta13c — ראש 7924004be (קומיט החיזוק 59da6b8f8 + מיזוג upstream/dev cfbd210aa, T1 29.12).
כותרת הקטע: בדיקות find_ref: חיזוק בדיקת שם המסכת המלא באיתור
למה ענף חדש: test/audit-ta13 מוזג (#7810) ו-test/audit-ta13b כבר READY+QA בראש b4df6ddf9 — לא נגעתי בו כדי לא לבטל את ה-QA שלו.
find_ref — בדיקה אחת חוזקה (find_ref_tractate_initials_tail_test:118, קלט בלי "דף"); find_ref_amud_mark_rank_test (4) ושאר find_ref_tractate_initials_tail_test (9) נשארו.
מוטציות: הסרה נשקלה ונדחתה — מוטציה בשני הכללים יחד ב-4419-4420 נתפסת רק על ידי הבדיקה הזו; חיזוק: ‎!_namesTractate‎ → true ב-4419 — ישנה עוברת, חדשה נכשלת.
אימות: test/find_ref בסיס 1331/0/6 ← ענף 1332/0/6; כיסוי 0 אבד; analyze/format נקיים; רק test/.
הערה לרכז: גם אחרי החיזוק שבירה של ‎_isExplicitPageToken‎ לבדה בשורה 4420 לא נתפסת בשום בדיקה (פער כיסוי, לא בדיקה חלשה) — לא הוספתי תרחיש חדש.
29.12 (T1): הענף התנגש ב-dev (#8298 עטף מחדש את הבדיקה ב-find_ref_tractate_initials_tail_test) — מוזג dev, נשמרה הגרסה המחוזקת; test/find_ref ב-dev ‏1366/0/6 ← ענף 1367/0/6; המוטציה (:4563 ‎!_namesTractate‎ → true) חוזרת על dev החדש; analyze/format נקיים; merge-tree נקי.
