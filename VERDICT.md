READY
לאמת בדוח 387bc59f (לוג התוסף hadabadra-concordance): אם יש "RPC timeout: app.openUrl", התיקון מכסה את הדיווח. אם אין, הודעת ה"הועתקה" באה מקוד התוסף בלי קשר ל-timeout: אז להחליף ל-Refs #8276 ולהסביר. (המדווח כתב "במקביל"; ה-timeout מגיע רק אחרי 30 שניות.)
QA בלתי תלוי של fix/plugin-openurl-8276. ראש הענף: ff56097bb (נדחף מעל 15ea19a1f, בלי force).
כותרת ה-PR: תיקון issue #8276 — app.openUrl ו-shortcut.create ממתינים להחלטת המשתמש בלי timeout
אימות: הבדיקה של המפיק נכשלת על dev 29ee380c6 (2/2, תשובת error.timeout לפני ההחלטה) ועוברת בענף. השורש 739bf11a4 נכון: הוא הוסיף את דיאלוג האישור ל-openUrl ולא החריג את הקריאה.
מה הוספתי: תאומים של אותה תבנית שהמפיק פספס: ui.showWarning (תאום של ui.showConfirm), ui.pickFolder ו-fs.pickUserFile (תאומים של fs.pickUserFolder, שכבר מוחרג), ו-reader.closeTab (אזהרת שינויים שלא נשמרו). ב-ui.pickFolder ה-grant לתיקייה נשמר אחרי הבחירה, כך שהתוסף קיבל שגיאה על פעולה שהצליחה.
- 5695fcdc5 בדיקת QA (4 מקרים, נכשלים על dev ועל 15ea19a1f)
- 262b653fa התיקון (4 שורות ב-hasOwnTimeout)
- ff56097bb פורמט: dart format שינה שורה אחת שלא נגענו בה (revocationGeneration), שלא הייתה מפורמטת כבר על dev. CI מריץ format על כל קובץ שהשתנה.
בדיקות (bridge + 3 בדיקות תיעוד): ענף 1151/1 דולגה/1 נכשלה. dev עם קובץ הבדיקה 1145/1/7: 6 הבדיקות החדשות ועוד אותו כשל הרשאות (root) שקיים גם בענף.
analyze/format נקיים, ui_lint exit 0, pubspec.lock לא השתנה.
התנגשויות: merge-tree נקי מול dev. מבין ה-PRs הפתוחים רק #8072 מתנגש, ב-plugin_settings_screen.dart, וזה קיים גם מול dev. אין התנגשות חדשה.
שלב 8 של QA.md: אין הסקת החלטה ממצב, ואין ספירה שהופכת לפעולה. סגירת ה-host: openUrl ו-shortcut.create עוברים דרך _confirmationDialog, שנסגר ב-dispose. ui.showWarning, closeTab ודיאלוגי המערכת לא נסגרים, אבל זה כך גם על dev, וכך גם ב-fs.pickUserFolder שכבר מוחרג. עלות לאחרים: אין, זו בדיקת שם method.
אין הגדרה חדשה ואין שינוי חזותי. אין צורך בבדיקה חזותית מקומית.
