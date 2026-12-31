READY
QA בלתי תלוי של dead32 (ענף refactor/dead-3112b). ראש סופי: c943ce8a8 (על d85ebecaa, בסיס dev ‏df9820af5). אין PR.
כותרת PR: "ניקוי: פונקציות כפולות ופרמטרים שתמיד מקבלים אותו ערך". אין Fixes/Refs: ניקוי בלי issue.
בדקתי כל שינוי שורה אחר שורה, ואין שינוי בהתנהגות:
- windowsPublicationPath זהה תו בתו לשני העותקים שנמחקו. ‏MAX_PATH = 260 ב-win32 6.4.0 (constants.g.dart:5375), כמו ב-pubspec.lock. הקובץ כבר נטען דרך atomic_file_publication, והמשתנים העליוניים שלו (lookupFunction) עצלים, כך שהייבוא לא מוסיף עבודה בעלייה.
- barrierDismissible: ברירת המחדל של showDialogUntilTornDown היא true, כמו ברירת המחדל שנמחקה, והקורא היחיד לא העביר ערך.
- safeMode: ב-dev שני הקוראים של _restart העבירו false, ואין קורא נוסף.
- isUserBook: שני הקוראים של _fullSnapshot העבירו false, ושניהם יוצאים קודם אם הספר אישי.
- isOfficialSeforimBook: אותו גוף. אין קורא נוסף ב-lib, ‏test, ‏integration_test או tool.
מצאתי בעיה אחת ותיקנתי אותה: הענף התנגש עם refactor/split31-e (prbody/split31e-fix: READY). שניהם הוסיפו שורות באותו מקום ב-shamor_zachor_data_provider.dart: הפונקציה החדשה מול שורות ה-part. ב-commit ‏c943ce8a8 הפונקציה עברה למקום ממש לפני המחלקה. עכשיו merge-tree מול split31-e נקי, ו-flutter analyze על העץ הממוזג נקי.
בדיקות קשורות (113 קבצים), ‏-j 1: בענף 2,941 עברו, 17 דולגו, 6 נכשלו. ב-dev ‏df9820af5 אותו דבר בדיוק, עם אותם 6 שמות. הכשלים הם תיקייה מוגנת מכתיבה, כי המכונה רצה כ-root.
flutter analyze על כל הפרויקט נקי. ‏dart format על 9 הקבצים נקי. ‏ui_lint: 0 חדשות.
קונפליקטים: merge-tree מול upstream/dev ‏7c7efc06c נקי. מול 127 ה-PRs שעדיין לא מוזגו (מספר 7900 ומעלה, כולל סגורים) אין קונפליקט חדש. גם מול dead31, ‏split31-a עד split31-e ו-perf/*-3112 נקי. רק שני PRs נוגעים בקבצים האלה, ‏#8213 ו-#8306, ושניהם כבר מוזגו.
סעיף 8 של QA.md (ההחלטה של המשתמש, רצף מהיר, חלון שני, אזהרה, עלות): לא רלוונטי. אין שינוי בהתנהגות ואין קריאה חדשה.
אין הגדרה חדשה. ‏pubspec.lock לא השתנה. אין שינוי חזותי, ולכן אין צורך בבדיקה מקומית.
