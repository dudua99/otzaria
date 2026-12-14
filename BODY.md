## מה נבדק
x

קובץ אחד: `test/tools/calendar/helpers/molad_helpers_test.dart` — איחוד 11 בדיקות חוזרות של `formatMoladAnnouncement` לטבלה (REFACTOR).

| # | קומיט | בדיקות | הקוד הנבדק — מי משתמש בו היום | למה כפולות | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1-11 | 54c1c7efe | molad_helpers_test.dart בקבוצה formatMoladAnnouncement: hour 12 / 12:30 / 13 / 0 / 18 / 9 / 3, singular minute, singular chalak, non-zero minutes only, non-zero chalakim only | `formatMoladAnnouncement` — lib/tools/calendar/helpers (מולד בלוח) | אחד-עשר עותקים זהים של קריאה ו-expect(text, '...') שונים רק בקלט ובפלט | זו בזו | טבלת (שם, יום, שעות, דקות, חלקים, צפוי); הצהרות isNot(contains) שהוסרו נגזרות משוויון מדויק. שתי בדיקות הרבים ו-'omits zero' נשארו |

## בדיקות
- `test/tools/calendar/helpers`: בסיס 149 עברו; ענף 149 עברו. הקובץ: 30 לפני ואחרי.
- כיסוי (lcov על הקובץ): אף שורה לא איבדה כיסוי. analyze/format נקיים; שינוי ב-test/ בלבד.

<!-- SUITE -->
