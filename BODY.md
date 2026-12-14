## מה השתנה

קובץ אחד: `test/tools/calendar/helpers/molad_helpers_test.dart`. אחת-עשרה בדיקות של `formatMoladAnnouncement` (נוסח הכרזת המולד) שהיו עותקים כמעט זהים — קריאה אחת ו-`expect` לטקסט המדויק, השונים רק בקלט ובפלט — אוחדו לטבלה אחת. מספר הבדיקות לא השתנה (30 לפני ואחרי), כל צמד קלט/פלט נשמר, ושמות הבדיקות נשארו כפי שהיו.

| # | קומיט | בדיקות (בקבוצה formatMoladAnnouncement) | הקוד הנבדק — מי משתמש בו היום | למה הן חוזרות | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1-11 | 54c1c7efe | hour 12 / hour 12:30 / hour 13 / hour 0 / hour 18 / hour 9 / hour 3, singular minute, singular chalak, non-zero minutes only, zero minutes with chalakim | `formatMoladAnnouncement` — נקרא מ-`lib/tools/calendar/helpers/molad_helpers.dart:202` (הודעת המולד בלוח השנה) | אחד-עשר עותקים של אותו מבנה, השונים רק בנתונים | אין — כולן נשארו, כשורות בטבלה | אוחדו לטבלת (שם, יום, שעות, דקות, חלקים, טקסט צפוי). ההצהרות `isNot(contains(...))` שהוסרו משלוש מהן נובעות מהשוויון המדויק לטקסט המלא. הבדיקות של צורת הרבים (דקות/חלקים) ושל השמטת אפסים נשארו כמו שהן |

הוכחה שהטבלה עדיין תופסת שבירה (מוטציה של שורה אחת ב-`molad_helpers.dart`, ואז הרצת הקובץ):
- 12 בצהריים → "אחר הצהריים": נכשלות שתי שורות הטבלה hour 12 ו-hour 12:30.
- יחיד/רבים בדקות (`' דקה'` → תמיד `' דקות'`): נכשלת שורת singular minute.
- יחיד/רבים בחלקים (`' חלק'` → תמיד `' חלקים'`): נכשלת שורת singular chalak.

## בדיקות
- `test/tools/calendar/helpers` (כל קבצי התיקייה): בסיס (upstream/dev) — 149 עברו, 0 נכשלו; ענף — 149 עברו, 0 נכשלו. בקובץ עצמו 30 בדיקות לפני ואחרי.
- כיסוי (`--coverage` על התיקייה): השורות המכוסות ב-`lib/tools/calendar/helpers/molad_helpers.dart` זהות לחלוטין בין הבסיס לענף (193 שורות DA).
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ — נקיים. השינוי בתיקיית `test/` בלבד; מיזוג מול upstream/dev נקי.

<!-- SUITE -->
