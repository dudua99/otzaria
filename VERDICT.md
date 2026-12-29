READY
ענף: test/audit-ta4f @ 0bf1c78ff (2 קומיטים, 2 קבצים, ‎+8 −9) — QA בלי קומיטים חדשים.
כותרת לקטע: בדיקות פרשת השבוע בלוח השנה: חיזוק שתי בדיקות שלא בדקו את מה שבשמן
QA (T2, 29.12): שתי המוטציות שוחזרו בעותק נפרד של lib, כשהבדיקה הישנה (מ-upstream/dev) והחדשה רצות יחד:
- parasha_navigation.dart:78 בלי `entry.parentId == null &&` — הישנה עוברת, החדשה נכשלת (רק היא).
- parasha_navigation.dart:38 ‏`week < 4` ← `week < 2` — הישנה עוברת, החדשה נכשלת; כל test/tools/calendar במוטציה: ‏796 עברו / 12 דולגו / 1 נכשלה (רק הבדיקה החדשה).
ספירות: helpers+widgets — בסיס f69e21f78 ‏396/0/0 = ענף 396/0/0. כיסוי 8725 = 8725, אותן שורות בדיוק (parasha_navigation 25, calendar_times_panel 412).
"מי משתמש היום" נבדק ב-git grep: parashaLine ← openWeeklyParasha (:110) ← calendar_times_panel.dart:704; weeklyParasha ← _buildParashaButton (:695) — נכון.
analyze/format נקיים; רק test/; תגית PR #8312 נשארה בשם; merge-tree עם upstream/dev f69e21f78 נקי; אף אחד מ-57 ה-PR-ים הפתוחים (29.12 ~04:20Z) אינו נוגע בשני הקבצים.
תיקון ב-BODY: "כל שאר test/tools/calendar (800 בדיקות) עוברות" ← 796 עברו + 12 דולגו; הבסיס עודכן ל-f69e21f78.
