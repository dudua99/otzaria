READY
QA בלתי תלוי (T3) של prbody/ta6b-g-fix — ענף test/audit-ta6b @ a3a3b1920 (4 קומיטים על upstream/dev 6e2933a3e; נבנה על ידי T1, התוצאה נכתבה על ידי T2). אין קומיטי תיקון בענף.
כותרת: בדיקות חלונית החיפוש: חיזוק בדיקות חלשות והסרת כפילויות
1. חיזוקים — כל המוטציות שוחזרו (הישנה עוברת, החדשה נכשלת):
   - search_panel_rows_test: הסרת `_send(value)` ב-_onTyped; הסרת `_setText(value)` (החיתוך בשדה).
   - search_panel_surface_test: applyToAllWords בלי useSharedOptions; ובנוסף מוטציה שלי — sharedOptions לא מקבלות את הגדרות המילה (בלי addAll) — גם היא נתפסת רק בחדשה.
2. הסרות — שתיהן אומתו, כל אחת בשתי מוטציות:
   - '3 פריטים' (scope_lazy): `count + 1` → נכשלות search_scope_menu_test:223 + 'שני ספרים שאחד מהם אינו בספרייה'; סף השמות `<= 2` → `<= 3` → נכשלת search_scope_menu_test:223.
   - '"חזור" סוגר קודם את הרשימה' (surface): contentBack שמחזיר תמיד false, ו-SidePanelsController.back שמתעלם מ-contentBack → בשתיהן נכשלת side_panel_host_test:392 (דרך מקש החזרה האמיתי).
3. "מי משתמש היום": נכון. תוקנו ב-BODY שני ניסוחים: applyToAllWords נקראת גם מ-openWordOptions (search_query_words.dart:142, עריכת כרטיסייה search_dialog.dart:567) — "אף בדיקה אחרת לא לוחצת על הכפתור" במקום "לא מפעילה"; בשורה 3 — ScopeTree.cachedFor נקרא גם עם 3 קטגוריות, רק השמות לא נקראים.
4. test/search בסיס 6e2933a3e ‏1783/5/2 = ענף 1781/5/2 (ההפרש = 2 ההסרות; 2 הכשלים זהים: library_index_life_test, הרשאות כ-root). side_panel_host_test + surface: 24/0/0.
   כיסוי: 31355 → 31359; 5 שורות back/contentBack מכוסות ב-test/navigation, 3 שורות תזמון לא קשורות (פירוט ב-BODY).
5. analyze/format נקיים; merge-tree מול upstream/dev aec3621e8 נקי; רק test/; אף אחד מ-76 ה-PR הפתוחים (28.12) לא נוגע בשלושת הקבצים; אין תגי issue בשורות שהוסרו.
