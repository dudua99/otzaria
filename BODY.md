### הבעיה
לחיצה על "עדכן ספרייה", וגם הבדיקה האוטומטית, נשארת זמן רב במצב "בודק עדכוני ספרייה". מאחורי NetFree משתמשים רבים יוצאים מאותה כתובת IP, ולכן הבקשות האלה נחסמות או מוגבלות. הבקשות ל-api.github.com בלי הזדהות מוגבלות ל-60 בשעה לכל IP.

### כל הרכיבים בבדיקה, לפני ואחרי
מיפיתי את המסלול מהכפתור ועד ההורדה הראשונה:
- `LibraryUpdateBloc._check` ← `LibraryUpdateRepository.checkForUpdate` ← `LibraryUpdateDiscovery.discover` (החבילה otzaria_library_updater).
- כשאין עדכון לספרייה רץ `CompanionAssetsService.verifyAndUpdate`, לפי הסדר: קטלוג, מילון, ביוגרפיות, קישורי ביוגרפיות, ובסוף תזמון הווקטורים הסמנטיים ברקע.

המספרים בטבלה הם לבדיקה חוזרת בלי שום release חדש, עם ספרייה של 40 releases.

| רכיב | לפני: api.github.com | לפני: github.com ואחרים | אחרי: api.github.com | אחרי: github.com ואחרים |
|---|---|---|---|---|
| seforim.db: רשימת ה-releases | 1 (עמוד לכל 100 releases) | — | **0** | HEAD להפניה `releases/latest` |
| seforim.db: מניפסטי דלתא | — | 40 (אחד לכל מניפסט שפורסם אי פעם) | — | **0** (מטמון) |
| קטלוג אוצר החכמה (otzar-HB_catalog) | 1 (`releases/latest`) | version.txt | **0** | HEAD להפניה, ו-version.txt מכתובת ההורדה הקבועה |
| מילון החיפוש המקורב / הקטלוג הלקסיקלי (SeforimMagicIndexer) | 1 (`releases/latest`) | — | **0** | HEAD להפניה |
| ביוגרפיות (toldot-gedolei-yisrael) | 1 (`releases/latest`) | — | **0** | HEAD להפניה |
| קישורי ביוגרפיות | — | 1 (raw.githubusercontent.com) | — | 1, ללא שינוי |
| חיפוש סמנטי: מודל ווקטורים | 0 | קטלוג המודלים מ-raw.githubusercontent.com (רק כשהנתונים הופעלו) | 0 | ללא שינוי |
| תלמוד בבלי (PDF) | 0, לא נבדק בשלב הזה | — | 0 | — |
| בדיקת נגישות (`isUpdateSourceReachable`) | 0, רצה רק אחרי כשל | — | 0 | — |
| **סה"כ** | **4** | 42 | **0** | 4 בקשות HEAD, version.txt, וקישורי הביוגרפיות |

פרטים על רכיבים שהמתחזק ציין ולא שונו:
- **חיפוש סמנטי ואינדקס סמנטי:** הווקטורים פונים ל-API (`SemanticVectorsReleaseLocator`) רק כשהגרסה המותקנת שונה מגרסת הספרייה, כלומר אחרי עדכון ספרייה. כשהכול מעודכן, `_performJob` מחשב `upToDate` ולא קורא ל-locator. בבדיקה חוזרת נשלפת רק רשימת המודלים מ-raw.githubusercontent.com, וגם זה רק כשהמשתמש הפעיל את הנתונים. התג של הספרייה עובר מהבדיקה (`libraryTag`), ולכן אין סריקה של releases. המודלים עצמם נמצאים בכתובות הורדה קבועות.
- **תלמוד בבלי:** הוא לא נבדק בשלב "בודק נתוני ספרייה". הוא יורד רק בהתקנה הראשונה (`empty_library_bloc`) או בייבוא חבילה. לכן אין בו בקשות בבדיקה.
- **בדיקת הנגישות:** `isUpdateSourceReachable` פונה ל-API, אבל רק אחרי שהבדיקה נכשלה, כדי להבחין בין חסימת סינון לשגיאה אמיתית. היא רצה פעם אחת לכל כשל ולא לכל רכיב, ולכן נשארה כמו שהיא.
- **ספריות מצורפות (מחברי זמננו):** משתמשות בכתובת ההורדה של github.com ולא ב-API.

### התיקון

