READY
ענף: test/audit-ta3e @ 36c618ddb — קומיט אחד על upstream/dev 6e2933a3e (קובץ אחד, ‎-17 שורות).
כותרת מוצעת לקטע: בדיקות רשימות: הסרת בדיקת קיבוץ כפולה
קבוצה חדשה ליד ta3: test/audit-ta3, ta3c, ta3d כבר READY ועברו QA ולא נגעתי בהם.
28.12 (T1): dev 6e2933a3e שינה 3 קבצים של ta3 (items_list_view_test, tour_cubit_test, short_window_state_screens_test). כולם נקראו: 1 הוסרה (items_list_view_test:245, כפילות של :279; מוטציה ב-items_list_view.dart:290 → 5 בדיקות נכשלות), השאר נשארו.
אימות: test/widgets/lists בסיס 165/0/0 ← ענף 164/0/0; כיסוי 4082 = 4082; analyze/format נקיים; רק test/.
נדרש: QA בלתי תלוי (qa-ta3e-g, לא T1).
