### הבעיה
לחיצה על "עדכן ספרייה", וגם הבדיקה האוטומטית, נשארת זמן רב במצב "בודק עדכוני ספרייה". מאחורי NetFree משתמשים רבים יוצאים מאותה כתובת IP, ולכן הבקשות האלה נחסמות או מוגבלות. הבקשות ל-api.github.com בלי הזדהות מוגבלות ל-60 בשעה לכל IP.

### מה קורה בבדיקה (upstream/dev, נמדד)
מיפיתי את המסלול מהכפתור ועד ההורדה הראשונה: `LibraryUpdateBloc._check` ← `LibraryUpdateRepository.checkForUpdate` ← `NetworkLibraryUpdatePlans` ← `LibraryUpdateDiscovery.discover` (מהחבילה otzaria_library_updater @1ad7567). אחר כך, כשאין עדכון לספרייה, רץ `CompanionAssetsService.verifyAndUpdate`. בדיקת הנגישות (`isUpdateSourceReachable`) רצה רק אחרי כשל.

| רכיב | כתובת | סוג | בקשות בכל בדיקה (לפני) |
|---|---|---|---|
| רשימת releases של הספרייה | `api.github.com/repos/Otzaria/SeforimLibrary/releases?per_page=100&page=N` | API | עמוד לכל 100 releases |
| מניפסטי דלתא | `github.com/.../releases/download/<tag>/patch-*.manifest.json` | הורדת נכס, ברצף | **אחת לכל מניפסט בכל release שפורסם אי פעם** |
| DB מלא מפוצל (רק אם הגרסה האחרונה מפוצלת) | מניפסט הפיצול, הורדת נכס | הורדת נכס | 1 |
| קטלוג אוצר החכמה | `api.github.com/repos/Otzaria/otzar-HB_catalog/releases/latest` + קובץ הגרסה | API + הורדה | 2 |
| מילון החיפוש | `api.github.com/repos/Otzaria/SeforimMagicIndexer/releases/latest` | API | 1 |
| ביוגרפיות | `api.github.com/repos/Otzaria/toldot-gedolei-yisrael/releases/latest` | API | 1 |
| קישורי ביוגרפיות | `raw.githubusercontent.com/...` | הורדה | 1 |

הבזבוז העיקרי הוא ש-`discover()` קורא `fetchManifest` לכל נכס `patch-*.manifest.json` בכל release, אחד אחרי השני, גם כשלא פורסם שום release חדש. כך זה מאז 126293309 ("סינכרון delta"). כל מניפסט כזה הוא בקשה ל-github.com ועוד הפניה לשרת הנכסים.

### התיקון
`CachedLibraryReleaseClient` הוא תת-מחלקה של `GithubLibraryReleaseClient`, ולכן אין שינוי בחבילה. הוא מחובר ב-`app_scope_providers.dart` במקום הלקוח הקודם, וכל הבקשות עדיין יוצאות ישירות ל-GitHub.
- **רשימת ה-releases:** קודם נשלחת בקשת HEAD להפניה של `github.com/Otzaria/SeforimLibrary/releases/latest`, בלי לעקוב אחריה. זה אותו מנגנון ש-#3913 הכניס לבדיקת עדכון התוכנה, ושם נמדד שהבקשה הזאת לא נספרת במכסה. הרשימה השמורה נקראת בלי בקשת API רק כשמתקיימים שלושה תנאים:
  - התג שבהפניה כבר נמצא ברשימה כ-release יציב.
  - הרשימה נשלפה לפחות שעה אחרי פרסומו. לפני כן ייתכן שהנכסים עוד עלו, ונכס ב-state שאינו uploaded מסונן.
  - הרשימה בת פחות מ-24 שעות. כך נקלט גם נכס שנוסף ל-release קיים, וגם release שפורסם בלי סימון "latest".
  בכל מקרה אחר, וגם כשההפניה נכשלת (למשל דף חסימה), הרשימה נשלפת מה-API כמו קודם. ברשימה השמורה נשארים רק השדות ש-`LibraryRelease.fromJson` קורא.
