# #2832 [דיווח מהתוכנה] חמורה פתאום טוען שאין תוצאות
filed: 2026-10-20 by OtzariaBot | labels: bug,search,from-app,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

פתאום טען שאין תוצאות אחרי שכן הביא זה נעלם לאחר גלילה לתחתית התוצאות
ואחרי זה כן עובד 
מצורפות תמונות ההמחשה

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99800 |
| מערכת הפעלה | windows "Windows 10 Home" 10.0 (Build 26200) (x64) |
| מקור | ידני |

### צילומי מסך

[image]

[image]

[image]

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/fa562a18-8788-4fe0-b991-362fc6191560)

<!-- app-report: fa562a18-8788-4fe0-b991-362fc6191560 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**Y-PLONI** 2026-11-03T14:10:
**אבחון:** נבדק `5fecad2` ונקראו שלושת הצילומים. זהו חיפוש חכם: מופיעים 30/450 תוצאות, ובצילום האפס סינון פעיל. בקוד הנוכחי עמוד ריק בסוף משאיר את התוצאות הקיימות; אולם `sessionRestarted` או שינוי `executedMode` [מפעילים חיפוש מחדש](https://github.com/Otzaria/otzaria/blob/5fecad2df9869a03319346d4ff2134256a0e40d9/lib/semantic_search/bloc/semantic_results_bloc.dart#L208-L252), וגם [צמצום בעץ](https://github.com/Otzaria/otzaria/blob/5fecad2df9869a03319346d4ff2134256a0e40d9/lib/tabs/models/semantic_search_tab.dart#L55-L58) מגיש חיפוש חדש. אלה מסלולי איפוס אפשריים; סיבת ההיעלמות בדיווח עדיין לא הוכחה.

**דרך פעולה:** לשחזר בגרסה עדכנית את אותה שאילתה והיקף, תחילה בגלילה בלבד ואז בשינוי סינון; לתעד בעת ההיעלמות `offset`, `facets`, `sessionRestarted` ו־`executedMode`, כדי להבחין בין סיום עימוד להרצה חדשה.

**אימות:** קיימת בדיקה שעמוד ריק משאיר תוצאות. יש להריץ אותה ולבדוק גם פקיעת סשן לאחר כמה עמודים. לא הרצתי בדיקות — Flutter אינו מותקן; התקלה המקורית לא שוחזרה.

<!-- otzaria-issue-audit:2026-11-03:2832 -->

**palmoni5** 2026-11-16T19:34:
**עדכון אבחון — `dev@4855ef9`:** במסלול החיפוש החכם, [טעינת עמוד נוסף](https://github.com/Otzaria/otzaria/blob/4855ef92798866f5e967f7fe1a61fa97781f3b4d/lib/semantic_search/bloc/semantic_results_bloc.dart#L217-L278) מצרפת את העמוד לתוצאות הקיימות; עמוד ריק מסיים את הדפדוף ואינו מוחק אותן. לעומת זאת, `sessionRestarted` או שינוי `executedMode` מפעילים חיפוש מחדש, ושינוי סינון יכול לשנות את התוצאות הנראות.

לכן עצם קיומו של טיפול בעמוד ריק אינו מוכיח שהתסמין המדווח תוקן. לא נמצא שחזור שמכריע אם אירעה פקיעת סשן, החלפת מצב או שינוי סינון.

**מה חסר:** השאילתה, היקף הספרים והסינון הפעיל בעת המעבר לאפס; שחזור בגלילה בלבד לעומת גלילה עם שינוי סינון. באותו אירוע צריך לתעד `offset`, `facets`, `sessionRestarted` ו־`executedMode`. הבדיקה הנדרשת צריכה לוודא שהרשימה הקיימת נשמרת בסיום העימוד, ושחיפוש חדש בעקבות שינוי סשן מסומן ומסתיים כראוי.

נשאר פתוח. נקראו הקוד והבדיקה הקיימת לעמוד ריק, ללא הרצת Flutter בסבב זה.

<!-- otzaria-search-triage:2026-11-16:2832 -->

**otzaria-bot** 2026-11-19T09:00:
**נשלח מייל למדווח**

נושא: שאלה על הדיווח — #2832

> שלום, ותודה על הדיווח!
> 1. מה חיפשת? (המילים שכתבת בחיפוש)
> 2. לפני שהופיעה ההודעה שאין תוצאות - רק גללת למטה, או שגם שינית משהו בסינון שבצד (למשל בחרת ספרים או קטגוריה)?
> 3. האם זה קרה שוב מאז?
> מספיק לכתוב תשובה קצרה. תודה רבה!

[הדוח המלא (למפתחים)](https://otzaria.org/library/admin/app-reports/fa562a18-8788-4fe0-b991-362fc6191560)

<!-- app-report-contact: fa562a18-8788-4fe0-b991-362fc6191560 -->

**otzaria-bot** 2026-11-19T09:04:
**תשובת המדווח במייל**

> איני זוכר את הפרטים. מאז המקרה הדבר לא חזר על עצמו שוב. אולי תיקיית הלוגים תוכל לעזור לכם בבדיקה. תודה רבה.

[הדוח המלא (למפתחים)](https://otzaria.org/library/admin/app-reports/fa562a18-8788-4fe0-b991-362fc6191560)

<!-- app-report-reply: fa562a18-8788-4fe0-b991-362fc6191560 -->

**yom-chadash** 2026-11-28T22:17:
### דיוק מהצילומים והעדכון המאוחר: השאילתה ידועה, אך רצף המעבר לאפס לא שוחזר

עברתי על שלושת הצילומים המקוריים ועל כל התגובות, כולל [התשובה שהאירוע לא חזר ושהפרטים נשכחו](https://github.com/Otzaria/otzaria/issues/2832#issuecomment-7004600419). אין צורך לבקש שוב את מילות השאילתה: בשלוש התמונות רואים **„לומר + לנכרי + לבשל + בשביל + אחר + התענית”**, בחיפוש חכם. בשתי תמונות מוצגות 30 ואחר כך 450 תוצאות; בתמונת האפס נראה „נקה סינון” ועץ מסונן באזור שולחן ערוך/מפרשים. צילומי מצב אינם מראים מה לחצו ביניהם, והם אינם מוכיחים שעמוד ריק בסוף הדפדוף מחק את הרשימה. גם זמני השעון בצילומים אינם לפי סדר הקבצים: באפס 22:46, ב־30 תוצאות 22:47 וב־450 תוצאות 22:49.

נבדק המסלול הנוכחי ב־`dev@5c075bf`:

- [בקשת עמוד נוסף](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/semantic_search/bloc/semantic_results_bloc.dart#L215-L270) מצרפת את התוצאות לקיימות. עמוד ריק מסיים את הדפדוף באמצעות `morePages=false`; הוא אינו מאפס את `items`.
- אותו מסלול מגיש חיפוש מחדש אם `sessionRestarted` חזר או אם `executedMode` השתנה. [הגשה חדשה יוצרת state טעינה ורשימה חדשה](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/semantic_search/bloc/semantic_results_bloc.dart#L122-L143), ולכן יש להבחין בינה לבין צירוף עמוד. [שינוי הסינון בעץ](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/tabs/models/semantic_search_tab.dart#L83-L92) מגיש גם הוא חיפוש חדש.
- [כשל סמנטי שדווח דרך fallbackKind](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/semantic_search/bloc/semantic_results_bloc.dart#L188-L207) מסומן ככשל כאשר אין תוצאות, ולא כאפס תוצאות תקין. זהו תנאי נוכחי חשוב, אך אינו מוכיח מה קרה בבנייה הישנה.

נקראו הבדיקות הקיימות ל[עמוד ריק המשאיר את הרשימה](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/test/semantic_search/semantic_results_bloc_test.dart#L795-L814), ל[פקיעת סשן ולשינוי מצב](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/test/semantic_search/semantic_results_bloc_test.dart#L122-L201) ול[כשל סמנטי ריק](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/test/semantic_search/semantic_results_bloc_test.dart#L31-L53). הן מבודדות את חוזה ה־BLoC באמצעות מקור בדיקה; לא הורצו כאן ולא משחזרות את המודל, האינדקס או רצף הפעולות של המדווח. לא נמצא PR שמוכיח תיקון של האירוע המסוים.

**מה נכון לעשות:** לשמור את השאילתה המזוהה כקלט לבדיקת המשך, ולא להציג אותה כחסר. אם האירוע חוזר, דרושים רק רצף הפעולות והיקף/מסנן מדויקים באותה בנייה. באותו מעבר יש לתעד `searchId/generation`, `offset`, `facets`, סיבת הגשה חדשה, `sessionRestarted`, `executedMode`, `fallbackKind` ומספר הפריטים לפני ואחרי התשובה. כך אפשר להכריע אם זה סיום דפדוף, סינון מחדש, שינוי סשן או כשל, ולתקן את הענף שנמצא. אין בסיס כרגע למחיקת אינדקס או לביטול הסינון.

**רגרסיה:** 30→עמודים נוספים→עמוד ריק משאירים את כל הרשימה; חיפוש מחדש בעקבות סשן או מסנן מובחן מן הרשימה הישנה ומסתיים עם הודעה מתאימה; תשובה מאוחרת של generation קודם אינה מחליפה חיפוש חדש. אין כאן שחזור Windows, אירוע חוזר או הוכחה שהתקלה ההיסטורית נפתרה.

<!-- otzaria-issue-audit:2026-11-28:2832 -->

