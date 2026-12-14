READY
בדיקת QA בלתי תלויה לענף test/audit-tikkun-ta4-4, ראש 16c014e66 (אין קומיטי תיקון — הענף נשאר כמו שהוא).
כותרת PR: בדיקות tikkun_korim/engine: הסרת בדיקה שלא בודקת ואיחוד בדיקות חוזרות
הסרה (1): הבדיקה רק עשתה print, בלי expect — אומת. מוטציה של שורות קצרות מדי (line_paginator.dart:285 ×0.6) → 19 כשלים בבדיקות שנשארו.
איחוד (3→1): כל ההצהרות נשמרו; 4 מוטציות ב-buildVersePartLines (סימון כפתוחה, manualCells=null, manualCells=[], מילים ב-words) — כל אחת מפילה את הבדיקה המאוחדת.
"מי משתמש היום" אומת: buildVersePartLines ← tikkun_korim_repository.dart:213; LineLayout/TikkunEngineImpl בשימוש ב-lib/tools/tikkun_korim.
מספרים שוחזרו: בסיס 225 / ענף 222, 0 כשלים (flutter 3.50.1, tool/flutter_test_in_ram.sh -j 1).
כיסוי: אין שורה ב-lib/tools/tikkun_korim שאיבדה כיסוי.
analyze/format נקיים על הקבצים שהשתנו (page_anchors_test.dart לא מפורמט, אבל כך גם ב-dev ולא נגעו בו). רק test/ השתנה; שום קובץ מ-testaudit-openprs; אין תגי issue בשורות שהוסרו.
merge-tree מול upstream/dev 46dd7454f נקי.
BODY.md נכתב מחדש לפי הכללים: נפתח ב-"## מה השתנה", בלי התווית KEEP באנגלית, ועם הוכחות מוטציה.
ללא שינוי חזותי — אין צורך בבדיקה ויזואלית.