**סבב 1: רשימת ה-releases של הספרייה ומניפסטי הדלתא**
`CachedLibraryReleaseClient` הוא תת-מחלקה של `GithubLibraryReleaseClient`, ולכן אין שינוי בחבילה.
- קודם נשלחת בקשת HEAD להפניה של `github.com/Otzaria/SeforimLibrary/releases/latest`, בלי לעקוב אחריה. זה המנגנון ש-#3913 הכניס לבדיקת עדכון התוכנה, ושם נמדד שהבקשה לא נספרת במכסה.
- הרשימה השמורה נקראת בלי API רק כשמתקיימים שלושה תנאים:
  - התג שבהפניה נמצא ברשימה כ-release יציב.
  - הרשימה נשלפה לפחות שעה אחרי פרסומו.
  - הרשימה בת פחות מ-24 שעות.
- כל מניפסט נשמר במטמון לפי המזהה, `updated_at`, הגודל וה-digest של הנכס. נכס שהוחלף יורד מחדש.

**סבב 2: הרכיבים הנלווים**
כל רכיב שאל בכל בדיקה את `api.github.com/repos/<repo>/releases/latest`. עכשיו נשאלת קודם אותה הפניה של github.com (`tryLatestStableTagViaRedirect` ב-`latest_release_redirect.dart`):
- **ביוגרפיות:** אם התג המותקן (`biographies-app.json.gz.version`) זהה לתג שבהפניה, הרכיב מעודכן.
- **קטלוג:** `version.txt` נקרא מכתובת ההורדה הקבועה `github.com/Otzaria/otzar-HB_catalog/releases/download/<tag>/version.txt`. הקובץ הזה נקרא גם קודם, בכל בדיקה, ולכן גם החלפת קובץ בתוך אותו release נקלטת. אם הגרסה לא חדשה מהמותקנת, הרכיב מעודכן. אם יש גרסה חדשה, ה-API נשאל כמו קודם, כי הגודל וה-digest של ההורדה באים ממנו.
- **מילון:** הסימון שלו הוא ה-digest של הנכס ולא התג, ולכן אי אפשר להשוות ישירות להפניה. אחרי בדיקה מול ה-API שמצאה שהמילון עדכני, או אחרי התקנה, נרשם ב-`<data root>/library_release_cache/lexical_release.json` התג והסימון. בבדיקה הבאה ה-API לא נשאל כשמתקיימים כל אלה:
  - הרישום בן פחות מ-24 שעות. כך גם נכס שהוחלף בתוך אותו release נקלט תוך יום.
  - הסימון המותקן זהה לרשום.
  - הקובץ קיים.
  - ההפניה מצביעה על אותו תג.

**בכל המקרים:**
- כשההפניה נכשלת (למשל דף חסימה), ה-API נשאל כמו קודם.
- כשהמקור הוא כונן (`isLocalSourceClient`), ה-API נשאל כמו קודם.
- ביטול באמצע ההפניה קוטע אותה ונזרק, כמו ביטול של בקשת ה-API.
- הגבלת קצב (403/429) מגיעה עם אותן הודעות.
- הכול ישירות מול GitHub, בלי שרתי אוצריא ובלי הגדרה חדשה.

**למה לא ETag:** לפי המדידה ב-#3913, גם תשובת 304 לבקשה בלי הזדהות נספרת במכסה. זו גם הסיבה ש-#3850 נסגר.

### שיטת המדידה
- GitHub מדומה (MockClient) סופר כל בקשה לפי שיטה וכתובת.
- הקוד האמיתי רץ מולו: `LibraryUpdateDiscovery` עם `CachedLibraryReleaseClient` בסבב 1, ו-`CompanionAssetsService.verifyAndUpdate` עם `ExternalCatalogRepository`, `MagicDictionaryDownloader` ו-`BiographiesDownloader` האמיתיים בסבב 2.
- ה"לפני" נמדד על אותו GitHub מדומה עם הקוד הקודם:
  - בסבב 1: `GithubLibraryReleaseClient`.
  - בסבב 2: הקוד של ראש הענף לפני הסבב, 778046b94. שם הבדיקה החוזרת של הנלווים שלחה 3 בקשות API.

