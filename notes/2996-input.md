# #2996 שיפור תגובתיות החיפוש בזמן אינדוקס ותקצוב זיכרון ההכנה
filed: 2026-10-21 by palmoni5 | labels:  | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

חיפוש בזמן אינדוקס עלול להמתין לקריאת ספר גדול תחת נעילת מקור משותפת. בנוסף, הכנת ספרים מתחילה לפני כניסה לתקציב הטקסט המוכן, ולכן כמה הכנות יכולות להגדיל את שיא הזיכרון מעבר לתקרה המתוכננת.

סבב זה מטפל בקריאות אינדוקס נפרדות ומוגבלות, הכנה במקטעים עם גלישה לדיסק, מטמונים ושחרור זיכרון, ביטול עקבי, דפדוף על תמונת אינדקס אחת והצגת מנות תוצאות כאשר החיפוש עדיין פעיל. בסיס המנוע כולל את שיפורי PR60 ו־PR61.

המימוש ילווה במדידות חוזרות על קורפוס אמיתי, כולל זמני קצה, בדיקות נכונות, QA ב־Rust וב־Flutter ובניית Windows Release. תוצאות המדידה והפשרות יפורטו ב־PRים המקושרים.

## Comments
**Y-PLONI** 2026-11-03T14:32:
**אבחון:** נבדק `5fecad2`, עם מנוע `7.0.1`. #3005, #3093 ו־[PR62 במנוע](https://github.com/Otzaria/otzaria_search_engine/pull/62) כבר מוזגו: בקוד יש חיבורי קריאה נפרדים לאינדוקס, שמירת תקציב לפני הכנה וגלישה לדיסק, וכן הצגת תוצאות במהלך החיפוש. נשארו פערי שילוב: [טעינת המשך](https://github.com/Otzaria/otzaria/blob/5fecad2df9869a03319346d4ff2134256a0e40d9/lib/search/bloc/search_bloc.dart#L1083-L1120) מצרפת עמוד לפי `offset` בלי לבדוק `searchSnapshot`, ו[מתאם החיפוש](https://github.com/Otzaria/otzaria/blob/5fecad2df9869a03319346d4ff2134256a0e40d9/lib/search/search_engine_gateway.dart#L499-L554) משמיט `cancelRequestId` בשלוש קריאות הדפדוף, אף שה־BLoC מספק אותו.

**דרך פעולה:** להשלים העברת מזהה הביטול ולמנוע צירוף עמוד מדור אינדקס אחר. לרכז כאן את יתרת העבודה והמדידות; תקציב מאגרי ההכנה אינו תקרת הזיכרון הכולל של התהליך.

**אימות:** לבדוק commit בין עמודים וביטול בזמן ״טען עוד״; למדוד זמן לתוצאה ראשונה, זמני קצה ושיא זיכרון בזמן אינדוקס רגיל וחסכוני בקורפוס אמיתי וב־Windows Release. אלה ממצאי סקירת קוד ובדיקות קיימות; לא הורצו כאן בדיקות או מדידות ביצועים.

<!-- otzaria-issue-audit:2026-11-03:2996 -->

**dudua99** 2026-11-18T12:53:
**עדכון אימות מול ענף `dev` (18.11.2026):** שני פערי האינטגרציה שתועדו בתגובה הקודמת כבר מטופלים בקוד העדכני, ולכן אין להמשיך להציג אותם כבאגים פתוחים ללא שחזור חדש.

1. ב-`lib/search/bloc/search_bloc.dart` שורות 1215–1307, `_onLoadMoreResults` שולח `cancelRequestId: _engineRequestId` וגם `expectedSnapshot: _searchSnapshot`. במקרה `SearchSnapshotChanged` הוא מבצע חיפוש חדש במקום לצרף עמוד מדור אינדקס שונה.
2. ב-`lib/search/search_repository.dart` שורות 132–139, `searchTexts` מאמת את ה-snapshot **לפני ואחרי** הרצת המנוע. ב-`lib/search/search_engine_gateway.dart` שורות 503–570, מזהה הביטול מועבר במסלולי exact/advanced/fuzzy.
3. במקטע `_onLoadMoreResults` יש גם בדיקת `requestId` לפני צירוף התוצאות; עמוד ריק מסיים את מצב הטעינה.

**מסקנה:** קריאת הקוד מאשרת שהפערים המסוימים של `searchSnapshot` והעברת `cancelRequestId` מהאבחון הקודם כבר אינם קיימים במסלולים הללו. עדיין אין כאן אישור למדידות ביצועים או לתקינות בכל תרחישי המרוץ. מומלץ להוסיף/להריץ בדיקת רגרסיה של שינוי אינדקס בזמן דפדוף, ביטול ״טען עוד״, ומדידות Windows Release עם קורפוס אמיתי. לא הורצו בדיקות Flutter בסקירה זו.

[הדפדוף בקוד](https://github.com/Otzaria/otzaria/blob/dev/lib/search/bloc/search_bloc.dart#L1215-L1315) · [בדיקות snapshot במאגר](https://github.com/Otzaria/otzaria/blob/dev/lib/search/search_repository.dart#L132-L139)

<!-- otzaria-issue-audit:2026-11-18:batch10:2996 -->

**dudua99** 2026-11-20T07:34:
**עדכון מצב מול `dev` (20.11):**

**בוצע:**
- קריאות אינדוקס נפרדות, שמירת תקציב לפני הכנה וגלישה לדיסק, והצגת תוצאות במהלך החיפוש — #3005, #3093 ו-PR62 במנוע.
- שני פערי השילוב מהאבחון מ-3.11 נסגרו: `_onLoadMoreResults` (`lib/search/bloc/search_bloc.dart`) שולח `cancelRequestId` ו-`expectedSnapshot` ומתחיל חיפוש חדש כשהאינדקס התחלף; `searchTexts` (`lib/search/search_repository.dart`) מאמת את ה-snapshot לפני ואחרי הרצת המנוע; מזהה הביטול מועבר בכל מסלולי exact/advanced/fuzzy (`search_engine_gateway.dart`). גם #4220 מוזג.

**נשאר (לפי תוכנית המשימה):**
- המדידות החוזרות על קורפוס אמיתי בבניית Windows Release, וסיכום הפשרות.

