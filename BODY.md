# btn-reader — מדידת כפתורי הקורא (סקירה, בלי שינוי קוד)

לא נפתח PR: לא נמצא שינוי בטוח שעובר את סף ה-20% בריצה הזו. זה דוח מדידה למחזור הבא.

## מה המשתמש עושה ומה נמדד
אפליקציה אמיתית (בניית profile ללינוקס, Xvfb, עברית, 1280x800), ספרייה v44 אמיתית, כלי המדידה של btn-harness. שני פרופילים: רגיל (4 ליבות) וחלש (ליבה אחת, 40%, 4GB). אין GPU בענן, ולכן זמני התגובה בפרופיל החלש גבוהים בהרבה ממחשב אמיתי; סומכים על זמן חסימת ה-UI ועל מספר ה-widgets.

| פעולה | תגובה רגיל/חלש | תוכן רגיל/חלש | חסימת UI מרבית רגיל/חלש | widgets שנבנו |
|---|---|---|---|---|
| פתיחת בראשית מהספרייה | 114 / 2919 | 585 / 4504 | 71 / 381 | 16,780-19,504 |
| פתיחת ברכות מהספרייה | 110 / 2492 | 426 / 3181 | 58 / 525 | - |
| הגדלת גופן | 90 / 2111 | 90 / 2111 | 29 / 167 | 2,907-4,178 |
| הסתרת ניקוד | 89 / 2384 | 89 / 2384 | 35 / 99 | 2,857-2,872 |

## בדיקת הכלי (חוב מ-notes/btn.md)
לולאה עסוקה של 100 ms בפעולת "הגדל את גודל הטקסט" (מקומית בלבד): התגובה עלתה מ-90 ל-185 ms וחסימת ה-UI מ-29 ל-104 ms; בפעולת הביקורת (ניקוד) אין שינוי (89→95, 35→36). הכלי מראה את התוספת רק בפעולה שבה היא נמצאת.

## מה נמצא
- **הכיוון למחזור הבא:** אחרי שהטקסט כבר מוצג, פתיחת ספר בונה את הקורא עוד 3-6 פעמים, כי מצב הספר מתעדכן 11 פעמים ברצף (שמות הקודש, טווחי תוכן, מפרשים מוצגים, קטגוריות, קישורים, טעינת מפרשים ועוד). כל שורה גלויה נבנית כ-4.7 פעמים (179 בניות ל-38 שורות). העלות אחרי הפריים הראשון של התוכן: 35-86 ms במחשב רגיל, 33-206 ms בחלש, בפריימים של 70-103 ms — מעל תקציב 50 ms. לא תוקן כאן: הקוד שמייצר את העדכונים נמצא ב-text_book_bloc.dart שיש עליו 5 PR פתוחים, ודילוג על שורות שלא השתנו דורש תכנון שלא ישאיר פעולות ישנות בשורה.
- **נדחה:** סנכרון השורות לתוספים (ניקוי HTML וגיבוב לכל שורה) עולה פחות ממילישנייה לפעולה.

## איך משחזרים
```
git fetch origin perf/action-probe-btn wip/fix-btn-reader prbody/btn-reader-fix
git worktree add ../wt upstream/dev && cd ../wt
git checkout origin/perf/action-probe-btn -- tool/perf_probe integration_test && git reset -q
git show origin/prbody/btn-reader-fix:scenario-reader_test.dart > integration_test/action_probe/reader_test.dart
git show origin/prbody/btn-reader-fix:probe-local.diff | patch integration_test/support/action_probe.dart   # builds by type, frame build ms, pass log
git show origin/prbody/btn-reader-fix:local-instrumentation.diff | git apply   # needed by the probe diff; NEVER commit
tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/reader_test.dart --cpu normal --runs 2 --warm 2 --out X.tsv
rm build/linux/x64/profile/action_probe.stamp   # after editing untracked probe files: the stamp ignores them
tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/reader_test.dart --cpu weak --runs 2 --warm 2 --out W.tsv --no-build
```

Refs #1692

## בדיקות
לא שונה קוד באפליקציה; אין בדיקות להריץ. הנתונים הגולמיים ב-raw/ (base-normal.tsv, X.tsv, Y.tsv, W.tsv).

<!-- SUITE -->
