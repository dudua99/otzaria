READY
QA בלתי תלוי (T1, 26.12) של test/audit-ta2d — ראש 457b81555, קומיט אחד על upstream/dev f742cba60. לא נדרשו קומיטים נוספים.
כותרת הקטע: בדיקות מודלי תוספים: חיזוק בדיקת bookUids בפריטי דיאלוג החיפוש
1. שורת החיזוק היחידה: המוטציה חזרה ב-worktree של upstream/dev — plugin_search_dialog_item.dart:223 ‏supported → const {categoriesField}: הבדיקה הישנה עוברת (18/18), החדשה נכשלת (17/1). הקוד שוחזר.
   הערה: תחת אותה מוטציה נכשלת גם plugin_extended_validator_startup_test («bookUids ו-bookCategories מפתחות מסנן ריקים…») — היא כבר מצוינת בגוף כבדיקה מקבילה; החיזוק עדיין נכון לפי כלל «השם מול הקלט» (השם הבטיח bookUids והקלט לא הפעיל אותו), ומוסיף בדיקה ברמת isVisibleIn מול היקף ספר.
2. אין הסרות בקבוצה.
3. «מי משתמש»: fromPayload ‏— plugin_search_dialog_registry.dart:44, plugin_extended_validator.dart:1252; isVisibleIn ‏— search_dialog.dart (3), plugin_search_results_actions.dart:90, external_search_results_section.dart:253. נכון.
4. test/plugins/models: בסיס 244/0/0 = ענף 244/0/0 (שוחזר). כיסוי 1752 = 1752 (שוחזר). dart analyze — No issues; dart format — 0 changed. diff — רק test/ (קובץ אחד). הקובץ לא ברשימת ה-PR הפתוחים. merge-tree מול upstream/dev נקי.
אין החלטות פתוחות.
