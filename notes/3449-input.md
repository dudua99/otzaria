# #3449 [דיווח מהתוכנה] טעות בביוגרפיות
filed: 2026-10-28 by OtzariaBot | labels: bug,from-app,platform:windows | assigned: abaye123,dudua99 | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

יש טעויות בביוגרפיות, צריך ליצור מנגנון דיווח.
בערך של רבי שלום נח ברזובסקי מופיע שיש לו תלמיד רבי צבי כץ, ראש ישיבת חזון נחום.
הוא עדיין חי, ולא אמור להיות עליו ערך, אך מופיע ערך, פתחתי את הערך עליו וזה על אחד מתלמידי הב"ח עם שם זהה.
צריך להגדיר החרגות, שלא כל פעם שתי שמות יתחברו לאיש אחד.
תודה רבה על הביוגרפיות המוצלחות כל כך!!!

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99802 |
| מערכת הפעלה | windows "Windows 11 Home" 10.0 (Build 26200) (x64) |
| מקור | ידני |

### צילומי מסך

[image]

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/3457c177-e882-4015-9980-8a9c997503a6)

<!-- app-report: 3457c177-e882-4015-9980-8a9c997503a6 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**palmoni5** 2026-10-28T11:47:
@Bshlomecha / @abaye123

**Y-PLONI** 2026-11-03T15:57:
**אבחון:** נבדקו `dev@5fecad2` ו[נתוני v0.3.1](https://github.com/Otzaria/toldot-gedolei-yisrael/releases/tag/v0.3.1). אומתה שגיאת נתונים: ב־`Q2909664`, התלמיד „הרב צבי כץ, ראש ישיבת חזון נחום” מפנה ל־`Q18121747`, תלמיד הב״ח. [התצוגה פותחת ישירות את `ref`](https://github.com/Otzaria/otzaria/blob/5fecad2df9869a03319346d4ff2134256a0e40d9/lib/tools/biographies/widgets/biography_card.dart#L325-L339). במחולל, התאמת שם מאפשרת תקופות סמוכות ללא בדיקת שנות חיים.

**דרך פעולה:** [מנגנון החרגות כבר קיים](https://github.com/Otzaria/toldot-gedolei-yisrael/blob/4a9b4d813738f1c7c65b00f80eb3598d0dca2eab/scripts/link_refs.py#L90-L123): להגדיר `null` למפתח `Q2909664|students|הרב צבי כץ, ראש ישיבת חזון נחום` ב־`data/review/ref-overrides.json`, להריץ מחדש ולפרסם חבילת נתונים מתוקנת. למניעת הישנות, להוסיף בדיקת סבירות כרונולוגית. בקשת הדיווח היא הרחבה נפרדת: כפתור בכרטיס המצרף מזהה וגרסת נתונים לטופס הקיים.

**אימות:** בדיקת נתונים ב־Python אישרה את ההפניה; היישום לא הורץ. לאחר התיקון יש לוודא שהשם נשאר ללא קישור ושבנייה חוזרת אינה משחזרת אותו.

<!-- otzaria-issue-audit:2026-11-03:3449 -->

**dudua99** 2026-11-21T17:32:
תיקון בנתוני הביוגרפיות: Otzaria/toldot-gedolei-yisrael#1. נוספה דריסה ידנית שמסירה את הקישור השגוי לאדם אחר בעל אותו שם. השינוי נוגע רק בערך הזה, ו-`validate.py` עובר בלי שגיאות. הבאנדל ייבנה מחדש בשחרור הבא של הנתונים.

**yom-chadash** 2026-11-28T22:39:
<!-- otzaria-issue-audit:2026-11-28:3449 -->
### אימות נוסף: קישור השם השגוי משוחזר במחולל; תיקון הנתונים עדיין ב־PR פתוח

הצילום והדיווח תואמים את [רשומת המקור של רבי שלום נח ברזובסקי](https://github.com/Otzaria/toldot-gedolei-yisrael/blob/4a9b4d813738f1c7c65b00f80eb3598d0dca2eab/data/entries/Q2909664.json#L143-L162): הטקסט ״הרב צבי כץ, ראש ישיבת חזון נחום״ נכון בשדה התלמידים, אך נוסף לו `ref=Q18121747`. [רשומת היעד](https://github.com/Otzaria/toldot-gedolei-yisrael/blob/4a9b4d813738f1c7c65b00f80eb3598d0dca2eab/data/entries/Q18121747.json#L55-L95) מתארת את יליד 1590 ותלמיד הב״ח. במקור הוויקיטקסט השמור, [שם התלמיד אינו קישור לאותו אדם](https://github.com/Otzaria/toldot-gedolei-yisrael/blob/4a9b4d813738f1c7c65b00f80eb3598d0dca2eab/data/raw/wikipedia/Q2909664.wikitext#L62-L67). הבעיה היא זיהוי האדם שאליו נוצר קישור, ולא עצם הופעת שם התלמיד בטקסט.

**מנגנון יצירת השגיאה אומת בהרצה:** הרצתי את `link_refs.main` המקורי על הרשומה האמיתית, עם רישום 5,633 האנשים ונתוני Wikidata השמורים באותו קומיט. [חילוץ השם](https://github.com/Otzaria/toldot-gedolei-yisrael/blob/4a9b4d813738f1c7c65b00f80eb3598d0dca2eab/scripts/link_refs.py#L50-L55) מסיר את התיאור אחרי הפסיק. אין התאמת Wikidata שמאשרת את הקשר; [מסלול הגיבוי לפי שם](https://github.com/Otzaria/toldot-gedolei-yisrael/blob/4a9b4d813738f1c7c65b00f80eb3598d0dca2eab/scripts/link_refs.py#L93-L123) מוצא מועמד יחיד, `Q18121747`. [בדיקת התקופות](https://github.com/Otzaria/toldot-gedolei-yisrael/blob/4a9b4d813738f1c7c65b00f80eb3598d0dca2eab/scripts/resolve.py#L45-L57) מאפשרת תקופות סמוכות, ולכן ״אחרוני זמננו״ ו״אחרונים״ עוברים אף שהאנשים בדוגמה אינם בני אותו דור. ההרצה משחזרת בדיוק את הרשומה עם הקישור השגוי.

גם גבול ההפצה נבדק: שתי הרשומות לאחר `app_bundle.compact` שוות לרשומות ב[חבילת v0.3.1](https://github.com/Otzaria/toldot-gedolei-yisrael/releases/tag/v0.3.1), שגיבוב ה־SHA256 שלה אומת. האריזה [משמרת את ref](https://github.com/Otzaria/toldot-gedolei-yisrael/blob/4a9b4d813738f1c7c65b00f80eb3598d0dca2eab/scripts/app_bundle.py#L41-L45), וב־`dev@5c075bf` [הכרטיס](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/tools/biographies/widgets/biography_card.dart#L372-L387) מוסר אותו אל [פתיחת הרשומה לפי מזהה](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/tools/biographies/biographies_screen.dart#L213-L215). האפליקציה אינה מבצעת כאן התאמת שמות נוספת. זהו מאגר הביוגרפיות הנפרד, ולא טבלת הספרים של v41.

**התיקון הנקודתי הקיים מתאים:** [PR הנתונים #1](https://github.com/Otzaria/toldot-gedolei-yisrael/pull/1) עדיין פתוח ולא ממוזג בעת הבדיקה. הפעלת הדריסה `Q2909664|students|הרב צבי כץ, ראש ישיבת חזון נחום: null` על המחולל המקורי מסירה רק את `ref`, שומרת את שם התלמיד ואת יתר הרשומה, ונשארת כך בהרצה שנייה ובאריזה. לכן יש להשלים את ה־PR ואת פרסום חבילת הנתונים; אין להסיר את שם התלמיד או להחליפו בזהות אחרת לא מאומתת. למניעת הישנות, התאמת שם ותקופה רחבה לבדה אינה ראיה מספקת לקשר בין אנשים: יש להתחשב בנתוני השנים ובהקשר כאשר הם קיימים, ולהשאיר מקרה לא מוכרע ללא קישור. הבקרה כאן מאמתת את הדריסה המסוימת, לא אלגוריתם כרונולוגי חדש לכל המאגר.

**בקשת כפתור הדיווח היא השלמת UI קטנה ונפרדת.** בכרטיס הנוכחי יש [פעולת העתקה](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/tools/biographies/widgets/biography_card.dart#L188-L194), ואין פעולת דיווח או callback כזה. אפשר להוסיף פתיחת טיוטה בטופס הדיווח הקיים עם מזהה הביוגרפיה, השדה, הטקסט, יעד `ref` וגרסת חבילת הביוגרפיות. [הטופס מאפשר יצירת Bloc מותאם](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/app_report/view/app_report_dialog.dart#L29-L42), אך התיאור הראשוני אינו פרמטר מובנה שלו; צריך לחבר את מילוי ההקשר באופן מפורש ולשמר אפשרות עריכה וביטול. לא נבדק כאן ניתוב שרת ייעודי למאגר הביוגרפיות, ואין להניח שהוא כבר קיים.

**רגרסיה וגבולות:** לשמור את שתי רשומות הדוגמה, להריץ קישור ואריזה פעמיים, לוודא שהשם נשאר טקסט ללא קישור ושקשרים תקינים אחרים לא נפגעו. בכפתור הדיווח לבדוק שהמזהה, גרסת הנתונים והקישור השגוי מגיעים לטיוטה הנכונה, ללא שליחה אוטומטית. הרצת Python השתמשה בקוד ובנתונים המקוריים, תוך הפניית קלט/פלט לתיקייה זמנית בלבד; לא הורצו GUI, Windows או עדכון הנתונים אצל המדווח. אין הכרזה שהתקלה נפתרה בגרסה שכבר הותקנה.

