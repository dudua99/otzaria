READY
QA בלתי תלוי (T3) של prbody/ta14d-g-fix — ענף test/audit-ta14d @ fb345b8ea (קומיט אחד, T2). אין קומיטי תיקון.
כותרת: בדיקות app_report: חיזוק בדיקת תוכן הדיווח שנשלח
1. חיזוק: שתי המוטציות שוחזרו — lib/app_report/bloc/app_report_bloc.dart:638 אבחון `{}` ו-:639 יומן `''`: הבדיקה הישנה עוברת, החדשה נכשלת (בכל אחת).
2. אין כפילות: 'איסוף הצרופות מעביר לטופס' בודקת את מצב הטופס ולא את הדיווח שנשלח; 'החרגת הצרופות' בודקת רק null.
3. "מי משתמש היום": נכון; נוסף קורא שלישי ל-BODY (report_drafts_section.dart:95).
4. test/app_report בסיס f742cba60 559/0/0 = ענף 559/0/0; כיסוי 8401 = 8401, 0 אבדו; analyze/format נקי; merge-tree מול upstream/dev נקי; רק test/; אין PR פתוח שנוגע בקובץ.
הערה לרכז: ta14c (T3, personal_notes_manager_loading_test) וקבוצה זו נפרדות, בלי קובץ משותף. אותה חולשה (isNotNull על אבחון שנשלח) קיימת גם ב-test/app_report/crash_report_flow_test.dart:180 ('always: שולח auto_crash') — לא חלק מקבוצה זו.
