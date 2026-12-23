## מה חסר היום

בדיווח על קישור מהתוכנה (`report_kind: link_target`, #4614) השרת דורש תמיד יעד מוצע (`proposed_target` לא ריק). מי שרואה קישור מיותר, או קישור שגוי בלי לדעת לאן הוא צריך להוביל, לא יכול לדווח.

PR #8079 בתוכנה (Otzaria/otzaria, סעיף 3 של #7976) מוסיף בחלון הדיווח שלוש אפשרויות: "זה לא קישור", "קישור לא נכון", "הגדרת היעד הנכון". Y-PLONI עיכב אותו עד שיהיה PR מתאים בשרת. זה ה-PR הזה.

## השינוי

שדה רשות חדש בדיווח `link_target`: `link_problem`. זה לא סוג דיווח חדש. כך כל מה שכבר קיים ל-`link_target` נשאר בתוקף גם לסוגים החדשים: ניתוב לאוצריא בלבד (גם בספר מספריא), מצב `email_only`, האירוע `link_target_review`, ההחרגה משירות הבדיקה, מהמפרסם ומרשימת המתנדבים, והחסימה של פעולות תיקון טקסט.

| ערך | משמעות | יעד מוצע |
|---|---|---|
| חסר / `"target"` | כמו היום: קישור קיים + יעד מדויק | חובה |
| `"not_a_link"` | זה לא קישור, צריך להסיר אותו | רשות |
| `"wrong_target"` | הקישור לא נכון | רשות |

- **תוכנה ישנה לא מושפעת:** דיווח בלי השדה מקבל בדיוק אותה חתימה (`content_digest`), אותה רשומה שמורה (בלי שדה חדש) ואותה תשובה. הבדיקה משווה את התשובה כולה ואת הדוגמה המשותפת הקיימת.
- **חתימה:** `link_problem` נכנס לחתימה רק כשהוא לא `"target"`. אז `proposed_target` הוא המחרוזת שנשלחה, או `null`.
- **אישור לתוכנה:** בתשובה לדיווח כזה יש `link_problem_supported: true`. התוכנה תסמן דיווח כזה כנשלח רק עם הדגל הזה. שרת ישן דוחה אותו (בדקתי מול master: `proposed_target_required` או `digest_mismatch`), כך שהוא אף פעם לא "נקלט" בשקט בלי הסוג.
- **ניסיון חוזר:** אותו מזהה ואותו תוכן → 200 עם `idempotent_replay`. אותו מזהה עם סוג אחר → 409, גם מול רשומה ישנה בלי השדה.
- **ולידציה:** רשימה סגורה של ערכים, בלי נרמול (`"NOT_A_LINK"`, רווח או טיפוס אחר → `400 invalid_link_problem`). יעד שאינו מחרוזת → `400 invalid_proposed_target`. מעל 2,000 תווים → 413. השדה אסור בסוגי דיווח אחרים.
- **המייל:** לדיווח בלי השדה המייל זהה לגמרי. לסוגים החדשים נוספת השורה "סוג הבעיה" בעברית, והכותרת "דיווח על קישור: …". כשאין יעד כתוב "לא צוין". הכל עובר escaping כמו היום.
- **מסך הניהול:** בכותרת של דיווח קישור היה כתוב "דיווח חופשי". עכשיו כתוב "דיווח על קישור: <סוג הבעיה>", בדף הדיווח וברשימה.
- **חוזה:** סעיף חדש §2.6.1 ותוספת ל-§4.2 ב-`docs/text-corrections/CONTRACT.md`. דוגמאות מחייבות חדשות ב-`docs/text-corrections/fixtures/link_problem_reports_schema2.json` (גוף, `digestInput`, `canonical`, `sha256`). הקובץ יועתק בייט-לבייט לחבילת החוזה בתוכנה.

אין הגדרה חדשה.

## מסך הניהול
מ-`next build` + `next start` אמיתי, עם MongoDB מקומי ונתונים מומצאים (ספר "ספר המקור" מהדוגמה המשותפת), משתמש מנהל לבדיקה. דף הדיווח `/library/corrections/<id>`.

**לפני (master), דיווח ישן על יעד קישור:** בכותרת כתוב "דיווח חופשי".
![לפני](https://raw.githubusercontent.com/dudua99/otzaria/421fd97c8898fc2a3397c36627e7d2cedf16a6b5/before_old_target.png)

**אחרי, אותו דיווח ישן:** "דיווח על קישור: הצעת יעד מדויק לקישור".
![אחרי — דיווח ישן](https://raw.githubusercontent.com/dudua99/otzaria/421fd97c8898fc2a3397c36627e7d2cedf16a6b5/after_old_target.png)

**אחרי, "זה לא קישור":**
![אחרי — זה לא קישור](https://raw.githubusercontent.com/dudua99/otzaria/421fd97c8898fc2a3397c36627e7d2cedf16a6b5/after_not_a_link.png)

## בדיקות

- חדשות: `src/lib/corrections/link-problem.test.mjs` (12), `link-problem.int.test.mjs` (7, עם MongoDB אמיתי), ושתיים ב-`src/app/library/corrections/[id]/page.test.jsx`. על master נכשלות 15 בדיקות node ושתי בדיקות vitest. ארבע הבדיקות שעוברות גם על master הן בדיקות תאימות: דיווח ישן, ויעד שעדיין חובה ב-`"target"`.
- `npm test` מלא (node:test + vitest, MongoDB אמיתי עם `REQUIRE_MONGODB_TESTS=1`):
  - master: 4,464 עברו, 1 דולג; vitest 5,498 עברו.
  - עם שני ה-PRs: 4,492 עברו, 1 דולג; vitest 5,501 עברו. 0 נכשלו.
- `eslint` על הקבצים ששונו: נקי. `tsc --noEmit`: נקי. `check:admin-tokens`: 0.
- הרצה אמיתית של `POST /api/reportingerrors` (`next dev` + mongod מקומי, נתונים מומצאים):

| בקשה | master | עם התיקון |
|---|---|---|
| דיווח ישן (הדוגמה הקיימת) | 200 | 200, אותה תשובה בדיוק |
| `not_a_link` בלי יעד | 400 `proposed_target_required` | 200 + `link_problem_supported` |
| `wrong_target` בלי יעד | 400 `proposed_target_required` | 200 + `link_problem_supported` |
| `wrong_target` עם יעד | 400 `digest_mismatch` | 200 + `link_problem_supported` |
| ערך לא מוכר | 400 | 400 `invalid_link_problem` |

ברשומות שנשמרו: `linkProblem` רק לסוגים החדשים, `proposedTarget: null` כשאין יעד, `state: email_only`, `dispatch` כבוי.

Refs Otzaria/otzaria#7976
