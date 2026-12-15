## מה השתנה
נבדקו גוף-אחר-גוף 126 קבצי בדיקות תחת test/plugins (ללא services). שתי שינויים:
- test/plugins/models/installed_plugin_offline_mode_test.dart — בדיקה אחת חוזקה.
- test/plugins/utils/reader_location_resolver_test.dart — בדיקה אחת הוסרה (כפילות).

| # | קומיט | בדיקה | הקוד הנבדק — מי משתמש בו | למה | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | 6dba6f49e | installed_plugin_offline_mode_test.dart:58, במצב מקוון מחזיר את הרשימה ללא שינוי | filterForOfflineMode — משמש את רשימת התוספים בממשק (מצב מנותק) | תוסף b היה networkEnabled בלי networkAccessGranted, ולכן לא מסונן גם במצב מנותק; הבדיקה עברה גם אם הארגומנט false היה מתעלם | installed_plugin_offline_mode_test.dart:66 (מנותק) | חוזקה: ל-b ניתנה הרשאת רשת מוענקת. מוטציה: הסרת "if (!isOfflineMode) return this;" — הישנה עוברת, החדשה נכשלת |
| 2 | 7f1d88ce3 | reader_location_resolver_test.dart:258, prefers ValueNotifier title over default for PDF tab | _resolvePdfBookLocation דרך resolveReaderLocation — גשר התוספים וסרגל הכלים | אותו PdfBookTab עם currentTitle 'פרק ב' ואותה אמירה כמו הבדיקה בשורה 114 (שבודקת גם את כל שאר השדות) | reader_location_resolver_test.dart:114 | הוסרה — כפילות. מוטציה: currentTitle.isNotEmpty→false — הבדיקה בשורה 114 נכשלת |

## בדיקות
- test/plugins/models + test/plugins/utils בענף: 409 עברו, 0 נכשלו (בבסיס: 410 — ההפרש הוא הבדיקה שהוסרה).
- dart analyze ו-dart format על שני הקבצים: נקי. ההפרש מול dev: שני קבצי test/ בלבד.
- כיסוי: לא נמדד בנפרד; הבדיקה שהוסרה הייתה תת-קבוצה של הבדיקה בשורה 114 (הוכח במוטציה).
<!-- SUITE -->
