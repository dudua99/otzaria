READY
QA בלתי תלוי (סעיף 4). אין קומיטים חדשים — הענף נשאר כפי שהוא.
ענף: test/audit-personal-notes-ta14-5 @ 204405e6a (5 קומיטים על upstream/dev c9c41a09b; רק 4 קבצים תחת test/personal_notes).
כותרת: בדיקות personal_notes: הסרת כפולות, חיזוק בדיקה חלשה ואיחוד בדיקות חוזרות
שורה 1 (חיזוק, keyboard_fit:259): מוטציה `_handleCancel()`→`_submit()` ב-personal_note_editor_dialog.dart:254 — הבדיקה הישנה (מ-c9c41a09b) עוברת, החדשה נכשלת (Expected: null, Actual: PersonalNoteEditorResult). שוחזר.
שורה 2 (הסרה, visible_lines:74): הסדר בשם אינו נצפה — _syncVisibleLines כותב רק ל-ValueNotifier מקומי. מוטציה: הסרת `_loadTarget()` מ-initState (שורה 115) — 15 בדיקות נכשלות ב-test/personal_notes/widgets (linkable_notes ×4, reveal, scrollbar, marker_visible_filter ועוד). ההסרה מוצדקת.
שורה 3 (הסרה, word_export:400): :382 מריץ אותו מסלול עם הנחה מדויקת; מוטציה: הסרת `<b>` בשורה 242 של personal_notes_import_export_service.dart — 7 בדיקות נכשלות. שוחזר.
שורה 4 (איחוד): נקרא — שני השמות, הקלט וארבע ההנחות נשמרו.
"מי משתמש" ו"קוד מת" (UpdateVisibleLines בלי יוצר ב-lib) — אומתו ב-git grep.
קומיט הפורמט מוצדק: הקובץ בבסיס נכשל ב-dart format --set-exit-if-changed.
בדיקות (Flutter 3.50.1, test/personal_notes, --coverage): בסיס c9c41a09b 982/2 דולגו/0 נכשלו; ענף 980/2/0 — ההפרש = 2 הבדיקות שהוסרו.
כיסוי: שורות שאבדו רק docx_cache.dart:223-228 — דגימה אקראית 1/20 (_pruneSampler.nextInt(20)), רעש ולא קשור לקבצים ששונו.
dart analyze + dart format נקיים על 4 הקבצים; אין קובץ מרשימת ה-PRs הפתוחים; אין תגי issue בשורות שהוסרו.
merge-tree מול upstream/dev הנוכחי (b038fc184) נקי; 97 PRs פתוחים — אף אחד לא נוגע ב-4 הקבצים.
