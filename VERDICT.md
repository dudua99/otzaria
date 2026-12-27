READY
QA של prbody/ta10c-g-fix (T3, 27.12) — ענף test/audit-ta10c @ f057fced1 (3 קומיטים על upstream/dev e34af2750, קובץ אחד test/tabs/bloc/tabs_bloc_test.dart, +6 −104). לא נוספו קומיטים; BODY.md ללא שינוי.
הסרות (4, כולן מוטצו בעותק נפרד של lib עם קובץ הבדיקות של הענף):
- AddTab לסוף (שורה 1682 ב-dev): ברירת מחדל סמוכה ב-_insertTab → נכשלות :1738 (OpenOrFocusTab מעביר את insertAdjacent…) ו-3 בדיקות MRU.
- AddTab insertAdjacent (1712): insertAdjacent → סוף → נכשלות :1738 ו-"AddTab ברקע מוסיף אחרי הנוכחי".
- RemapBookPaths (1920): _onRemapBookPaths בלי מיפוי → נכשלות remapBookPathsAwaitable (שתיים) ו-4 בדיקות MRU remap.
- clone pinpoint (2954): createTab מאבד pinpointHighlightSectionIndex → 12 מקרי reading_snapshot_test:55 נכשלים.
חיזוקים (2): הסרת if (searchText.isEmpty) return (tabs_bloc.dart:1016) — הבדיקה הישנה עוברת (200/200), החדשה נכשלת; ‎pinpointHighlightSectionIndex ?? index → index (:949) — הישנה עוברת (רק :3505 נכשלת), החדשה נכשלת.
"מי משתמש": OpenOrFocusTab — 13 מקומות קריאה מחוץ ל-bloc (אומת ב-git grep); remapBookPathsAwaitable — change_location_dialog.dart:594 בלבד (אומת).
ספירות: test/tabs בסיס 1030/0/0, ענף 1026/0/0 (‎-4 = ההסרות). כיסוי tabs_bloc_test לבדו 4977 = 4977, אף שורה לא אבדה.
analyze/format נקיים; רק test/; אין תג issue בשורות שהוסרו; merge-tree מול upstream/dev (e34af2750) נקי; אף אחד מ-63 ה-PR הפתוחים (refs/pull/*/merge) לא נוגע בקובץ; הקובץ אינו ב-testaudit-openprs.
הערה: מספרי השורות בטבלה הם של dev (לפני ההסרה); בענף :1738→:1684, :2054→:1977, :3505→:3407.
QA.md סעיף 8 (snapshot/רצף מהיר/חלון שני/אזהרה/עלות/מצב סגור): לא רלוונטי — שינוי בבדיקות בלבד, אין שינוי התנהגות.
כותרת: בדיקות טאבים: הסרת כפילויות וחיזוק בדיקות חלשות ב-tabs_bloc_test