- **מניפסטים:** כל מניפסט נשמר בקובץ משלו. הוא נקרא מהמטמון רק כשהמזהה, `updated_at`, הגודל וה-digest של הנכס ברשימה זהים לשמורים. נכס שהוחלף יורד מחדש.
- **למה לא ETag:** לפי המדידה ב-#3913, גם תשובת 304 לבקשה בלי הזדהות נספרת במכסה. זו גם הסיבה ש-#3850 נסגר.
- כשל בקריאת המטמון או בכתיבה אליו מחזיר להתנהגות הקודמת. הגבלת קצב (403/429) ממשיכה להגיע כ-`GithubRateLimitException`, עם ההודעה הקיימת.
- המטמון נשמר בתיקייה `<data root>/library_release_cache`.

### לפני ואחרי (נמדד עם GitHub מדומה שסופר בקשות, `LibraryUpdateDiscovery` האמיתי)
| מצב | לפני: API | לפני: מניפסטים | אחרי: API | אחרי: מניפסטים | אחרי: הפניה ב-github.com |
|---|---|---|---|---|---|
| 40 releases, בדיקה ראשונה | 1 | 40 | 1 | 40 | 0 (אין מטמון) |
| 40 releases, בדיקה חוזרת בלי חדש | 1 | 40 | **0** | **0** | 1 |
| 150 releases, בדיקה חוזרת בלי חדש | 2 | 150 | **0** | **0** | 1 |
| release חדש אחד | 1 | 41 | 1 | **1** | 1 |

במספרים האלה לא נכללים הרכיבים הנלווים, שלא השתנו: 3 בקשות API ו-2 הורדות בכל בדיקה. לכן בבדיקה חוזרת בלי release חדש יורדות בקשות ה-API של הספרייה מ-1 ל-0, ומספר הבקשות הכולל של הספרייה יורד מ-1+M ל-1, כאשר M הוא מספר המניפסטים בכל ה-releases.

### מה לא שונה
- מה מתעדכן, סדר השלבים וההודעות למשתמש לא השתנו.
- מראה בכונן (`LocalMirrorLibraryReleaseClient`) ומסך הספרייה הריקה (`empty_library_bloc`) ממשיכים להשתמש בלקוח הקודם.
- הרכיבים הנלווים (קטלוג, מילון וביוגרפיות) עדיין שולחים בקשת `releases/latest` ל-API בכל בדיקה. אפשר לחסוך גם אותן באותה שיטת הפניה. לכל אחד מהם יש סימון התקנה משלו (תג, digest או קובץ גרסה), ולכן זה יבוא ב-PR נפרד.

## להחלטת המתחזקים
- הערכים שנבחרו: 24 שעות לתוקף הרשימה ושעה להמתנה אחרי פרסום release. אלה קבועים בקוד ולא הגדרה.
- האם להמשיך באותה שיטה גם לרכיבים הנלווים.

## בדיקות
- נוספה `test/library_update/cached_library_release_client_test.dart` עם 9 בדיקות:
  - בדיקה חוזרת שולחת 0 בקשות API ו-0 מניפסטים.
  - רשימה של כמה עמודים.
  - release חדש מוריד רק את המניפסט החדש.
  - נכס שהוחלף יורד מחדש.
  - רשימה בת יותר מ-24 שעות נשלפת מחדש.
  - רשימה שנשלפה סמוך לפרסום לא משמשת לדילוג.
  - כשל בהפניה חוזר ל-API.
  - מטמון פגום חוזר לבקשות הרגילות.
  - הגבלת קצב מגיעה כ-`GithubRateLimitException`.
- ב-upstream/dev הבדיקה לא מתקמפלת, כי המחלקה לא קיימת. מדידת ה-"לפני" בטבלה נעשתה על אותו GitHub מדומה עם `GithubLibraryReleaseClient` המקורי.
- `flutter test -j 1 test/library_update test/app_scope test/update/latest_release_redirect_test.dart`:
  - בענף: 738 עברו, 4 דולגו, 4 נכשלו.
  - ב-upstream/dev: 729 עברו, 4 דולגו, 4 נכשלו.
  - אותן 4 בדיקות נכשלות בשני הצדדים, כולן ב-`library_update_repository_test.dart`: תיקייה חסומה ו-SQLITE_READONLY. הן נכשלות כי הסביבה רצה כ-root, והרשאות התיקייה לא חוסמות root.
- `dart analyze` נקי על lib/library_update, lib/app_scope, lib/update ו-test/library_update.
- `dart format --set-exit-if-changed` נקי על הקבצים שנגעתי בהם.
- `dart tool/ui_lint_cli.dart` בלי הפרות חדשות.

<!-- SUITE -->
