### הבעיה
לחיצה על "עדכן ספרייה", וגם הבדיקה האוטומטית, נשארת זמן רב במצב "בודק עדכוני ספרייה". מאחורי NetFree משתמשים רבים יוצאים מאותה כתובת IP, ולכן הבקשות האלה נחסמות או מוגבלות. הבקשות ל-api.github.com בלי הזדהות מוגבלות ל-60 בשעה לכל IP.

בדיווחים אמיתיים נראה גם הכשל של החיפוש הסמנטי: `SemanticFailure(network) ... uri=https://api.github.com/repos/Otzaria/SeforimLibrary/releases?per_page=100&page=1`. זו סריקת ה-releases של איתור הווקטורים, והיא רצה בכל הפעלה גם כשאין שום דבר חדש.

### כל הבקשות לפני ואחרי
מיפיתי את המסלול מהכפתור ועד ההורדה הראשונה:
- `LibraryUpdateBloc._check` ← `LibraryUpdateRepository.checkForUpdate` ← `LibraryUpdateDiscovery.discover` (החבילה otzaria_library_updater).
- כשאין עדכון לספרייה רץ `CompanionAssetsService.verifyAndUpdate`, לפי הסדר: קטלוג, מילון, ביוגרפיות, קישורי ביוגרפיות, ובסוף תזמון הווקטורים הסמנטיים ברקע.

בסבב 3 מיפיתי גם את המסלולים שמחוץ לכפתור: הווקטורים הסמנטיים, בדיקת הנגישות, עדכון התוכנה (שולחן עבודה ואנדרואיד), הספריות המצורפות והקטלוג של המודלים.

המספרים הם לבדיקה חוזרת בלי שום release חדש, עם ספרייה של 40 releases.

