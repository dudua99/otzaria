# perf30-first2: השימוש הראשון אחרי ההפעלה מול השימוש השני

**תוצאה: SCOUT, אין שינוי קוד.** רק לפתיחת ספר יש פער של יותר מ-300ms, וגם זה רק במחשב חלש. החלק של הפער שאפשר לייחס לקוד נבדק בתיקון אחד, והתיקון לא שיפר.

## איך נמדד
- המשך של perf30-first, שנקטע (wip/fix-perf30-first @ c74dbeba6). שם U10 מצא ב-JIT פער של כ-110ms בלבד באיתור.
- בניית profile ללינוקס תחת Xvfb בגודל 1280x800, ממשק בעברית. Flutter 3.50.1 הרגיל: גרסה 3.47.9 מ-SHOTS.md כבר לא מתאימה ל-SDK ‏3.14. ספרייה v44-20261218123905. dev = bcaafd11b.
- הכלי: action probe של `perf/action-probe-btn`. הקבצים הועתקו לעץ העבודה ולא נכנסו ל-commit. התרחיש `first_test.dart` נמצא ב-wip.
- כל פעולה רצה בהפעלה נפרדת (`--only`), 5 הפעלות, ובכל הפעלה פעם קרה ועוד שתי חזרות. כך הדגימה הקרה היא באמת השימוש הראשון בתהליך. בחזרות השתמשתי בשאילתות או בספרים אחרים, כדי שאף מטמון תוצאות לא יענה. המדד הוא content_ms: מהלחיצה עד הפריים שבו התוכן מוצג.
- מחשב חלש: cgroup v1, ליבה אחת, 40% ממנה וזיכרון של 4G. ה-raster רץ מחוץ למכסה, כמו בכל יחידות btn/perf30.

## התוצאות (חציון ms; טווח בסוגריים)
| פעולה | רגיל: ראשון / שני | חלש: ראשון / שני |
|---|---|---|
| פתיחת ספר מהספרייה | 476 [454-525] / 347 | **1050 [797-1339] / 539** |
| אותו דבר, כשהספר הראשון הוא שמות | | 979 / 448 |
| הגדרות | 207 / 149 | 406 / 306 |
| חלונית המפרשים | 92 / 79 | 192 / 189 |
| שאילתת איתור ראשונה (אחרי פתיחת החלונית) | 647 / 624 | 1027 / 726 (שאילתות שונות) |
| חיפוש בטקסט | לא נמדד | לא נמדד |

**חיפוש בטקסט:** האינדקס המוכן של v44 שמור בפורמט הישן, וקובצי ה-tantivy נמצאים בשורש `index/`. מאז #8213 ה-dev קורא את `index/library` (SeforimSearchEngine), ולכן מוצגת ההודעה "אינדקס החיפוש לא קיים". כדי למדוד צריך גרסת ספרייה עם אינדקס בפורמט החדש, או בנייה מלאה של האינדקס, שלוקחת שעות.

## פתיחת הספר הראשונה: לאן הולך הפער (מחשב חלש)
- **שלבי הטעינה** (RecentBookOpens; כדי לראות אותם, השלבים הודפסו זמנית תמיד ולא רק בתקיעה): הטעינה הראשונה לוקחת כ-400ms, והבאות כ-125ms. התוכן: כ-200 מול כ-25ms. TOC: כ-80 מול כ-14ms. anchorLines: כ-130 מול כ-60ms.
- **db_read_worker** (הדפסות זמניות): ה-worker נוצר בעצלות בפתיחה הראשונה, וזה לוקח 101ms. בקשת ה-textRange הראשונה לוקחת 184ms, והבאות 33 עד 47ms. ההפרש שנשאר אחרי ה-spawn הוא פתיחת החיבור (ensureRepo) ומטמון SQLite ריק בחיבור החדש.
- **צד ה-UI:** מהלחיצה ועד שהטעינה מתחילה עוברים כ-190ms בפעם הראשונה, וכ-53ms בפעמים הבאות. כלומר כ-135ms לפני כל בקשה למסד, כנראה הבנייה הראשונה של מסך הקריאה. את זה לא ייחסתי.
- דגימת CPU דרך ה-VM service (normal): ה-isolate הראשי עסוק רק כ-100 עד 130ms מתוך חלון קר של כ-500ms. `getCpuSamples` על isolate של worker ("book search worker" ואחרים) מפיל את ה-VM service, ולכן בשיטה הזו אפשר לדגום רק את ה-isolate הראשי.

## מה נוסה ונדחה
`DbReadWorker.warmUp()` יוצר את worker הטווחים אחרי חשיפת החלון, בתוך `_runDeferredCacheWarmups`, כמו חימום WebView2. בדיקת A/B במחשב חלש, 5 הפעלות לכל צד ואותו מכשור:
- dev: הפתיחה הראשונה 907ms [762-1159]
- עם החימום: 1006ms [902-1150]

אין שיפור. ה-spawn יורד מהמסלול, אבל הבקשה הראשונה עדיין איטית (פתיחת החיבור), וגם 135ms בצד ה-UI נשארים. מעבר לזה, ה-worker עצל בכוונה (22101761a, "isolate עצל אחד"). חימום שפותח גם חיבור היה מחזיק חיבור SQLite ומטמון גם אצל משתמש שלא פותח ספר, ולפי AGENTS.md "Startup Path" זה לא מוצדק בלי רווח של 20%.

## למי שימשיך
1. לייחס את 135ms שבין הלחיצה ל-LoadContent בפתיחה הראשונה: סימוני `dart:developer` Timeline סביב AddTab ועד הבנייה הראשונה של TextBookScreen.
2. לבדוק כמה עולה `SeforimRepository.ensureInitialized` ב-worker בחיבור ראשון, ומה ממנו אפשר לדחות.
3. חיפוש בטקסט: לחזור על המדידה כשתהיה ספרייה עם אינדקס `index/library`.

## לשחזור
```
tool/perf_probe/setup_linux_probe_env.sh   # מ-origin/perf/action-probe-btn
# Flutter 3.50.1: storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.50.1-stable.tar.xz
python3 tool/ci/prepare_native_build_dependencies.py --platform linux --arch x64 --mode profile
tool/perf_probe/fetch_real_library.sh --with-index
git checkout origin/perf/action-probe-btn -- tool/perf_probe integration_test
git show origin/wip/fix-perf30-first2:first_test.dart > integration_test/action_probe/first_test.dart
tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/first_test.dart --cpu weak --runs 5 --warm 2 --only 'first book open' --out weak.tsv
```
המספרים הגולמיים, יומני FIRSTT/OPENPHASES וה-diff של המכשור הזמני ושל החימום שנדחה נמצאים ב-wip/fix-perf30-first2 @ d43ed8d.
