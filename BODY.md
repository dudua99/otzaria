## מה היה שבור
בהתקנה נקייה, בלי ספרייה, התוכנה נפתחת ומיד מופיעה הודעה אדומה:
"פתיחת אינדקס החיפוש נכשלה — האינדוקס הושהה. ודא שהתיקייה נגישה וניתנת לכתיבה, או החזר את נתיב האינדקס לברירת המחדל בהגדרות הספרייה. אם זה לא עוזר, הפעל מחדש את התוכנה."
אין שום ספר לאנדקס, ובכל זאת המשתמש החדש רואה הודעת שגיאה.

שחזרתי באפליקציה האמיתית (Linux, ‏Xvfb, תיקיית נתונים ריקה, dev ‏2bb43aed6). ההודעה הופיעה 2.8 שניות אחרי הפתיחה. הקריאה שהציגה אותה: ‏`IndexingBloc._onIndexingWork` ← `IndexingRepository.runIndexing` ← `_blockIndexingOnOpenFailure` ← `UiSnack.showError(LibraryMessages.searchIndexOpenFailed)`. ביומן נכתב "האינדקס אינו נפתח — האינדוקס מושהה: Bad state: seforim.db not found".

## הסיבה
מאז e34af2750 (#8213), ‏`IndexingRepository.hasUnindexedBooks` פותח קודם את כותב האינדקס. אם הפתיחה נכשלת הוא מחזיר true, כדי שהריצה תודיע על הכשל. בלי seforim.db המנוע לא נפתח בכלל (`seforim_backend.dart`, ‏"seforim.db not found"). לכן ההחלטה בעלייה (`_resolveStartupIndexing`) התחילה ריצה על ספרייה ריקה, והריצה דיווחה על "כשל בפתיחת האינדקס".

כשמתקנים את זה, העלייה מגיעה ל-`CheckIndexStatus`. גם שם היה כשל: ‏`awaitReady` (מ-dc121c711) פתח את המנוע בלי לתפוס את השגיאה, ו-"seforim.db not found" נזרק מתוך ה-BLoC. זה קרה כבר קודם, בעדכון אינדקס ידני בלי ספרייה.

## התיקון
- `hasUnindexedBooks`: אם אין בספרייה אף ספר שאפשר לאנדקס, מוחזר false עוד לפני פתיחת המנוע. רשימת הספרים נקראת פעם אחת, ומשמשת גם בהמשך הפונקציה.
- `CheckIndexStatus`: הוסרה הקריאה ל-`awaitReady`, והוסרה הפונקציה עצמה, כי אין לה עוד שימוש. ‏`hasUnindexedBooks`, שרץ מיד אחריה, כבר ממתין למנוע ומטפל בכשל שלו.

מה שנשאר כמו שהיה:
- אינדקס שבאמת לא נפתח, כשיש ספרים, עדיין מתחיל ריצה, והיא מציגה את ההודעה.
- ספר אישי נספר כספר שאפשר לאנדקס, ולכן ריצה עדיין מתחילה. אבל בלי seforim.db המנוע לא נפתח, לא ב-dev ולא בענף הזה.
- ספרייה שמותקנת מאוחר יותר באותו הפעלה מאונדקסת דרך `RefreshLibrary` ← `newBooksToIndex` ← תוכנית האינדוקס של הרענון (`main_window_screen.dart`). המסלול הזה לא עובר בשינוי.

Fixes #8711

## בדיקות
- שתי בדיקות חדשות ב-`test/indexing/repository/indexing_repository_test.dart`: ספרייה בלי ספרים כשהמנוע לא נפתח, ובדיקת מצב בלי seforim.db דרך IndexingBloc והמאגר האמיתי. שתיהן נכשלות ב-dev ועוברות בענף.
- האפליקציה האמיתית אחרי התיקון (Linux, ‏Xvfb, תיקייה ריקה): אין הודעה אדומה, המצב הוא IndexingComplete, ואין שגיאת BLoC.
- בדיקות קשורות (76 קבצים: כל מי שמייבא את indexing_repository.dart או את indexing_bloc.dart, ‏test/indexing ו-test/navigation/startup_*), ‏`flutter test -j 1`:
  - ענף: 2184 עברו, 5 נכשלו
  - dev ‏2bb43aed6: 2182 עברו, 5 נכשלו. אותם 5 כישלונות בשניהם: שתי בדיקות chmod ב-library_index_life_test.dart, שלא חוסמות כתיבה כשהבדיקות רצות כ-root, ושלושה קובצי עזר מ-test/support שנכנסו לרשימה בטעות ואינם בדיקות
- `flutter analyze` על כל הפרויקט נקי. ‏`dart format` נקי. ב-ui_lint אין הפרה חדשה.

<!-- SUITE -->
