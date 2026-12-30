NOT READY
REPORT ONLY (readerlinks30: הרווח באפליקציה מתחת ל-10% מזמן ה-UI של הגלילה → דיווח בלבד). אין ענף perf/reader-links-3012 ל-PR.
הניסוי: wip/fix-readerlinks30 @ 3573f1b8d (הקוד ב-commit "wip fix2", המדידה ב-measure30/). base: upstream/dev bcaafd11b.
מה נבדק: shouldRebuildReader (reader_build_policy.dart) מעביר linksLoading ו-awaitingInitialLinks. linksLoading נקרא רק בתפריט ההקשר (תת-תפריט המפרשים), awaitingInitialLinks רק ב-InitialLinksCover דרך context.select משלו. links/linksByLine ו-contentVersion הקורא באמת צריך.
בדיקת ספירה (מסך הקורא המלא): 3 חלונות קישורים בונים את שלד הקורא 6 פעמים ב-dev ו-3 בניסוי; טעינה שנכשלה 2→0; סיום המתנת הפתיחה 1→0.
באפליקציה (profile, חלש, v44, 40 צעדי גלגלת, 6 דגימות לספר): ברכות זמן UI 1326→1314ms, פריים ארוך 72→68; בראשית 1528→1530ms, 139→103 (בתוך הרעש). בניות שלד הקורא: 9→9, 11→11, 13→12. הבנייה של linksLoading=true נופלת באותו פריים של בנייה אחרת, ולכן אין חיסכון אמיתי.
ממצא בדרך (חשוב למי שיגע בשער): props של TextBookLoaded משווים links רק לפי מספר, ו-linksByLine לא בהם. חלון חדש באותו מספר קישורים נבנה היום רק בזכות הדגל שמתחלף. הניסוי מוסיף בדיקת זהות של links/linksByLine (בדיקת שער שנכשלת ב-dev בלי הדגל).
בדיקות הניסוי: 376 קבצים (test/text_book + מייבאים) -j 2: ענף +4635 ~1 -0, dev +4632 ~1 -0. analyze נקי, ui_lint בלי חדשות, merge-tree מול 10 PRs שנוגעים ב-simple_text_viewer.dart: בלי קונפליקט חדש (השינוי שם הוזז לקריאה ל-_buildCommentatorsMenuItems בגלל #8507).
להחלטה: א. להשאיר (מומלץ). ב. לקחת רק את בדיקת הזהות בשער כהגנה (לא ביצועים, אין באג גלוי ב-dev).
נמצא בדרך: quiet_ms ריק בכל הדגימות, גם ב-dev: האפליקציה לא נרגעת 15 שניות אחרי גלילה. לא נבדק.
perf30-join: התנאי שלו מתקיים (prbody/readerlinks30-fix קיים), אבל אין ענף מהיחידה הזו לצרף.
