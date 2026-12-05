READY
QA בלתי תלוי ל-5672t (תיקון UIL-015 ב-PR #5672, ‏#3797). ענף feat/dense-tabs-close-active-only-3797, ראש 3748ffc13 — ללא קומיט חדש ב-QA.
אימות (Flutter 3.50.1 כמו ב-CI של upstream/dev):
- ui_lint: ב-296ac9f96 ‏UIL-015 = 2 חדשות (custom_title_bar.dart:1741, ‏Color(0xFFFFFFFF)/Color(0x00FFFFFF)) — זו בדיוק שגיאת ה-Analyze ב-CI. ב-3748ffc13: 0 חדשות בכל הכללים (UIL-015 allow 5/5 כמו ב-baseline).
- הדיף 296ac9f96..3748ffc13 נקרא שורה-שורה: רק מקור צבעי המסכה (onSurface אטום / Colors.transparent) ומשיכת Directionality אל מחוץ ל-shaderCallback. dstIn לוקח רק שקיפות; onSurface מגיע תמיד מ-ColorScheme.fromSeed (AppThemeData.createColorScheme, ה-copyWith משנה רק surface*/secondaryContainer) ולכן אטום בכל ערכה. אין שינוי התנהגות, אין הגדרה חדשה.
- ה-allow שהציעה ההערה (כמו ב-tab_visuals.dart) נזנח בצדק: לפי 5672s-qa הוא הצריך הגדלת תקרה וקונפליקט מונים עם PR #6680. הפתרון הנוכחי קצר יותר ולא נוגע ב-config.
- dart analyze + dart format על custom_title_bar.dart ו-custom_title_bar_test.dart נקיים.
- בדיקות: 7 קבצי הבדיקה שמייבאים את custom_title_bar.dart — ענף (3748ffc13) 393/393 עוברות; 296ac9f96: ‏393/393.
- merge-tree מול upstream/dev (fe27a1750) נקי. 72 PRs פתוחים נוספים — אין אף קונפליקט חדש לעומת upstream/dev.
BODY.md = זהה ל-prbody/5672t-fix (תגובה ל-palmoni5); כבר מזכיר שהכותרת מוסתרת מתחת ל-X.
כותרת PR: ללא שינוי (PR קיים). בדיקה חזותית: לא נדרשת (אותה שקיפות בדיוק; הצילומים ב-qa-shots/5672-real4 תקפים).
