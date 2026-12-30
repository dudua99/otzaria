## מה ביקשו

המתחזק ב-Otzaria/otzaria#8507: דיווח על קישור של ספריא צריך להגיע לספריא, באפליקציה ובאתר. היום `getEmailRecipients` שולח כל `link_target` לאוצריא בלבד.

## השינוי

- `src/lib/corrections/link-target.js`: פונקציה אחת מכריעה, `linkBelongsToSefaria(payload)`. קישור שייך לספריא רק אם:
  - סוג הבעיה אינו `missing_link`;
  - שני הספרים ב-namespace `o` (לא ספר אישי ולא ספרייה מצורפת, גם אם שמה מכיל sefaria);
  - `source_folder` (מקור הטקסט של ספר המקור) ו-`link_context.targetBook.sourceFolder` (שדה חדש) מכילים `sefaria`;
  - `connectionType` הוא אחד מהסוגים שרק הייצוא של ספריא כותב: `EIN_MISHPAT`, `MESORAT_HASHAS`, `QUOTATION`, `MISHNAH_IN_TALMUD`, `SUPER_COMMENTARY`, `SIFREI_MITZVOT`, `ESSAY`, `ALLUSION`, `LITURGY`, `ELUCIDATION`, `EXPLICATION`, `LAW`, `SUMMARY`.

  כל השאר נשאר אצל אוצריא בלבד, כמו היום. הסוגים `LINKER`, `COMMENTARY`, `REFERENCE`, `RELATED`, `OTHER`, `TARGUM`, `MIDRASH`, `FOOTNOTES` נכתבים או משתנים גם במחולל של SeforimLibrary בין שני ספרי ספריא, ואין במסד דרך להבחין ביניהם. `SOURCE` הוא מראה של קישור הפוך שסוגו האמיתי לא ידוע. הפירוט וההוכחה מקוד המחולל: בגוף ה-PR של האפליקציה.
- האימות מקבל `targetBook.sourceFolder` (רשות, מחרוזת עד 200) וממשיך לקבל דיווחים בלעדיו. דיווח בלי השדה (לקוח ישן) נשאר אצל אוצריא. ה-digest של לקוחות ישנים לא משתנה: הם לא שולחים את השדה, והשרת מחשב על מה שהתקבל.
- `getEmailRecipients(sourceFolder, reportKind, payload)`: לקישור של ספריא – ספריא נמען ראשי ואוצריא בעותק תמיד, כי תיקוני הקישורים נאספים גם אצלנו (מאגר התיקונים המאושרים). `reachesOtzariaInbox` נשאר true לכל `link_target`.
- `report-email.js`: שני המקרים המיוחדים של `link_target` נשמרו: `sourceOnly` לעולם לא חל על דיווח קישור, ו-`sourceRecipients` לא נקרא בשבילו. רק `getEmailRecipients` מקבל עכשיו גם את ה-payload.
- המייל לספריא קריא להם, באותו סגנון של דיווחי טקסט לספריא: סוג הבעיה, מקור הקישור וקישור אליו ב-sefaria.org, יעד הקישור (מראה המקום של ספריא מהמסד) וקישור אליו, סוג הקישור, היעד המוצע אם יש, והסבר המדווח. בלי מזהי ספרים, מספרי שורות, היסטים, נתיבי קבצים ו-JSON. כתובת המדווח רק כמו בדיווחי טקסט לספריא (Reply-To והשורה בתחתית).
- `docs/text-corrections/CONTRACT.md` §2.6 מעודכן. בדוגמה המשותפת `link_problem_reports_schema2.json` נוסף מקרה `wrong_target_sefaria_link`; המקרים הקיימים לא השתנו בבייט, והקובץ זהה בבייט לקובץ באפליקציה.

## סדר המיזוג

**קודם האתר, ואחר כך האפליקציה.** האתר הזה מקבל דיווחים עם השדה ובלעדיו. אתר ישן דוחה `targetBook` עם מפתח לא מוכר (`invalid_link_book`).

## להחלטת המתחזקים

- ספריא בנמען ראשי ואוצריא בעותק, בלי תא שמע (שמקבל עותק בדיווחי טקסט של ספריא).
- העותק לאוצריא הוא אותו מייל, בלי ה-JSON המלא; ההקשר המלא שמור בדיווח ובמסך הניהול.

Refs Otzaria/otzaria#8507

## בדיקות

- `src/lib/corrections/link-route.test.mjs` (חדש, 34 בדיקות): טבלת מקרים – כל סוג × ספק של שני הספרים × namespace × סוג בעיה × לקוח ישן; אימות עם השדה ובלעדיו, שדה ארוך או לא מחרוזת נדחה, השדה על ספר המקור נדחה; תוכן המייל לספריא (קישורים, escaping ב-HTML, בלי נתונים פנימיים). נכשל על master (אין `linkBelongsToSefaria`, והמקרה החדש בדוגמה נדחה).
- `npm run test:node`: ענף 4,385 עוברות / 8 נכשלות, master 4,351 / 8. אותן 8 בדיוק בשניהם: בדיקות שזקוקות ל-MongoDB בזיכרון, שההורדה שלו חסומה בסביבה שלי.
- `npx vitest run`: ענף 5,212 עוברות + 1 נכשלת, master 5,213 עוברות; 541 מדולגות בשניהם; שלושה קבצי `.int` נכשלים בשניהם (אותה סיבת MongoDB). הכשל היחיד בענף הוא בדיקת תזמון ב-`TzuratLanding.test.jsx` (רכיב שלא נגעתי בו), שרצה בזמן שרצה גם סוויטה אחרת; לבדה היא עוברת בענף (4/4) וב-master.
- `npx eslint` על הקבצים ששיניתי: נקי.
