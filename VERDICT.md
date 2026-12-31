READY
QA בלתי תלוי (T1, 31.12) של prbody/ta12d-g-fix — ענף test/audit-ta12d @ 7cecc0fd3 (קומיט אחד של T3 על upstream/dev aa70ad07f). אין קומיטי תיקון.
כותרת הקטע: בדיקות plugins/services: חיזוק בדיקת שמירת יום השימוש האחרון במעקב השימוש בתוספים
1. החיזוק: «הפעלה מחדש פותחת תקופה חדשה ושומרת את השימוש האחרון» (:132) — במקום isNotNull נבדק התאריך המדויק (יום recordUse, חתוך ליום מקומי כמו DateTime.parse של המחרוזת השמורה) ו-idleDaysOf == 0.
2. המוטציה שוחזרה ב-worktree נפרד: plugin_usage_tracker.dart:221 ‏`lastUsed: _day` במקום `record.lastUsed` — הקובץ הישן 38/0 עובר; הקובץ בענף 37/1 (נכשלת רק הבדיקה שחוזקה). באותה מוטציה כל 10 קובצי הבדיקה האחרים שמייבאים את המעקב (‏493 בדיקות) עוברים — אין בדיקה מקבילה.
3. "מי משתמש היום" נכון: restart ← plugin_system_bloc.dart:1096, :1134; lastUsedOf ← plugin_settings_screen.dart:505, unused_plugins_dialog.dart:181, tools_management_panel.dart:1343.
4. ספירות: test/plugins/services בסיס aa70ad07f ‏2460/0/12 = ענף 2460/0/12 (שוחזר). כיסוי: 24562 בבסיס → 24567 בענף, 0 שורות אבדו; plugin_usage_tracker.dart ‏194 = 194.
5. analyze/format נקיים; רק test/ (‎+3 −1); merge-tree מול upstream/dev aa70ad07f נקי; אף אחד מ-54 ה-PR הפתוחים (ראשים נמשכו 31.12) לא נוגע בקובץ; אין שורות עם תג issue שהוסרו.
BODY.md ללא שינוי מ-prbody/ta12d-g-fix (כל הטענות בו נבדקו ונכונות; "550 בדיקות ב-11 קבצים" — בהרצה שלי 493+38 ב-10 קובצי בדיקה + העוזר plugin_usage_harness).
