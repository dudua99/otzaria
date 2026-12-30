# readerlinks30: האם הקורא כולו נבנה פעמיים בכל חלון קישורים בגלילה

**תוצאה: דיווח בלבד, אין ענף ל-PR.** בבדיקת ספירה השינוי חוסך בנייה אחת של הקורא בכל חלון קישורים, אבל באפליקציה האמיתית (בנייה profile, מחשב חלש) אין הבדל שאפשר למדוד: זמן ה-UI של הגלילה, הפריים הארוך ומספר הבניות של הקורא נשארים כמו ב-dev. זה רחוק מ-10% מזמן ה-UI, שהוא הסף של המשימה.

## מה בדקתי
`shouldRebuildReader` ‏(lib/text_book/utils/reader_build_policy.dart) מעביר את `linksLoading` ואת `awaitingInitialLinks`. בכל חלון קישורים חדש ה-bloc פולט שני מצבים: קודם `SetLinksLoading(true)` (text_book_bloc.dart:3676) ואחר כך את הקישורים עם `linksLoading: false` (‏`_onUpdateLinks`, שורה 3880).

מי קורא את השדות בעץ הקורא:
- `linksLoading`: רק תפריט ההקשר, בתת-התפריט "מפרשים על פסקה זו" ("טוען מפרשים…"). בתצוגה המשולבת התפריט כבר קורא את המצב העדכני מה-bloc (`_buildContextMenuForIndex`). בצורת הדף (simple_text_viewer.dart:2904) הוא קורא את המצב שנשמר בבנייה. חלונית המפרשים מאזינה בעצמה (BlocSelector ב-commentary_list_base.dart:2275).
- `awaitingInitialLinks`: רק `InitialLinksCover` בתצוגה המשולבת, דרך `context.select` משלו (combined_book_screen.dart:4278).
- `links` ו-`linksByLine`: הקורא צריך אותם (קווי הקישור). `contentVersion`: הקורא צריך אותו (קטע תוכן חדש).

## מה ניסיתי (wip/fix-readerlinks30, לא ל-PR)
1. השער מתעלם מ-`linksLoading` ומ-`awaitingInitialLinks`.
2. תת-תפריט המפרשים בצורת הדף קורא את המצב העדכני מה-bloc כשהוא נפתח. השינוי נמצא בקריאה ל-`_buildCommentatorsMenuItems` ולא בשורה 2904, כדי לא ליצור קונפליקט עם ה-PR הפתוח שלנו #8507.
3. ממצא בדרך, וחובה אם נוגעים בשער: ה-props של `TextBookLoaded` משווים את `links` רק לפי מספרם, ו-`linksByLine` לא נמצא בהם בכלל. חלון חדש עם אותו מספר קישורים נבנה היום **רק בזכות הדגל שמתחלף**. מי שיסיר את `linksLoading` מהשער בלי לבדוק את הזהות של `links` / `linksByLine` ישבור את קווי הקישור בחלון החדש. בניסוי השער בודק את הזהות של שני האוספים.

## בדיקות
- בדיקת ספירה חדשה (מסך הקורא המלא, `TextBookViewerBloc`): שלושה חלונות קישורים בונים את `TextBookScaffold` ‏6 פעמים ב-dev ו-3 בענף. טעינה שנכשלה: 2 מול 0. סיום ההמתנה לקישורי הפתיחה: 1 מול 0. שורות הטקסט נבנות 9 פעמים בשניהם (הקווים מתעדכנים).
- בדיקות שער: דגל הטעינה לבדו לא בונה; חלון באותו מספר קישורים כן בונה (נכשלת ב-dev בלי הדגל). בדיקת שמירה לתפריט: "טוען מפרשים…" לפי המצב העדכני.
- כל test/text_book ומי שמייבא את הקבצים (376 קבצים, `flutter test -j 2`): ענף ‎+4635 ~1 -0, ‏dev ‏bcaafd11b ‏‎+4632 ~1 -0 (3 בדיקות חדשות). analyze נקי על הקבצים שנגעו, ui_lint בלי חדשות.
- merge-tree מול 10 ה-PRs הפתוחים שנוגעים ב-simple_text_viewer.dart: בלי קונפליקט חדש.

<!-- SUITE -->

## מדידה באפליקציה
- upstream/dev ‏bcaafd11b מול אותו עץ + השינוי, בניית profile ללינוקס, Xvfb ‏1280x800, ממשק בעברית, ספרייה v44-20261218123905.
- הכלי: action probe של perf/action-probe-btn, ‏`--cpu weak` ‏(cgroup v1, ‏40% מליבה אחת, 4G, ה-raster מחוץ למכסה), ‏`--count-builds`.
- התרחיש: `reader_links_scroll_test.dart` (ב-wip, תיקייה measure30): פותחים ספר, מחכים שקישורי הפתיחה ייטענו, ו-40 צעדי גלגלת של 300px מעל הקורא. 2 הפעלות, בכל אחת קרה ושתי חמות = 6 דגימות לכל ספר.

| ספר | | זמן UI ‏(ms) | פריים ארוך ‏(ms) | עצירת UI ‏(ms) | בניות של שלד הקורא |
|---|---|---|---|---|---|
| ברכות | dev | 1326 [1266..1465] | 72 [19..83] | 108 [98..179] | 9, 9 |
| ברכות | ענף | 1314 [1221..1470] | 68 [16..75] | 99 [83..162] | 9, 9 |
| בראשית | dev | 1528 [1450..1578] | 139 [88..188] | 313 [274..488] | 11, 13 |
| בראשית | ענף | 1530 [1426..1709] | 103 [84..184] | 272 [264..395] | 11, 12 |

בכל גלילה כזו נטען חלון קישורים אחד או שניים (`linkWindows` ביומן התרחיש). הבנייה של `linksLoading=true` נופלת כמעט תמיד באותו פריים של בנייה אחרת של הקורא (כותרת, מיקום, הקישורים עצמם), ו-BlocBuilder בונה פעם אחת לכל פריים. לכן החיסכון שבבדיקה לא מופיע באפליקציה. ההבדלים בטבלה בתוך הרעש.

## להחלטה
- א. להשאיר (ההמלצה): אין רווח מדיד.
- ב. לקחת רק את סעיף 3 (בדיקת הזהות של `links` / `linksByLine` בשער) עם בדיקת השער שלו, כהגנה: היום זה עובד רק בגלל הדגל. זה לא שינוי ביצועים, וב-dev אין באג גלוי.

## נמצא בדרך (לא טופל)
בכל הדגימות `quiet_ms` ריק: האפליקציה לא נרגעת (300ms בלי פריים ובפחות מ-5% מעבד) עד 15 שניות אחרי הגלילה, גם ב-dev. לא בדקתי מה רץ.

## שחזור
wip/fix-readerlinks30 @ 3573f1b8d: התרחיש ב-measure30/, הנתונים ב-measure30/data/ ‏(dev.tsv, ‏branch.tsv, השורות של הכלי, fix.patch).
```
git checkout origin/perf/action-probe-btn -- tool/perf_probe integration_test
cp measure30/reader_links_scroll_test.dart integration_test/action_probe/
bash tool/perf_probe/setup_linux_probe_env.sh
tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/reader_links_scroll_test.dart --cpu weak --runs 2 --warm 2 --count-builds --out dev.tsv
```
