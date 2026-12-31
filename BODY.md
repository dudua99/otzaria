# קורא מסך ב-Windows: שלוש תקלות קטנות, שלושה ענפים

מקור: בדיקת הנגישות של האפליקציה האמיתית ב-Windows (prbody/winreader30-fix, שורות 1, 2, 3 ו-9 בטבלה). כל ענף עומד לבדו ונפתח כ-PR נפרד. אין שינוי חזותי באף אחד מהם, ואין הגדרה חדשה.

---

## PR 1 — `fix/switch-row-state-screen-reader`
**כותרת:** תיקון: שורות מתג, רדיו ותיבת סימון מגיעות לקורא המסך ב-Windows עם המצב

### מה היה שבור
שורת מתג בהגדרות (למשל "הסתרת סרגל הכלים במסך מלא") הגיעה ל-Narrator כ"לחצן", בלי מופעל/כבוי. כך גם שורת רדיו בהגדרות, קוביית בחירת תוסף לקבוצה, התג "כמו הניקוד" בהגדרות התצוגה, ותוצאות איתור במצב סימון. בבורר זמני ההדפסה בלוח השנה לתיבת הסימון לא היה שם.

### הסיבה
המנוע של Windows (`accessibility_bridge.cc`, `SetRoleFromFlutterUpdate`) בוחר תפקיד לפי סדר קבוע: `isButton` לפני הכול, ומצב מופעל/מסומן מתווסף רק לתפקידי switch / checkbox / radio. השורה ממוזגת (`MergeSemantics`) לצומת אחד שיש בו גם `isButton` של ה-`ListTile` (בגלל `onTap`) וגם `isToggled` של המתג — ולכן "לחצן" בלי מצב. המיזוג של שורת המתג נוסף ב-2c9936b9c (20.11, נגישות במסכי ההגדרות).

### התיקון
- `SettingsActionTile.tapIsButton`: שורת מתג ושורת רדיו לא מסמנות button (`ListTile.internalAddSemanticForOnTap: false`, כמו ש-`SwitchListTile` של Flutter עושה). פעולת הלחיצה נשארת על אותו צומת.
- `PluginGroupMemberTile` ו-`followNikudChip`: בלי `button: true` (יש להם `checked` / `toggled`).
- איתור: במצב סימון השורה בלי `isButton`; מחוץ למצב סימון — ללא שינוי.
- בורר זמני ההדפסה: `MergeSemantics` על השורה, כדי שלתיבת הסימון יהיה השם של הזמן.
- TalkBack / VoiceOver / Orca: הצומת נשאר עם המצב והפעולה, כמו `SwitchListTile`; שום דבר לא נלקח.

### בדיקות
- `test/accessibility/state_rows_windows_role_test.dart` (חדש, 6) ו-`plugin_group_dialog_test` (התעדכן: הקובייה היא תיבת סימון, בלי `isButton`). על dev נכשלות 7.
- `find_ref_panel_view_test` (נוספה בבדיקת ה-QA): שורת איתור מחוץ למצב סימון היא לחצן; במצב סימון השורה המסומנת והלא מסומנת הן תיבת סימון עם מצב ועם פעולת לחיצה, בלי `isButton`. נכשלת על dev.
- כל הבדיקות שמייבאות את הקבצים שנגעו (31 קבצים): בענף 685 עברו, 0 נכשלו; ב-dev aa70ad07f 677 עברו, 0 נכשלו בלי הבדיקות החדשות, והחדשות נכשלות שם (6 + 1 + 1).
- הרצה אמיתית ב-Windows (run 52870177620, `windows-2025`): בעץ הנגישות של Dart שורות המתג בהגדרות כבר בלי `isButton`, עם `hasToggledState`/`isToggled`.

---

## PR 2 — `fix/commentaries-handle-semantics`
**כותרת:** תיקון: ידית "הצג מפרשים" היא צומת נגישות משלה ולא כל אזור הקריאה

### מה היה שבור
בקורא הטקסט, כשחלונית המפרשים סגורה, כל אזור הקריאה הוקרא כלחצן "הצג מפרשים", והפעלה שלו פתחה את החלונית. לידית עצמה לא היה צומת.

### הסיבה
`PanelOpenHandle` (`lib/widgets/navigation/panel_tab_header.dart`) עוטף את הידית ב-`Semantics(button, label, excludeSemantics)` בלי `container: true`. בלי container, הדגלים והפעולה מתמזגים לצומת ההורה — שבקורא הטקסט הוא צומת אזור הקריאה (953x615, עם פעולות הגלילה). הצורה הזו מ-5e73c1b15 (8.11, איחוד מערכת העיצוב).

### התיקון
`container: true` — שורה אחת. הידית היא צומת משלה (20x80 בהרצה ב-Windows), ואזור הקריאה כבר לא "לחצן".

