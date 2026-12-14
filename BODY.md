## מה נבדק
תיקייה `test/bookmarks/` (14 קבצים, כ-130 בדיקות) בסריקה ידנית + סקריפטים (בדיקות בלי קביעות, שמות/גופים כפולים). פסק הדין: כמעט הכול KEEP; נמצא איחוד אחד.
פסקי דין: REFACTOR — 4 בדיקות → 1. אין הסרות.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | dc8b96bb4 | test/bookmarks/bookmark_bloc_test.dart:~781-815 — "fromJson מטפל ב-commentatorsToShow חסר", "…isSearch חסר", "…targetKind חסר", "…createdAt חסר" | `Bookmark.fromJson` — נטען מהאחסון בכל הפעלה (lib/bookmarks/models/bookmark.dart) | ארבע בדיקות עם אותו JSON מינימלי בדיוק, כל אחת קובעת שדה אחר — כפילות הכנה | אין (כל קביעה ייחודית) | איחוד לבדיקה אחת עם ארבע הקביעות |

## בדיקות
- test/bookmarks: בסיס 120 עברו (1 דולגה); ענף 117 עברו (1 דולגה). ההפרש = 3 = ארבע בדיקות שאוחדו לאחת.
- כיסוי lib/bookmarks/models/bookmark.dart (flutter test --coverage על test/bookmarks): בסיס 142/185 שורות, ענף 142/185. זהה.
- מוטציות (QA): ברירת מחדל isSearch=true, createdAt שאינו null, targetKind=commentators. כל אחת מפילה את הבדיקה המאוחדת.
- dart analyze ו-dart format נקיים; רק קובץ אחד תחת test/ שונה.

<!-- SUITE -->