### מה לא שונה
- מה מתעדכן, סדר השלבים והודעות המשתמש.
- הרכיבים הנלווים עדיין נבדקים בזה אחר זה. כל שלב מדווח מצב משלו ("בודק עדכון קטלוגים", "בודק מילון חיפוש"), והשער של המראה בכונן מניח ריצה סדרתית. כל בדיקה כזאת היא עכשיו HEAD אחד בלבד.
- מראה בכונן (`LocalMirrorLibraryReleaseClient`, `library_mirror_companions`) ומסך הספרייה הריקה ממשיכים כמו קודם.
- הווקטורים הסמנטיים אחרי עדכון ספרייה ממשיכים להשתמש ב-API. ה-release שלהם אינו מסומן latest, ולכן אין לו הפניה.

## להחלטת המתחזקים
- הערכים: 24 שעות לתוקף רשימת ה-releases ולרישום המילון, ושעה המתנה אחרי פרסום release. אלה קבועים בקוד ולא הגדרה.

## בדיקות
- `test/library_update/cached_library_release_client_test.dart`, סבב 1, 9 בדיקות:
  - בדיקה חוזרת: 0 בקשות API ו-0 מניפסטים.
  - רשימה של כמה עמודים.
  - release חדש מוריד רק את המניפסט החדש.
  - נכס שהוחלף יורד מחדש.
  - רשימה ישנה.
  - רשימה שנשלפה סמוך לפרסום.
  - כשל בהפניה.
  - מטמון פגום.
  - הגבלת קצב.
- `test/library_update/companion_release_redirect_test.dart`, סבב 2, 9 בדיקות:
  - כל הנלווים יחד: בדיקה חוזרת עם 0 בקשות API ו-3 הפניות.
  - קטלוג: הפניה ו-version.txt בלבד. גרסה חדשה כן שואלת את ה-API.
  - ביוגרפיות: תג זהה בלי API. תג חדש כן שואל את ה-API.
  - מילון: הבדיקה הראשונה שואלת את ה-API והחוזרת לא. רישום בן יותר מ-24 שעות שואל שוב. סימון מותקן אחר שואל שוב.
  - הפניה חסומה (דף סינון): כל אחד משלושת הרכיבים חוזר ל-API.
- בלי שינוי הקוד של סבב 2 הבדיקה מתקמפלת, ו-5 מתוך 9 נכשלות. למשל "כל הנלווים": Expected 0, Actual 3. 4 בדיקות הנפילה ל-API עוברות בשני הצדדים.
- `test/external_catalog/external_catalog_repository_test.dart`: ה-MockClient של בדיקת "הורדת קטלוג אינה מעכבת קריאת מיפוי" עונה עכשיו 404 לבקשת HEAD. קודם הוא ספר כל בקשה לא מוכרת כהורדה.
- `flutter test -j 1 test/library_update test/app_scope test/update test/search/magic_dictionary_downloader_test.dart test/tools/biographies_downloader_test.dart test/external_catalog test/empty_library`:
  - בענף: 1641 עברו, 51 דולגו, 7 נכשלו.
  - לפני סבב 2 (778046b94): 1632 עברו, 51 דולגו, 7 נכשלו.
  - אותן 7 בשני הצדדים, וכולן תלויות סביבה:
    - הרשאות תיקייה ו-SQLITE_READONLY. הסביבה רצה כ-root.
    - gpg חי.
    - ניקוי גיבוי בספרייה קיימת.
- `dart analyze` נקי על הקבצים שנגעתי בהם. `dart format --set-exit-if-changed` נקי. `dart tool/ui_lint_cli.dart`: 0 הפרות חדשות.
- בדיקה בלתי תלויה מול upstream/dev העדכני (b038fc184), כל הסבבים יחד:
  - `companion_release_redirect_test` על dev: 4 עברו, 5 נכשלו. בענף: 9/9.
  - `cached_library_release_client_test` על dev, עם `GithubLibraryReleaseClient` הקיים במקום הלקוח החדש: 3 עברו, 6 נכשלו. בענף: 9/9.
  - `flutter test -j 1 test/library_update test/app_scope test/update test/external_catalog test/empty_library test/search/magic_dictionary_downloader_test.dart test/tools/biographies_downloader_test.dart test/tools/biographies_repository_test.dart test/book_common/view/book_author_biographies_test.dart`:
    - בענף: 1653 עברו, 51 דולגו, 7 נכשלו.
    - ב-dev: 1635 עברו, 51 דולגו, 7 נכשלו.
    - אותן 7 בדיוק בשני הצדדים (הרשאות תיקייה ו-SQLITE_READONLY כ-root, gpg חי, ניקוי גיבוי). ההפרש הוא 18 הבדיקות החדשות.

<!-- SUITE -->
