READY
‏5672t — תיקון UIL-015 ב-PR #5672 (‏#3797), ענף feat/dense-tabs-close-active-only-3797. ראש: 3748ffc13 (ללא קומיט חדש בריצה זו).
התיקון כבר נדחף ע"י ה-QA של 5672s (‏4aa87f372 + 3748ffc13): הצבעים הקשיחים Color(0xFFFFFFFF)/Color(0x00FFFFFF) במסכת ה-dstIn הוחלפו ב-colorScheme.onSurface (אטום) ו-Colors.transparent, בלי allow ובלי שינוי תקרות/config.
אימות עצמאי בריצה זו (Flutter 3.50.1, הגרסה של CI ב-upstream/dev):
- ui_lint: ב-296ac9f96 ‏UIL-015 = 2 חדשות (custom_title_bar.dart:1741); ב-3748ffc13 ‏0 חדשות בכל הכללים (UIL-015: 0, allow 5/5 כמו ב-baseline).
- dart analyze + dart format על custom_title_bar.dart נקיים.
- אין שינוי התנהגות: dstIn לוקח רק שקיפות; onSurface נבנה תמיד מ-ColorScheme.fromSeed (AppThemeData.createColorScheme) ולכן אטום בכל ערכות הנושא (copyWith משנה רק surface*/secondaryContainer).
- בדיקות: כל קבצי הבדיקה שמייבאים את custom_title_bar.dart (‏7 קבצים: custom_title_bar_test, title_bar_tab_hover_rebuild, title_bar_active_pane_rebuild, tab_close_button_tooltip_semantics, move_selected_tabs_to_workspace, main_window_library_load_failure, panes_tabs_responsive) — ענף 393/393 עוברות; 296ac9f96: ‏393/393.
- merge-tree מול upstream/dev נקי.
BODY.md = עותק של BODY של prbody/5672s-qa (תגובה ל-palmoni5); הוא כבר מזכיר שהכותרת מוסתרת מתחת ל-X — לא נדרשה תוספת.
כותרת PR: ללא שינוי (PR קיים). אין הגדרה חדשה. בדיקה חזותית: לא נדרשת (אותה שקיפות בדיוק).
