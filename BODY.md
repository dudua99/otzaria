## מה חסר

ספריא רושמת לפעמים עורך כמחבר. "אברהם דיוויס" רשום כך כמחבר של חמישה סידורים ומחזורים. ל-`ForDB/sefaria_author_changes.csv` היה רק מנגנון של החלפת שם, ולכן אי אפשר היה להוציא את המחבר בלי לפסול את הספר כולו (`authors_blacklist.txt`). ‏`metadata.json` לא חל על ספרי ספריא.

## השינוי

ההצעה מ-#146, כמו שנכתבה: שורה `שם המחבר,-` פירושה "בלא מחבר".
- `SefariaAuthorCanonicalNames.canonical()` מחזיר `null` לשם שהוסר. השם לא נכנס ל-`authors` של הספר, ולכן לא נוצרות לו שורות `author` / `book_author`. הספר עצמו נשאר.
- שורת המחבר בגוף הספר נשארת בשמה המקורי. `SefariaBookPayloadReader` מקפיד על שורה אחת לכל מחבר מקור, כי הסרת שורה מזיזה כל קואורדינטה של קישור ידני אחריה (ראו `collidingCanonicalAuthorsPreserveBodyCoordinates...`).
- אימות, באותו סגנון כמו היום: `-` בעמודה הראשונה נדחה. שם שגם מוסר וגם מוחלף נדחה ("both"). הסרה של שם שהוא יעד של החלפה נדחית ("chains").
- `SefariaCorpusIndex`: מפתחות החסימה הקנוניים כוללים רק שמות שלא הוסרו, כמו במייבא. הצורות המקוריות נשארות במפתחות, ולכן ספר של מחבר חסום עדיין נחסם.

## מה משתנה בפועל

בארכיון ה-ForDB העדכני (`fordb-sha256-6d0ffc63…`, לפי `fordb_latest_pointer.json`) שורה 22 היא `אברהם דיוויס,רבי אברהם דיוויס`, ולחמשת הספרים יש ב-`book_info.csv` המחבר "רבי אברהם דיוויס":
- מחזור ליום כיפור - אשכנז
- מחזור לראש השנה - אשכנז
- סידור ספרד לימות החול
- סידור ספרד לשבת
- סליחות נוסח ליטא עברי אנגלי

אחרי המיזוג כאן צריך לשנות ב-otzaria-library את שורה 22 ל-`אברהם דיוויס,-`. הסדר חשוב: לפני השינוי במחולל, `-` היה הופך לשם מחבר "-". הקצאת הדור (`book_info.csv`) מקושרת לפי שם הספר, ולכן היא לא מושפעת.

## בדיקות

- `./gradlew :sefariasqlite:jvmTest` עם `SefariaAuthor*`, `SefariaCanonicalAuthorImportTest`, `*ManualLink*`, `SefariaCorpusIndex*` (14 מחלקות): עם השינוי 114 עברו, 0 נכשלו. על `otzaria` ‏81d2a2d4: 114, מתוכן 4 נכשלו, ואלה הבדיקות החדשות: `aDashTargetMeansTheBookHasNoAuthor`, `aDashSourceIsRejected`, `aRemovedAuthorLeavesTheBookWithoutThatAuthorAndKeepsBodyCoordinates`, `removingTheOnlyAuthorKeepsTheBook`. שתי בדיקות האימות האחרות (both/chains) עוברות גם לפני השינוי, כי הן שומרות על ההתנהגות הקיימת.
- בדיקות הייבוא רצות דרך המייבא והאינדקס האמיתיים, עם ארכיון ForDB מוצמד, כמו הבדיקות הקיימות בקובץ.
- לא נבדק: בנייה מלאה של המסד. מהסביבה לא היה אפשר להגיע ל-dl.google.com, ולכן הבנייה המקומית רצה עם הסרה זמנית של תוסף Android מ-`core`/`dao` ושל `compose.runtime` (stub ל-`@Stable`). השינויים האלה לא בפאץ'.

Fixes Otzaria/SeforimLibrary#146
