READY
QA בלתי תלוי (T3) של prbody/ta3c-g-fix — ענף test/audit-ta3c @ c27ac09a7 (3 קומיטים, T1). אין קומיטי תיקון.
כותרת: בדיקות רכיבי ממשק: חיזוק שלוש בדיקות חלשות (כפתור מפוצל, ניווט בחיפוש קישורים, קיצורי בחירה)
1. שלוש המוטציות שוחזרו (הקובץ הישן בבסיס מול הקובץ החדש בענף):
   - bar_split_button.dart:124 menuEnabled בלי entries.isNotEmpty — בסיס 9/9 עוברות, ענף נכשלת 'בלי פריטי תפריט החץ מושבת ואינו פותח דבר'.
   - links_list_view.dart:639 Enter מתקדם במעגל — בסיס 18/18 עוברות, ענף נכשלת 'Enter בקישור האחרון נשאר בו'.
   - rtl_selection_shortcuts.dart:396 תמיד ExtendSelectionByCharacterIntent — בבסיס בדיקת SelectableRegion עוברת (נכשלות רק שתי בדיקות שדה הטקסט), בענף גם היא נכשלת.
2. אין הסרות. "מי משתמש היום" נכון (נבדק ב-git grep).
3. test/widgets/*_test.dart + commentary + text (124 קבצים): בסיס f742cba60 1374/0/0 = ענף 1374/0/0; כיסוי 18479 = 18479, 0 אבדו — שוחזר בדיוק.
4. analyze/format נקי על 3 הקבצים; merge-tree מול upstream/dev נקי; רק test/; אין PR פתוח שנוגע בקבצים.
