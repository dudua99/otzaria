## מה היה שבור

`test/reports/link_target_report_dialog_test.dart` נתקע ב-CI ל-10 דקות והפך PRים לאדומים. שתי בדיקות נכשלו על timeout:
- `a daf preview reports the original link range: pageShape=true`
- `the preview report tooltip follows the interface language`, שבאה מיד אחריה

התקיעה תלויה בתזמון ולכן לא שוחזרה במחשב מהיר (גם לא ב-prbody/flaky29b-qa).

## הסיבה

- בבדיקות התצוגה המקדימה הדיווח נפתח מכפתור "דווח על יעד הקישור". הוא לא נפתח דרך `_Harness.open`, ולכן אינו ברשימה `pendingReports`.
- `_Harness.close()` סוגר את הדיאלוג. בעקבות זה `BookReportDraftCubit.close` כותב את הטיוטה ל-`user_state.db` דרך תור הכתיבות של `UserStateDatabase` ו-`Isolate.run`.
- `close()` לא ממתין לכתיבה הזו, כי היא לא ב-`pendingReports`. כשה-isolate של הכתיבה איטי (CI עמוס), גוף הבדיקה מסתיים לפני שהכתיבה חוזרת.
- ההמשך של הכתיבה נרשם באזור השעון המדומה של `testWidgets`. אחרי שגוף הבדיקה מסתיים איש כבר לא מקדם את האזור הזה.
- `UserStateDatabase.instance.flushWrites()` ב-`tearDown` ממתין לזנב התור הזה לנצח. זו הבדיקה הראשונה שנתקעת.
- ה-`tearDown` של הבדיקה הבאה ממתין לאותו זנב, ולכן גם היא נתקעת.

## הוכחה

- **התקיעה עצמה:** הוספתי באופן זמני, בלי commit, `sleep(3s)` בכתיבה ב-isolate (`_withWriteConnection`), עם סימונים בכל שלב. הבדיקה הראשונה בקובץ נתקעה לגמרי, וגם `--timeout 60s` לא עצר אותה. הסימון האחרון לפני התקיעה היה מיד לפני `UserStateDatabase.instance.flushWrites()` ב-`tearDown`, והתור הכיל כתיבה אחת: `ReportDraftStore.write` מ-`BookReportDraftCubit.close`, שנרשמה מחוץ לאזור ה-root.
- **אחרי התיקון, עם אותה השהיה של 3 שניות:** כל 7 בדיקות התצוגה המקדימה עוברות.
- **בדיקת האימות:** `closing the fixture waits for a slow draft write of a preview report`.
  - היא פותחת דיווח בלי `pendingReports`, כמו כפתור התצוגה המקדימה.
  - היא נועלת את `user_state.db` לשנייה אחת כדי לדמות דיסק איטי, סוגרת, ובודקת שהטיוטה נכתבה.
  - על dev היא נכשלת מיד (revision 0 במקום 1). היא לא נתקעת, כי ה-`finally` שלה מסיים את הכתיבה.

## התיקון

ב-`_Harness.close()`, אחרי `finishPreviewReads`, נוספה המתנה ל-`UserStateDatabase.instance.flushWrites` דרך `reportIo`. `reportIo` מקדם את השעון המדומה בזמן ההמתנה, ולכן הכתיבה נגמרת בתוך גוף הבדיקה. זה לא timeout ארוך יותר: מה שהיה תלוי בתזמון מסתיים עכשיו בתוך הבדיקה. אין שינוי בקוד האפליקציה, כי בתוכנה עצמה אין שעון מדומה, והכתיבה ברקע תקינה.

Refs #5216

## בדיקות

- `flutter test -j 4 test/reports`: בענף 158 עוברות (157 של dev ועוד בדיקת האימות); ב-dev 157 עוברות. אין כישלונות.
- `link_target_report_dialog_test.dart` רץ ברצף תחת עומס CPU (6 לולאות על 4 ליבות): 8/8 עברו (41 בדיקות בכל ריצה; עצרתי אחרי 8 ריצות מתוך 12 בגלל מגבלת הזמן של הריצה)
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים. רק קובץ הבדיקה השתנה.
- `git merge-tree` מול 62 ה-PRים הפתוחים: אין התנגשות חדשה. #8079 נוגע באותו קובץ, ונמזג איתו בלי התנגשות.

### בדיקה בלתי תלויה (QA)

- **שחזור התקיעה:** הוספתי באופן זמני, בלי commit, השהיה של 3 שניות ב-`UserStateDatabase._withWriteConnection`, שנשלטת מ-`--dart-define`.
  - ב-dev ‏26b643ca2 הבדיקה `a daf preview reports the original link range: pageShape=false` נתקעה, ונעצרה רק בגבול של 300 שניות שקבעתי.
  - בענף, עם אותה השהיה, כל 7 בדיקות התצוגה המקדימה עברו תוך 20 שניות.
- **הקובץ כולו עם השהיה של 2 שניות לכל כתיבה:** בענף עברו 40 בדיקות ואחת נכשלה, ולא הייתה תקיעה. הכישלון הוא timeout של 5 שניות ב-`finishReportDialog`, בבדיקה `a source from Sefaria keeps its origin but offers an Otzaria link proposal`. אותו כישלון קורה גם ב-dev עם אותה השהיה, ולכן הוא לא קשור לתיקון.
- **גבול:** כשכתיבה אחת לוקחת יותר מכ-10 שניות (בדקתי עם 12), `reportIo` ב-`close()` מוותר, והבדיקה נכשלת עם ההודעה "The real report operation must finish.". אחרי זה ה-`flushWrites` שב-`tearDown` עדיין נתקע. כלומר, תחת עיכוב קיצוני כזה הכישלון מופיע עם הודעה ברורה, אבל הריצה עדיין נתקעת אחריו.
- **עומס:** הרצתי את הקובץ 6 פעמים ברצף, עם 4 לולאות עסוקות על 4 ליבות. כל 6 הריצות עברו, 41 בדיקות בכל אחת.
- **בדיקת האימות:** עם ה-lib של dev (הקומיט 4c2f1512c) היא נכשלת (Expected 1, Actual 0). בענף היא עוברת.
- `flutter test -j 2 test/reports`: בענף עברו 158, ב-dev עברו 157. אין כישלונות.
- `dart analyze` ו-`dart format` נקיים. merge-tree נקי מול dev ומול #8079, שנוגע באותו קובץ.

<!-- SUITE -->