| רכיב | לפני: api.github.com | לפני: אחרים | אחרי: api.github.com | אחרי: אחרים |
|---|---|---|---|---|
| seforim.db: רשימת ה-releases | 1 (עמוד לכל 100 releases) | — | **0** | HEAD להפניה `releases/latest` |
| seforim.db: מניפסטי דלתא | — | 40 (אחד לכל מניפסט שפורסם אי פעם) | — | **0** (מטמון) |
| קטלוג אוצר החכמה (otzar-HB_catalog) | 1 (`releases/latest`) | version.txt | **0** | HEAD להפניה, ו-version.txt מכתובת ההורדה הקבועה |
| מילון החיפוש המקורב (SeforimMagicIndexer) | 1 (`releases/latest`) | — | **0** | HEAD להפניה |
| ביוגרפיות (toldot-gedolei-yisrael) | 1 (`releases/latest`) | — | **0** | HEAD להפניה |
| קישורי ביוגרפיות | — | 1 (raw.githubusercontent.com) | — | 1, ללא שינוי |
| **סבב 3:** ווקטורים סמנטיים, כשהווקטורים של גרסת הספרייה טרם פורסמו (רץ בכל הפעלה) | 3: סריקת releases ו-`releases/tags` לכל אחד משני המועמדים. 2 כשתג הספרייה ידוע | — | **0** | HEAD לדף ה-release ב-github.com, אחד לכל מועמד |
| **סבב 3:** ווקטורים סמנטיים, כשהם פורסמו ונמצאים ברשימה ששמר עדכון הספרייה | 2 עד 3 | המניפסט | **0** | המניפסט, ללא שינוי |
| **סבב 3:** שרשרת deltas של הווקטורים | `releases/tags` לכל חוליה, וסריקת releases לתגים | המניפסטים | **0** לחוליה שברשימה השמורה | HEAD לחוליה שאינה ברשימה |
| **סבב 3:** בדיקת נגישות (`isUpdateSourceReachable`), רק אחרי כשל | 1 | — | **0** כש-github.com עונה | HEAD להפניה של github.com |
| **סבב 3:** עדכון תוכנה באנדרואיד (`AndroidReleaseRepository`) | 1 (`releases/latest`) | — | **0** | HEAD להפניה `releases/latest` |
| עדכון תוכנה בשולחן העבודה | 0 (ההפניה כבר מ-#3913) | HEAD | 0 | ללא שינוי |
| ספריות מצורפות (מחברי זמננו) | 0 | מניפסט וחתימה מכתובת ההורדה של github.com | 0 | ללא שינוי |
| קטלוג מודלי החיפוש הסמנטי | 0 | 1 (raw.githubusercontent.com) | 0 | 1, ללא שינוי (ראו "להחלטת המתחזקים") |
| תלמוד בבלי (PDF) | 0, לא נבדק בשלב הזה | — | 0 | — |

**סה"כ api.github.com בהפעלה ובבדיקה חוזרת שאין בהן חדש:** לפני 4 בבדיקת הספרייה, ועוד 2 עד 3 לווקטורים כשהם ממתינים לפרסום, ועוד 1 באנדרואיד. **אחרי: 0.**

### התיקון

**סבב 1: רשימת ה-releases של הספרייה ומניפסטי הדלתא**
`CachedLibraryReleaseClient` הוא תת-מחלקה של `GithubLibraryReleaseClient`, ולכן אין שינוי בחבילה.
- קודם נשלחת בקשת HEAD להפניה של `github.com/Otzaria/SeforimLibrary/releases/latest`, בלי לעקוב אחריה. זה המנגנון ש-#3913 הכניס לבדיקת עדכון התוכנה, ושם נמדד שהבקשה לא נספרת במכסה.
- הרשימה השמורה נקראת בלי API רק כשמתקיימים שלושה תנאים:
  - התג שבהפניה זהה לתג שנצפה כשהרשימה נשלפה, והוא release יציב ברשימה.
  - הרשימה נשלפה לפחות שעה אחרי פרסומו.
  - הרשימה בת פחות מ-24 שעות.
- כל מניפסט נשמר במטמון לפי המזהה, `updated_at`, הגודל וה-digest של הנכס. נכס שהוחלף יורד מחדש.

**סבב 2: הרכיבים הנלווים**
כל רכיב שאל בכל בדיקה את `api.github.com/repos/<repo>/releases/latest`. עכשיו נשאלת קודם אותה הפניה של github.com (`tryLatestStableTagViaRedirect` ב-`latest_release_redirect.dart`):
- **ביוגרפיות:** אם התג המותקן (`biographies-app.json.gz.version`) זהה לתג שבהפניה, הרכיב מעודכן.
- **קטלוג:** `version.txt` נקרא מכתובת ההורדה הקבועה `github.com/Otzaria/otzar-HB_catalog/releases/download/<tag>/version.txt`. אם הגרסה לא חדשה מהמותקנת, הרכיב מעודכן. אם יש גרסה חדשה, ה-API נשאל כמו קודם, כי הגודל וה-digest של ההורדה באים ממנו.
- **מילון:** הסימון שלו הוא ה-digest של הנכס ולא התג. אחרי בדיקה מול ה-API, או אחרי התקנה, נרשמים ב-`<data root>/library_release_cache/lexical_release.json` התג והסימון. בבדיקה הבאה ה-API לא נשאל כשהרישום בן פחות מ-24 שעות, הסימון המותקן זהה לרשום, הקובץ קיים וההפניה מצביעה על אותו תג.

**סבב 3: הווקטורים הסמנטיים, בדיקת הנגישות ועדכון התוכנה באנדרואיד**
- **ווקטורים (`SemanticVectorsReleaseLocator`):** ה-releases של הווקטורים נמצאים באותו מאגר, SeforimLibrary, ולכן גם ברשימה שעדכון הספרייה כבר שומר. `CachedLibraryReleaseClient.readCachedReleases` חושף אותה, והאיתור קורא ממנה את תג הספרייה ואת ה-release של כל מועמד. עם זה, שום סריקת releases ושום `releases/tags`.
  - רשומה חלקית ברשימה, למשל כשהיא נשלפה באמצע העלאת הנכסים, או רשומה שנדחתה בבדיקה, נשאלת שוב מה-API כמו קודם.
  - release שאינו ברשימה, למשל ווקטורים שפורסמו אחרי שהרשימה נשמרה, נבדק קודם ב-HEAD לדף שלו `github.com/Otzaria/SeforimLibrary/releases/tag/<tag>`. הבקשה לא נספרת במכסה. רק 404 עם חתימת GitHub (`x-github-request-id`) נחשב "לא פורסם". כל תשובה אחרת, כמו דף חסימה, 403, 500 או כשל רשת, ממשיכה ל-API כמו קודם. לכן הווקטורים שממתינים לפרסום כבר לא עולים 2 עד 3 בקשות API בכל הפעלה.
  - שרשרת ה-deltas מוצאת את תגי הספרייה ואת ה-deltas באותה רשימה.
  - האימות לא השתנה. הרשימה השמורה כוללת גם את הערות ה-release (`body`), ולכן נבדקים גם ה-digest של הנכס וגם ה-SHA-256 שפורסם בהערות, בדיוק כמו בתשובת ה-API. מניפסט שה-API דוחה (`artifactNotPublished`) נדחה גם מהרשימה השמורה.
- **בדיקת הנגישות (`isUpdateSourceReachable`):** היא רצה אחרי כשל, כדי להבחין בין חסימת סינון לשגיאה אמיתית. עכשיו נשלח קודם HEAD להפניה של github.com. תשובה עם חתימת GitHub אומרת "נגיש", בלי לשאול את api.github.com. ה-API נשאל רק כש-github.com לא ענה בחתימה. ה-timeout חל על הבדיקה כולה.
- **עדכון תוכנה באנדרואיד (`AndroidReleaseRepository.latest`):** כמו בשולחן העבודה (#3913), קודם נשלח HEAD להפניה `github.com/Otzaria/otzaria/releases/latest`. כשקוד הגרסה של התג אינו גדול מה-versionCode המותקן, אין עדכון, וה-API לא נשאל. ה-versionCode הוא קוד התג (`0.9.98+99803` ב-pubspec מול התג `0.9.98.3`). כשל בהפניה, או תג חדש, ממשיכים ל-API כמו קודם.

**בכל המקרים:**
- כשההפניה נכשלת (למשל דף חסימה), ה-API נשאל כמו קודם.
- כשהמקור הוא כונן (`isLocalSourceClient`), ה-API נשאל כמו קודם.
- הגבלת קצב (403/429) מגיעה עם אותן הודעות.
- הכול ישירות מול GitHub, בלי שרתי אוצריא ובלי הגדרה חדשה.

**למה לא ETag:** לפי המדידה ב-#3913, גם תשובת 304 לבקשה בלי הזדהות נספרת במכסה. זו גם הסיבה ש-#3850 נסגר. ההפניות של github.com ודפי ה-release לא נספרות בכלל, ולכן הן עדיפות.

### שיטת המדידה
- GitHub מדומה (MockClient) סופר כל בקשה לפי שיטה וכתובת.
- הקוד האמיתי רץ מולו:
  - בסבב 1: `LibraryUpdateDiscovery` עם `CachedLibraryReleaseClient`.
  - בסבב 2: `CompanionAssetsService.verifyAndUpdate` עם `ExternalCatalogRepository`, `MagicDictionaryDownloader` ו-`BiographiesDownloader` האמיתיים.
  - בסבב 3: `SemanticVectorsReleaseLocator`, `isUpdateSourceReachable` ו-`AndroidReleaseRepository` האמיתיים.
- ה"לפני" נמדד על אותו GitHub מדומה עם הקוד של upstream/dev. בווקטורים, עם שני מועמדים (חלונות ועוגן) שעוד לא פורסמו: 3 בקשות API בלי תג הספרייה, ו-2 עם התג.

### מה לא שונה
- מה מתעדכן, סדר השלבים והודעות המשתמש.
- הרכיבים הנלווים עדיין נבדקים בזה אחר זה. כל שלב מדווח מצב משלו, והשער של המראה בכונן מניח ריצה סדרתית.
- מראה בכונן (`LocalMirrorLibraryReleaseClient`, `library_mirror_companions`) ומסך הספרייה הריקה ממשיכים כמו קודם.
- **ספריות מצורפות:** הן לא פונות ל-API. הבדיקה האוטומטית רצה רק כשהגיע זמנה, והצעת ספרייה רשמית נשמרת בזיכרון אחרי שנמצאה. פתיחה שנייה של הכרטיס לא שולחת בקשה. לא נגעתי בקוד הזה, כי #7618 משנה בו את הצגת 404.
- קישורי הביוגרפיות וקטלוג המודלים הסמנטיים נשארו בקשה אחת כל אחד ל-raw.githubusercontent.com. הבקשות האלה לא נספרות במכסת ה-API.

## להחלטת המתחזקים
- הערכים: 24 שעות לתוקף רשימת ה-releases ולרישום המילון, ושעה המתנה אחרי פרסום release. אלה קבועים בקוד ולא הגדרה.
- קטלוג המודלים הסמנטיים (`SemanticCatalogClient.fetch`) נקרא מ-`raw.githubusercontent.com/Otzaria/otzaria/<commit הבנייה>/assets/semantic/catalog.json`. זה אותו קובץ שכבר מצורף לאפליקציה מאותו commit, ולכן הבקשה מחזירה תוכן זהה. אפשר לוותר עליה, אבל לא נגעתי בזה כי זה עיצוב מכוון של b1c414a3d.
- בדיקת הנגישות: כש-github.com עונה אבל רק api.github.com חסום בסינון, התשובה היא "נגיש", ולכן תוצג השגיאה עצמה ולא הודעת הסינון. ה-API נשאל רק כש-github.com לא ענה.

## בדיקות
- `test/library_update/cached_library_release_client_test.dart`, סבב 1, 11 בדיקות: בדיקה חוזרת עם 0 בקשות API ו-0 מניפסטים, רשימה של כמה עמודים, release חדש, נכס שהוחלף, רשימה ישנה, רשימה סמוך לפרסום, תג שהתחלף, כשל בהפניה, מטמון פגום והגבלת קצב.
- `test/library_update/companion_release_redirect_test.dart`, סבב 2, 9 בדיקות. כל הנלווים יחד: בדיקה חוזרת עם 0 בקשות API ו-3 הפניות.
- `test/semantic_search/semantic_release_locator_shared_listing_test.dart`, סבב 3, 11 בדיקות:
  - בדיקה חוזרת מהרשימה השמורה: 0 בקשות API, והמניפסט בלבד.
  - בלי רשימה שמורה: אותן בקשות API כמו קודם.
  - ווקטורים שלא פורסמו: HEAD לדף בלבד, 0 בקשות API.
  - ווקטורים שפורסמו אחרי שהרשימה נשמרה: בקשת API אחת.
  - דף שאינו מכריע (404 בלי חתימה, 403, 500): ה-API נשאל.
  - רשומה חלקית: ה-API נשאל.
  - שרשרת deltas בלי בקשות API.
  - `readCachedReleases`.
  - הערות release עם SHA-256 שונה מהמניפסט, דרך הרשימה שנשמרה בפועל ב-`CachedLibraryReleaseClient`: נדחה (`artifactNotPublished`) כמו ב-API. לפני שהערות ה-release נשמרו ברשימה, הבדיקה הזאת קיבלה את המניפסט.
- `test/core/update_source_reachability_test.dart`: 2 בדיקות חדשות. github.com חתום: בקשה אחת ל-github.com ו-0 ל-API. github.com חסום ו-API חתום: נגיש. 6 הבדיקות הקיימות עוברות בלי שינוי.
- `test/android_update/android_release_repository_test.dart`: 2 בדיקות חדשות. התג המותקן הוא האחרון: HEAD בלבד. תג חדש: ה-API כמו קודם.
- על upstream/dev (2de93777c), עם קובצי הבדיקה של הענף:
  - שתי בדיקות הנגישות החדשות נכשלות. למשל, נשלחה `GET api.github.com` במקום `HEAD github.com` בלבד.
  - בדיקת "המותקנת היא האחרונה" באנדרואיד נכשלת.
  - בדיקת האיתור לא מתקמפלת, כי אין בבסיס את `webBase`, `cachedReleases` ו-`readCachedReleases`.
- `flutter test -j 1 test/library_update test/app_scope test/update test/external_catalog test/empty_library test/semantic_search test/android_update test/core test/settings test/attached_libraries test/search/magic_dictionary_downloader_test.dart test/tools/biographies_downloader_test.dart test/tools/biographies_repository_test.dart`:
  - בענף: 5741 עברו, 76 דולגו, 12 נכשלו. ההפרש מהבסיס הוא 35 הבדיקות החדשות של שלושת הסבבים (11, 9 ו-15).
  - ב-upstream/dev (2de93777c, הבסיס של הענף): 5706 עברו, 76 דולגו, 12 נכשלו.
  - אותן 12 בדיוק בשני הצדדים, וכולן תלויות סביבה: הרשאות תיקייה ו-SQLITE_READONLY (הסביבה רצה כ-root), gpg חי וניקוי גיבוי.
- `dart analyze lib test` נקי. `dart format --set-exit-if-changed` נקי על כל הקבצים שהשתנו. `dart tool/ui_lint_cli.dart`: 638 בענף וגם בבסיס, 0 הפרות חדשות.

<!-- SUITE -->
