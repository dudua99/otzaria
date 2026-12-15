## מה השתנה

ב-`test/update/signature/release_verification_test.dart` הוסרה בדיקה כפולה אחת.

| # | קומיט | בדיקה | הקוד הנבדק | למה כפולה | בדיקה מקבילה | פעולה (+מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 5fe623478 | 'a deleted SHA256SUMS.asc cannot be used to skip verification' | ReleaseVerifier._download (release_verification.dart) | איטרציה אחת של הלולאה שעוברת על כל חמשת קבצי החתימה, כולל SHA256SUMS.asc, עם אותו קוד unsigned | אותו קובץ: 'every missing signing asset blocks the update' | הוסרה — כפילות. מוטציה: החזרת בייטים ריקים כש-SHA256SUMS.asc חסר — הבדיקה הנשארת נכשלת |

## בדיקות

הקובץ עובר על הענף (22 בדיקות). dart analyze/format נקיים. לא הורצה השוואת כיסוי lcov.

<!-- SUITE -->
