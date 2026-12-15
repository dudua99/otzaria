## מה השתנה

בקובץ `test/core/info/app_info_cli_test.dart` הוסרו שתי בדיקות שבדקו את `AppInfoReport.toJson` ולא את ה-CLI, וכפלו בדיקות בקובץ `app_info_report_test.dart` (קומיט אחד: bd4639f04). שאר הבדיקות נשארו. נקראו במלואם כל 11 קבצי הבדיקה שבתיקייה. מספרי השורות בטבלה הם לפי הקבצים ב-`dev`.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | bd4639f04 | `app_info_cli_test.dart:159` "דוח מלא מכיל את כל ארבעת המקטעים" | `AppInfoReport.toJson` + `InfoTopic.all.sections` — הדוח של חלון המידע ושל פקודת ה-CLI | ה-CLI מקבל כאן `collect` מזויף שבונה את הדוח בעצמו, ולכן הבדיקה בודקת רק את `toJson`; הנושא ללא ארגומנטים כבר נבדק ב-"ללא ארגומנטים — דוח מלא עם ברירות מחדל" (`:40`) | `app_info_report_test.dart:66` "all מייצר בדיוק את ארבעת המקטעים הקלים" (חזקה יותר: גם אין `folders` ומספר המפתחות מדויק); `info_topic_test.dart:35` | הוסרה — כפילות. הוכחה: הוצאת `plugins` מ-`InfoTopic.all.sections` — שתי הבדיקות המקבילות נכשלות |
| 2 | bd4639f04 | `app_info_cli_test.dart:169` "settingsLoaded=false נכנס ל-JSON — דוח ברירות מחדל מסומן" | `AppInfoReport.toJson` (`settingsLoaded`) | אותה בעיה: `collect` מזויף שמקבל `settingsLoaded: false` ומחזירה אותו ל-JSON — שום קוד של ה-CLI לא משתתף | `app_info_report_test.dart:39` "settingsLoaded=false משתקף ב-JSON" | הוסרה — כפילות. הוכחה: `toJson` שמחזיר תמיד `settingsLoaded=true` — הבדיקה המקבילה נכשלת |

## קוד מת (לא שונה ב-PR הזה)

אין.

## בדיקות

כל 11 קבצי `test/core/info/*_test.dart`:

| | עברו | נכשלו |
|---|---|---|
| לפני (`dev`) | 137 | 0 |
| אחרי (הענף) | 135 | 0 |

ההפרש — שתי הבדיקות שהוסרו. כיסוי (`--coverage` לפני ואחרי): אף שורה ב-1758 קבצי `lib/` לא איבדה כיסוי. `dart analyze` ו-`dart format --set-exit-if-changed` נקיים. ההפרש מול `dev` כולל רק קובץ אחד תחת `test/`.

בדיקה חוזרת בלתי תלויה: `AppInfoCli.run` רק מעביר את הדוח מ-`collect` ל-`encode`, שקורא ל-`report.toJson()`. לכן שתי הבדיקות שהוסרו בדקו בפועל רק את `toJson`. שתי המוטציות שבטבלה הורצו שוב. בכל אחת הבדיקה שהוסרה נכשלת, וגם בדיקות שנשארו נכשלות: במוטציה 1 שלוש בדיקות (`app_info_report_test`, ‏`info_topic_test`, ‏`app_info_dialog_test`), ובמוטציה 2 בדיקה אחת (`app_info_report_test`). כיסוי הקובץ לבדו לפני ואחרי: 694 שורות ב-`lib/` בשניהם, אף שורה לא אבדה.

<!-- SUITE -->
