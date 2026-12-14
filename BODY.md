## מה נבדק
test/bookmarks/bookmark_bloc_test.dart (52 בדיקות), ובמקביל סריקת כל test/bookmarks. פסקי דין: חיזוק 1, איחוד 2→1; השאר נשארו.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | 33fe9a4e1 | test/bookmarks/bookmark_bloc_test.dart:195 "מגדיר createdAt בסימנייה חדשה" | `BookmarkBloc.addBookmark` (lib/bookmarks/bloc/bookmark_bloc.dart:204) — מסך הסימניות וכל "הוסף סימנייה" | `expect(createdAt, isNotNull)` — עוברת גם עם תאריך שרירותי | אין | חיזוק: הערך חייב להיות בין `DateTime.now()` שלפני ההוספה לזה שאחריה. מוטציה: bookmark_bloc.dart:204 `DateTime.now()` ← `DateTime.fromMillisecondsSinceEpoch(0)` — הישנה עוברת (52/52), החדשה נכשלת |
| 2 | 3fe74f2de | :163 "אינדקס תקף מחזיר true ומסיר" | `BookmarkBloc.removeBookmark` — bookmark_screen.dart:508 | אותו מסלול כמו "מסיר סימנייה לפי אינדקס" (:383); הקביעה הייחודית היחידה (ערך ההחזרה true) הועברה לשם | :383 | איחוד |

## בדיקות
- test/bookmarks: בסיס 120 עברו (1 דולגה); ענף 119 עברו (1 דולגה). ההפרש 1 = בדיקה שאוחדה.
- כיסוי lib/bookmarks/bloc/bookmark_bloc.dart: 110 שורות מכוסות בבסיס ובענף.
- dart analyze ו-dart format נקיים; רק test/ שונה.

<!-- SUITE -->
