READY
QA בלתי תלוי (T3, 01.01) של prbody/ta8f-g-fix — ענף test/audit-ta8f @ 0a6261d98 (שני קומיטים על upstream/dev 1c6c0fe91: f8fcbd275 של T2, 0a6261d98 של T1). אין קומיטי תיקון.
כותרת הקטע: בדיקות נגישות והגדרות: חיזוק שתי בדיקות חלשות
1. אין הסרות — שתי השורות הן חיזוק בלבד (‎+10, אף expect לא הוסר).
2. f8fcbd275 (state_rows_windows_role_test, followNikudChip): המוטציה של השורה חוזרת ב-worktree נפרד — toggled: linked → true (text_display_profile_editor.dart:218): הקובץ של dev 8/8 עוברות, הקובץ בענף 7/1 (נכשל 'followNikudChip: switch עם מצב'); עם המוטציה test/text_display + settings/tabs/text_display_settings_section_test + הקובץ הישן: 115/0/0, ו-shortcuts/dynamic_shortcut_test ‏12/0/0 — אף בדיקה אחרת לא תופסת. מוטציה נוספת שלי toggled: !linked — הישנה עוברת, החדשה נכשלת.
3. 0a6261d98 (tikkun_korim_settings_panel_test): שתי המוטציות חוזרות — value: false (‏:188) וכיתוב אחר במצב מופעל (‏:186): הקובץ של dev 7/7 עוברות, בענף נכשלת 'שינוי בתוך הכלי מופיע במסך ההגדרות שנשאר פתוח'. (מוטציה value: !hideDivineName נתפסת גם בקובץ הישן ע"י בדיקה אחרת — לא נחשבת הוכחה.)
4. "מי משתמש היום" נכון: followNikudChip נקרא ב-text_display_profile_editor.dart:171 ו-:470; TikkunKorimSettingsTab ב-tools_settings_tab.dart:51, ההאזנה ל-TikkunSettingsStore().changes ב-:83.
5. ספירות וכיסוי שוחזרו בדיוק: test/accessibility בסיס 1c6c0fe91 ‏8/0/0 = ענף 8/0/0, כיסוי 1282 = 1282; test/settings/panels + theme/system_motion_test ‏177/0/0 = 177/0/0, כיסוי 9,450 = 9,450, tikkun_korim_settings_panel.dart ‏72 = 72.
6. dart analyze ו-dart format --set-exit-if-changed נקיים; git diff רק 2 קבצים תחת test/; אף קובץ לא ב-testaudit-openprs(-fresh); merge-tree מול upstream/dev 1c6c0fe91 נקי. 68 PR פתוחים (search API, ראשי ענפים נמשכו, 01.01 04:50Z): אף אחד לא משנה את שני הקבצים ביחס לבסיס שלו.
BODY.md: זהה ל-prbody/ta8f-g-fix.
