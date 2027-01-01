READY
ענף: test/audit-ta8f @ 0a6261d98 (מ-upstream/dev 1c6c0fe91). שני קומיטים, שני קבצים תחת test/ בלבד, ‎+10.
כותרת מוצעת לקטע: בדיקות נגישות והגדרות: חיזוק שתי בדיקות חלשות
accessibility: 1 חוזקה (T2, f8fcbd275 — state_rows_windows_role_test, followNikudChip בודק את ערך toggled).
settings/panels: 1 חוזקה (T1, 0a6261d98 — tikkun_korim_settings_panel_test 'שינוי בתוך הכלי מופיע במסך ההגדרות שנשאר פתוח': בדקה רק findsNothing של הכיתוב הישן; עכשיו ערך המתג false→true והכיתוב החדש. מוטציות value: false (:188) וכיתוב מופעל אחר (:186) — הישנה עוברת, החדשה נכשלת).
T1 ו-T2 עבדו על ta8 באותו זמן (שתי טענות ב-claim/ta8); T2 סימן את קובץ תיקון קוראים kept, T1 מצא את החולשה — הקומיט של T1 נוסף מעל הענף של T2 (fast-forward).
אימות: test/accessibility 8/0/0 = 8/0/0, כיסוי 1282 = 1282 (T2); test/settings/panels + theme/system_motion_test ‏177/0/0 = 177/0/0, כיסוי 9,450 = 9,450 (T1). analyze/format נקיים על שני הקבצים. אף PR פתוח (71 refs/pull/*/merge, 01.01) לא נוגע בקבצים — חוץ מ-#2487/#3925/#5515/#6540 הישנים (בסיס 08.2026): merge-tree — אין קונפליקט חדש מול dev.
דולגו (PR פתוח): design_system/side_pane_specs_test, design_system/contracts/book_layout_action_test, settings/tabs/about_sources_links_test, navigation/custom_title_bar_test (#8621).
נדרש: QA בלתי תלוי (qa-ta8f-g) — לא T1 ולא T2 (שניהם כתבו קומיטים) → T3.
