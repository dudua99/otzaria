SUPERSEDED by libupd2 (coordinator 16.12: companions must be covered in the same PR; do NOT QA this result — QA prbody/libupd2-fix)
READY
libupd: פחות בקשות ל-GitHub בבדיקת "עדכן ספרייה". אין issue, הבקשה הגיעה מהמתחזק. הכול מול GitHub ישירות, בלי שרתי אוצריא ובלי הגדרה חדשה.
ענף: feat/library-update-fewer-requests-libupd @ 778046b94, שני קומיטים מעל upstream/dev c9c41a09b: בדיקה ותיקון.
כותרת ה-PR: עדכון ספרייה: פחות בקשות ל-GitHub בבדיקה — דילוג על רשימת ה-releases כשאין חדש, ומטמון מניפסטים
הממצא: discover() מוריד את כל מניפסטי הדלתא של כל ה-releases בכל בדיקה, ברצף, ושולף את /releases מה-API.
התיקון: הפניית releases/latest (HEAD, לא נספרת במכסה) קובעת אם הרשימה השמורה עדיין תקפה, בתנאי שהיא פחות מ-24 שעות ונשלפה לפחות שעה אחרי הפרסום. המניפסטים נשמרים במטמון לפי מפתח הנכס.
‼ ETag נבדק ונדחה. לפי המדידה ב-#3913, גם תשובת 304 אנונימית נספרת במכסה, ובגלל זה #3850 (ETag) נסגר. הנימוק כתוב ב-BODY.
מדידה, עם GitHub מדומה ו-discover האמיתי, בבדיקה חוזרת בלי release חדש עם 40 releases:
- לפני: 1 בקשת API ו-40 מניפסטים.
- אחרי: 0 בקשות API, 0 מניפסטים ו-HEAD אחד ל-github.com.
- עם 150 releases: לפני 2 בקשות API ו-150 מניפסטים. אחרי 0 ו-0.
לא מדדתי מול GitHub האמיתי: לסשן הזה אין גישה ל-api.github.com של Otzaria. מומלץ לספור M מקומית: curl 'https://api.github.com/repos/Otzaria/SeforimLibrary/releases?per_page=100' | jq '[.[].assets[]|select(.name|test("manifest.json$"))]|length'
בדיקות על test/library_update + test/app_scope + latest_release_redirect_test:
- בענף: 738 עברו, 4 דולגו, 4 נכשלו.
- ב-base: 729 עברו, 4 דולגו, 4 נכשלו.
- אותן 4 נכשלות בשני הצדדים (הרשאות תיקייה, הסביבה רצה כ-root). 9 הבדיקות החדשות עוברות. ב-base הבדיקה החדשה לא מתקמפלת.
analyze, format ו-ui_lint נקיים. merge-tree מול dev נקי, ואין קונפליקט חדש מול 100 ה-PRים הפתוחים. רק #6890 נוגע ב-app_scope_providers, ואין איתו קונפליקט.
לא שונה: הרכיבים הנלווים (קטלוג, מילון וביוגרפיות) עדיין שולחים 3 בקשות API בכל בדיקה. זה מוצע כהמשך, והפרטים ב-BODY תחת "להחלטת המתחזקים".
בדיקה מקומית מומלצת ב-Windows מאחורי NetFree: ללחוץ פעמיים על "עדכן ספרייה". בפעם השנייה צריכה לצאת רק בקשת HEAD ל-github.com/.../releases/latest, ולא לצאת אף מניפסט. אפשר לבדוק את זה בלוג של Fiddler/mitmproxy.
אין שינוי חזותי, ולכן אין צילומים.
