# #4932 [דיווח מהתוכנה] תקלה בהורדת עדכון
filed: 2026-11-11 by OtzariaBot | labels: bug,from-app,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

מצ"ב צילום מסך

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 10 Home" 10.0 (Build 19045) (x64) |
| מקור | ידני |

### צילומי מסך

[image]

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/f7427750-0ff1-46c0-9c81-51715704a420)

<!-- app-report: f7427750-0ff1-46c0-9c81-51715704a420 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**yom-chadash** 2026-11-28T20:15:
### הצילום מציג פסילת כתובת; נמצא תיקון קיים לסיווג שגוי של כשל DNS

ב[צילום המצורף](https://otzaria.org/api/app-reports/images/S9PzbQ3kRby0FCyNxT1TYaboFHYBhtG0) כתוב **״כתובת מקור העדכונים אינה מותרת״** בכרטיס המאגר הלא רשמי, עם מקור `github.com` וכפתור ״עדכן״. הנתיב המקומי שמתחת לכרטיס הוא קובץ המסד; אין בצילום הודעה שהנתיב הזה פסול או שהמסד פגום.

בדקתי את המסלול ב־`dev@48c441b8c`: [הודעת הכרטיס](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/attached_libraries/view/attached_library_update_view.dart#L188-L202) נובעת מ־`hostRejected`. [כפתור ״עדכן״ במצב שגיאה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/attached_libraries/view/attached_library_update_view.dart#L132-L149) מופיע כשנשמרה הצעת עדכון, ו[מסלול ההתקנה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/attached_libraries/repository/update/attached_library_update_service.dart#L342-L366) מוריד את חלקי העדכון ומשמר [שגיאה עם אותה הצעה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/attached_libraries/repository/update/attached_library_update_service.dart#L442-L460). לכן צריך לבדוק גם כתובת של חלק הורדה או הפניה, ולא להסיק מהתגית `github.com` שזו בהכרח הכתובת שבה נכשל החיבור: [כל יעד redirect נבדק בנפרד](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/attached_libraries/repository/update/attached_update_fetcher.dart#L385-L416).

**ממצא מוכח בקוד, שכבר תוקן:** [לפני PR #5309](https://github.com/Otzaria/otzaria/blob/f329eab9fe0fc5fb3217a966146d6745a1553d16/lib/attached_libraries/repository/update/attached_update_host_policy.dart#L93-L122), `SocketException`, timeout או תשובת DNS ריקה הומרו ל־`AttachedUpdateHostRejected`. כשל רשת רגיל קיבל אפוא אותה הודעה כמו כתובת אסורה. [PR #5309](https://github.com/Otzaria/otzaria/pull/5309) מוזג ב־17.11, אחרי הדיווח מ־11.11, וקיים ב־HEAD: [המדיניות](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/attached_libraries/repository/update/attached_update_host_policy.dart#L48-L115) משאירה את חריגות הרשת כסוג נפרד; [ה־fetcher](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/attached_libraries/repository/update/attached_update_fetcher.dart#L334-L377) ו[מיפוי השגיאה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/attached_libraries/repository/update/attached_library_update_service.dart#L1349-L1362) מציגים אותן ככשל התחברות.

הרצתי את **שני קובצי המדיניות המקוריים** בבידוד עם שבע בקרות: חריגת DNS, timeout ותשובה ריקה משנים סיווג מפסילת כתובת לשגיאת רשת; כתובת ציבורית נשארת מותרת, ואילו תשובה פרטית, HTTP וכתובת IP מפורשת נשארים חסומים. אלה קלטי DNS מוזרקים, לא תשובות שנאספו ממחשב המדווח. [בדיקות מסלול ה־fetcher הקיימות](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/test/attached_libraries/update/attached_update_dns_failure_test.dart#L43-L110) נקראו אך לא הורצו בסקירה הזאת.

**מה נכון לעשות:** לשמר את תיקון #5309 ואת ההבחנה בין כשל חיבור לבין פסילה אמיתית, ולוודא שהבדיקה החוזרת נעשית בבינארי שכולל אותו. אין בסיס לתיקון שמחריג באופן גורף את GitHub מבדיקות הכתובות. אם הכשל עדיין חוזר, המידע המינימלי להכרעה הוא גרסת האפליקציה וההודעה החדשה, כתובת היעד/ההפניה שנכשלה וסיבת `AttachedUpdateHostRejected` המדויקת או שורת `AttachedUpdates` של הכשל, אם נרשמה. כך אפשר להבדיל בין DNS שלא הצליח לבין DNS שהחזיר כתובת לא ציבורית, בלי לבקש את כל המסד.

**גבול ההוכחה:** הוכחו פגם הסיווג ההיסטורי ותיקונו בקוד, וגם נשמרו בקרות הפסילה. אין בדיווח URL מלא, תשובת DNS או לוג מהתחנה, ולכן עדיין לא הוכח שזה היה הגורם המדויק אצל המדווח. לא הורצה התקנת Windows או הורדת המאגר שלו, ואין כאן הכרזה שהבעיה האישית נפתרה.

<!-- otzaria-issue-audit:2026-11-28:4932 -->

