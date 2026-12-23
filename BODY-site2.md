## מה חסר היום

אין דרך לדווח מהתוכנה על **קישור חסר**: מקום בטקסט שהיה צריך להיות בו קישור, ואין. #7372 מבקש את זה (וגם דיווח מאוחד מ-23.12 על אותו דבר). palmoni5 אישר שם PR לאתר (23.12).

הסוגים הקיימים לא מתאימים לזה:
- `link_target` דורש קישור קיים: ספר יעד, שורות יעד וסוג קישור הם חובה.
- `text_correction` מספר מספריא נשלח לספריא ולא לאוצריא.

## השינוי (על גבי ה-PR של `link_problem`)

ערך רביעי ל-`link_problem`: `"missing_link"`. גם זה לא סוג דיווח חדש. לכן הדיווח נשלח לצוות אוצריא בלבד, גם בספר מספריא, נשמר ב-`email_only`, ולא מגיע לשירות הבדיקה, למפרסם או לרשימת המתנדבים, כמו כל `link_target`.

אין כאן קישור קיים, ולכן ל-`link_context` יש רשימת מפתחות סגורה משלו (`version: 1`):

| שדה | |
|---|---|
| `line_index_base: 1`, `sourceBook`, `sourceLines` | חובה, בדיוק כמו בדיווח על קישור קיים (כולל ההתאמה ל-`location`) |
| `sourceReference`, `sourceText`, `readerReference` | רשות, כמו היום |
| `selectedText` | חובה: הטקסט שהמשתמש סימן, לא ריק, עד 20,000 |
| `selection` | רשות: `start`/`end` של הסימון בטקסט המוצג (`visible_text_with_notes`, UTF-16) |

- אסור לשלוח שדה של יעד או של קישור (`targetBook`, `connectionType`, `anchor`...). שדה כזה, או שדה חובה שחסר → `400 invalid_missing_link_context`. גם ההפך נחסם: הקשר של קישור חסר עם סוג אחר → `400 invalid_link_context`.
- היעד המוצע רשות. כשאין יעד, במייל כתוב "לא צוין".
- המייל: הכותרת "דיווח על קישור: קישור חסר", ובגוף ספר המקור, המיקום, השורות, **הטקסט המסומן**, היעד המוצע וההסבר. אין בו שורות של "יעד נוכחי". הכל עובר escaping.
- מסך הניהול: "דיווח על קישור: קישור חסר".
- התשובה, החתימה, ניסיון חוזר ו-409: כמו בשאר סוגי `link_problem` (`link_problem_supported: true`).
- חוזה: §2.6.1 ב-`docs/text-corrections/CONTRACT.md`. שני מקרים חדשים ב-`fixtures/link_problem_reports_schema2.json`: עם יעד ובלי יעד. המקרים הקודמים בקובץ לא השתנו.

אין הגדרה חדשה. החלק של התוכנה (פריט "קישור חסר כאן" בתפריט "דווח על שגיאה") יבוא ב-PR נפרד בתוכנה אחרי המיזוג.

## מסך הניהול
מ-`next build` + `next start` אמיתי, עם MongoDB מקומי ונתונים מומצאים. דף דיווח קישור חסר: בכותרת "דיווח על קישור: קישור חסר" (ב-master דיווח כזה לא נקלט בכלל).
![אחרי — קישור חסר](https://raw.githubusercontent.com/dudua99/otzaria/421fd97c8898fc2a3397c36627e7d2cedf16a6b5/after_missing_link.png)

## בדיקות

- חדשות: `src/lib/corrections/link-missing.test.mjs` (6), `link-missing.int.test.mjs` (3, עם MongoDB אמיתי), ואחת ב-`src/app/library/corrections/[id]/page.test.jsx`. על גבי ה-PR הקודם כולן נכשלות לפני התיקון (9 node, 1 vitest), וגם בדיקת הדוגמאות המשותפות.
- `npm test` מלא עם שני ה-PRs: 4,492 עברו, 1 דולג; vitest 5,501 עברו. 0 נכשלו (master: 4,464 / 5,498).
- `eslint` על הקבצים ששונו: נקי. `tsc --noEmit`: נקי.
- הרצה אמיתית של `POST /api/reportingerrors` (`next dev` + mongod מקומי, נתונים מומצאים), קישור חסר בספר שמקורו `sefaria`:

| בקשה | master | עם התיקון |
|---|---|---|
| `missing_link` | 400 `proposed_target_required` | 200 + `link_problem_supported` |
| אותו דיווח שוב | 400 | 200 + `idempotent_replay` |

הרשומה שנשמרה: `reportKind: link_target`, `linkProblem: missing_link`, `proposedTarget: null`, `sourceFolder: sefaria`, `state: email_only`, `dispatch` כבוי.

Refs Otzaria/otzaria#7372
