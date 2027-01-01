## מה היה שבור
ריצת אינדוקס שמתחילה רגע לפני עדכון ספרייה, ומגיעה לפתיחת מנוע החיפוש בזמן שהעדכון מחזיק את seforim.db, נגמרה בשגיאה (`Bad state: seforim.db is held for an external write`, מצב `IndexingError`) ולא בעצירה. בדרך היא איבדה את הספרים שהייתה אמורה להחליף ולבדוק (ספרים שהשתנו, בדיקת טביעות אצבע אחרי הורדה מלאה, ספרי מסד מצורף), ולכן גם הריצה שאחרי העדכון לא טיפלה בהם, והאינדקס נשאר עם הטקסט הישן שלהם.

מה המשתמש רואה: אין הודעה. מצב האינדוקס נעלם בשקט. ספרי הספרייה עצמם נבנים בריצה שאחרי העדכון (כשעדכון האינדקס האוטומטי פועל), אבל הספרים שהריצה שנפלה נשאה לא חוזרים אליה.

הבעיה נמצאה בעבודה על הבדיקה המהבהבת `library_index_life_test.dart` ‏("an update while the first build runs is built too"), שנופלת בדיוק בחלון הזה.

## הסיבה
`_runIndexing` בודק לפני הריצה אם המסד סגור לכתיבה חיצונית (`_blockIndexingOnOpenFailure`). במקרה כזה הוא שומר את הספרים לריצה הבאה (`rememberChangedBooks`) ומחזיר ביטול. ב-e34af2750 ‏(#8213) פתיחת המנוע עברה לתוך הבנייה (`buildLibraryIndex` ← `SeforimBackend._openNow`), כלומר אחרי הבדיקה. עדכון שמתחיל בין הבדיקה לפתיחה גורם ל-`_openNow` לסרב ב-`StateError`, והסירוב הזה לא טופל.

## התיקון
- `seforim_backend.dart`: הסירוב הוא חריגה מסוג משלו, `HeldForExternalWrite` (עדיין `StateError`, עם אותה הודעה, כך שמי שתופס `StateError` לא מושפע).
- `indexing_repository.dart`: `_runIndexing` תופס את החריגה הזאת סביב בניית ספרי הספרייה ומטפל בה בדיוק כמו בבדיקה שלפני הריצה: שומר את הספרים ומחזיר ביטול. שני המקרים עוברים עכשיו דרך אותה פונקציה מקומית. הריצה שאחרי העדכון קוראת את הספרים השמורים וממשיכה מהם.

אין הגדרה חדשה ואין שינוי בממשק.

Refs #5216
(זה הצד של האפליקציה במרוץ שנמצא שם. הבדיקה המהבהבת עצמה מתוקנת בנפרד, ב-flaky0101.)

## בדיקות
- בדיקה חדשה ב-`test/search/seforim/library_index_life_test.dart`: ‏"a run the library update catches before the engine opens stops". עדכון הספרייה סוגר את המסד אחרי הבדיקה שלפני הריצה ולפני פתיחת המנוע. הבדיקה מצפה שהריצה תסתיים בביטול, שהספר שהשתנה יישמר לריצה הבאה, ושהריצה שאחרי העדכון תבנה את כל הספרים. ב-dev ‏(32216a1b2) היא נכשלת עם השגיאה המקורית בדיוק (`Bad state: seforim.db is held for an external write` מ-`SeforimBackend._openNow`). בענף היא עוברת.
- כל קובצי הבדיקה שמייבאים את `indexing_repository.dart` או את `seforim_backend.dart` ‏(52 קבצים, `flutter test -j 1`): בענף ‎+956 ~1 -4, ב-dev ‎+955 ~1 -4. אותם ארבעה כשלים בשניהם: שניים ב-`app_paths_test` ושניים ב-`library_index_life_test` ("an index that could not be removed…", "an update that failed is reported…"). הם נכשלים כי הבדיקות רצות כ-root, ותיקיות מוגנות מכתיבה לא חוסמות אותו. הבדיקה הנוספת בענף היא החדשה.
- `dart analyze` ו-`dart format --set-exit-if-changed` על שלושת הקבצים: נקי. `dart tool/ui_lint_cli.dart`: אין הפרות חדשות.
- `git merge-tree` מול 83 ה-PR הפתוחים: אין התנגשות חדשה. ‏#6283 מתנגש באותם קבצים בדיוק גם מול dev.

<!-- SUITE -->