### בדיקות
- `test/widgets/navigation/panel_open_handle_semantics_test.dart` (חדש): נכשל על dev.
- הבדיקות שמייבאות את הקובץ (10 קבצים): בענף 173 עברו, 0 נכשלו; ב-dev 172 עברו בלי הבדיקה החדשה, והחדשה נכשלת שם.
- הרצה ב-Windows (run 52862414971): הצומת "הצג מפרשים" ירד מ-953x615 ל-20x80.

---

## PR 3 — `fix/nav-toggle-name`
**כותרת:** תיקון: לכפתור "הצג ניווט" יש שם, ופסי שינוי הגודל לא מופיעים לקורא המסך

### מה היה שבור
1. בסרגל הכלים של ספר (טקסט ו-PDF), כשההצצה פעילה והחלונית סגורה, לכפתור "הצג ניווט" לא היה שם; התווית נחתה על סרגל הכלים כולו ("הצג ניווט <שם הספר>").
2. בחלונות המשניים, שלושת פסי שינוי הגודל (פינות ופס עליון) הופיעו לקורא המסך כצמתים ריקים עם פעולות גלילה.

### הסיבה
1. `NavToggleButton` (`nav_side_panel.dart`) מעביר את התווית ל-`Semantics` בלי container כשה-tooltip מוסתר (מצב הצצה, baba2cbe6, 22.11), ו-`IconButton` נשאר בלי tooltip — כלומר בלי שם.
2. ה-`GestureDetector` של פסי שינוי הגודל ב-`AppVirtualWindowFrame` (19d6b22fe) יוצר צומת נגישות לכל פס.

### התיקון
1. `MergeSemantics` סביב התווית והכפתור: התווית על צומת הכפתור עצמו.
2. `excludeFromSemantics: true` על פסי שינוי הגודל (פס לעכבר בלבד; במקלדת יש Alt+רווח של המערכת).
3. החלון הראשי: הפינות שם מגיעות מ-`window_manager` (`DragToResizeArea`). התיקון שם הוא בספרייה: ענף `fix/resize-edges-no-semantics` @ cbd96b8 ב-dudua99/window_manager (בדיקה + תיקון), PR נפרד לספרייה. ה-PR הזה לא נוגע ב-pin.

### בדיקות
- `test/widgets/navigation/nav_toggle_button_semantics_test.dart` ו-`test/core/windowing/app_virtual_window_frame_test.dart` (חדשים/נוספו): נכשלים על dev.
- הבדיקות שמייבאות את הקבצים (27 קבצים): בענף 694 עברו, 0 נכשלו; ב-dev 689 עברו בלי הבדיקות החדשות, והחדשות נכשלות שם (1 + 1).
- הרצה ב-Windows (run 52862414971): הכפתור (40x40) עם השם "Show navigation".

---

## לכל השלושה
- `dart analyze` ו-`dart format` נקיים בקבצים שנגעו; `dart tool/ui_lint_cli.dart` — 0 הפרות חדשות.
- `git merge-tree` מול 40 ה-PR הפתוחים: אין התנגשות חדשה, חוץ מ-#8583 שלנו (ערכת ניגודיות): PR 1 ב-`find_ref_panel.dart` ו-PR 3 ב-`nav_side_panel.dart` — התנגשות טקסטואלית של שורה אחת (הזחה / צבע), מי שממוזג שני פותר.
- MSAA: עץ ה-MSAA של המנוע היה ריק בשתי ההרצות על ה-runner (הגשר לא נפתח בלי קורא מסך פעיל), ולכן ההוכחה היא מעץ הנגישות של Dart באפליקציה האמיתית. מומלצת בדיקה מקומית קצרה עם Narrator.

- בדיקת QA בלתי תלויה: כל בדיקה חדשה הורצה גם על dev aa70ad07f ונכשלה שם, ועוברת בענף. ב-PR 1 התבנית זהה ל-`CheckboxListTile` / `SwitchListTile` של Flutter עצמה (`internalAddSemanticForOnTap: false`), כך שב-TalkBack, ב-VoiceOver וב-Orca השורה נשארת עם המצב והפעולה. חיפשתי בכל `lib` צומת `Semantics` שיש בו גם `button: true` וגם `checked`/`toggled`, וגם `ListTile` עם `onTap` ומתג/תיבת סימון בתוכו: לא נשאר אף אחד חוץ מאלה שבענף.
- הערה שאינה חלק מה-PR: במצב הבחירה ברשימת התוספים בהגדרות (`tools_management_panel.dart`) השורה היא לחצן בשם התוסף ותיבת הסימון היא צומת נפרד בלי שם. המצב לא נבלע (זו לא אותה תקלה), אבל לתיבת הסימון אין שם.

<!-- SUITE -->
