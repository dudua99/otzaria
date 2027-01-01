READY
QA בלתי תלוי (T2, 01.01) של prbody/ta4h-g-fix — ענף test/audit-ta4h @ 35a311017 (קומיט אחד של T1 על upstream/dev 8bd2d6a12). אין קומיטי תיקון.
כותרת הקטע: בדיקות הכלים: הסרת בדיקה כפולה במידות לוח הכלים
1. ההסרה: 'הלוח המלא של תשעה כלים מסודר 3×3' (tool_tile_metrics_test.dart:8) — balancedColumnsFor(408, 9) == 3 הוא האיבר התשיעי ברשימה המדויקת של 'עמודה יורדת רק כשהשורה האחרונה מתמלאת יותר' ([3,3,3,4,3,3,4,4,3]), ו-columnsFor(408) == 4 נקבע מאותה רשימה (עם 5 עמודות count=1 נותן 4; עם 3, count=4 נותן 2). אין תג issue בשורות שהוסרו.
2. המוטציות חוזרות (worktree נפרד על ראש הענף, הקוד שוחזר): columnsFor ‏+1 ‏(tool_tile_metrics.dart:36) → 1 עוברת, 2 נכשלות; columnsFor ‏−1 → 2 עוברות, 1 נכשלת; balancedColumnsFor שמחזיר תמיד columns → 2 עוברות, 1 נכשלת. בכל אחת הבדיקות שנשארו נכשלות.
3. "מי משתמש היום" נכון: tools_launcher_panel.dart:184 (toolGridColumns), :1358 ו-:1433 (balancedColumnsFor) ב-dev 0f5df3b1c.
4. ספירות: 29 קובצי test/tools ברמה העליונה — בסיס 8bd2d6a12 ‏461 עברו / 6 דולגו / 0 נכשלו; ענף 460 / 6 / 0 — שוחזר בדיוק. כיסוי 10,139 = 10,139; tool_tile_metrics.dart ‏47 = 47; אף שורה לא אבדה.
5. analyze/format נקיים; רק test/ (5−); הקובץ וה-lib לא השתנו ב-dev מ-8bd2d6a12 עד 0f5df3b1c, merge-tree מול 0f5df3b1c נקי. אף PR פתוח (62, ראשים נמשכו 01.01 18:55Z) לא נוגע בקובץ.
BODY.md: זהה ל-prbody/ta4h-g-fix.
