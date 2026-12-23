READY
שני PRs לאתר Otzaria/Otzaria_Website (base master 7579b459), שלב A ושלב B של notes/linkrep.md. התוכנה (שלבים C+D) = פריט נפרד 7372w.

## מה יש כאן
- `0001-0003-site1-*.patch` = PR 1 (שלב A): `link_problem` = target / not_a_link / wrong_target. גוף: `BODY-site1.md`. `Refs Otzaria/otzaria#7976`. זה ה-PR המתאים ל-#8079 שמחכה לו.
- `0004-0006-site2-*.patch` = PR 2 (שלב B), **על גבי PR 1**: `link_problem = missing_link`. גוף: `BODY-site2.md`. `Refs Otzaria/otzaria#7372`.
- החלה: `git checkout -b feat/link-problem-7976 master && git am 0001* 0002* 0003*`, ואחר כך `git checkout -b feat/missing-link-7372 && git am 0004* 0005* 0006*`. נבדק: `git am` של כל 6 הקבצים על master 7579b459 נותן בדיוק את העץ שנבדק.
- כל patch בסדרה: קודם בדיקות שנכשלות, אחר כך הקוד, אחר כך החוזה. מחבר: dudua99, בלי ייחוס ל-AI.
- WIP: wip/7976s (e2c37be5d) בפורק.

## החלטות עיצוב (לפי notes/linkrep.md)
- הרחבה של `link_target` ולא סוג חדש. כך כל ההחרגות הקיימות (email_only, אוצריא בלבד, לא לשירות הבדיקה / מפרסם / מתנדבים, חסימת פעולות טקסט לפי סוג) חלות אוטומטית גם על הסוגים החדשים. לא מצאתי סיבה בקוד לסוג נפרד.
- דיווח בלי השדה = בייט-לבייט כמו היום: חתימה (נבדק מול הדוגמה המשותפת הקיימת), רשומה (אין שדה `linkProblem`), תשובה (deepEqual על כל התשובה).
- דגל `link_problem_supported: true` רק לסוג שאינו target, כדי שהתשובה לדיווח ישן לא תשתנה. שרת ישן דוחה כל סוג חדש ב-400 (נמדד על master), ולכן אין "נקלט בשקט".
- `missing_link`: `link_context` עם רשימת מפתחות סגורה משלו: sourceBook, sourceLines, selectedText חובה; selection רשות; אף שדה יעד.
- דוגמאות משותפות חדשות: `docs/text-corrections/fixtures/link_problem_reports_schema2.json` (5 מקרים). את ה-sha256 וה-canonical בדקתי גם ב-Python, בנפרד מהקוד. בשלב C צריך להעתיק את הקובץ בייט-לבייט ל-`packages/otzaria_report_contract/test/fixtures/` ולהוסיף ל-Dart את אותו כלל חתימה (§4.2).

## בדיקות (פירוט ב-BODY)
- בדיקות חדשות: A 19 node + 2 vitest, B 9 node + 1 vitest. כולן נכשלות לפני התיקון, חוץ מ-4 בדיקות תאימות של A שעוברות בכוונה גם על master.
- npm test מלא עם MongoDB אמיתי (mongod 8.0.23 מ-conda-forge, `REQUIRE_MONGODB_TESTS=1`): master 4464+1 skip / vitest 5498; אחרי 4492+1 skip / vitest 5501; 0 כשלונות. גם A לבדו (581a1143): כל בדיקות src/lib + corrections ירוקות.
- eslint על הקבצים ששונו נקי; `tsc --noEmit` נקי; `next build` EXIT 0; `check:admin-tokens` 0.
- הרצה חיה של `POST /api/reportingerrors` (next dev + mongod, נתונים מומצאים): דיווח ישן, 3 סוגים חדשים, ערך פסול, אותו דיווח פעמיים. הטבלה ב-BODY: master מול התיקון.
- לא נבדק: שליחת SMTP אמיתית (המייל נבדק ברינדור טקסט/HTML ובטרנספורט מדומה בבדיקות האינטגרציה); `npm run build` המלא (check:plugin-validator/copy:tesseract/check:perf). הרצתי `next build` עצמו.

## להחלטת המתחזקים
- נוסח התוויות בעברית (`LINK_PROBLEM_LABELS` ב-link-target.js): "זה לא קישור (יש להסיר את הקישור)", "הקישור לא נכון", "קישור חסר", "הצעת יעד מדויק לקישור".
- סדר פריסה: האתר (PR 1, ואחריו PR 2) לפני שחרור תוכנה ששולחת את השדה. #8079 צריך עדכון (שלב C) כדי לשלוח את השדה המובנה במקום הטקסט הקבוע.
