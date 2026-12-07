# #5938 [דיווח מהתוכנה] לא מצליח להוריד ספרייה
filed: 2026-11-24 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: yom-chadash | milestone: 0.9.99
(collected locally 7.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

לוחץ במקום המתאים להורדת הספרייה ובפועל אחרי שלוחץ אישור לא יורד כלום החלון נשאר כאילו לא לחצתי

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26300) (x64) |
| מקור | ידני |

### צילומי מסך

![צילום מסך 1](https://otzaria.org/api/app-reports/images/4kwQwIPLuFbuyPrVaLJWSewbk7QheRh0)

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/52605ec0-d2df-447f-9458-da89e70b201e)

<!-- app-report: 52605ec0-d2df-447f-9458-da89e70b201e -->
<!-- app-labels: from-app, bug, platform:windows -->

## comments
### yom-chadash 2026-11-28T16:59
### בדיקה טכנית — `dev@48c441b8c`

**אבחון:** הצילום מציג את דיאלוג הגדרת הספרייה במצב הורדה, עם אישור פעיל. ב-HEAD לחיצה משגרת DownloadLibraryRequested וה-handler פולט Loading לפני פעולה אסינכרונית; כשל אמור להפוך ל-EmptyLibraryError. לכן אין בקוד הזה no-op מכוון במצב המצולם. נקודת UX ממשית: הודעת השגיאה נבנית בהמשך התוכן הנגלל, מתחת לאזור היעד, ואינה מוצגת ליד אישור; בצילום האזור הזה כבר מחוץ למסך. ייתכן שכשל מהיר נראה כאילו לא קרה דבר, אבל הצילום אינו מוכיח שזה גורם ההורדה.

**דרך טיפול:** לבדוק בדוח הקיים Library Download Error ואת רצף state: האם event התקבל, Loading נפלט, ומה חזר מגילוי release/בדיקת הרשאות/רשת. להעביר שגיאה לבלוק גלוי קבוע או לגלול/למקד אותה בעת מעבר לשגיאה, ולהראות חיווי עבודה גם בשלב גילוי הנכס. לשמר partial להמשך, כפי שה-handler עושה כבר. אם event לא מתקבל, לבדוק overlay/hit-test/מקלדת בנפרד; לא להתחיל מהנחה שהאינטרנט או SQLite אשמים.

**בדיקת רגרסיה / השלמת אימות:** דיאלוג נמוך כמו בצילום, כשל מיידי וכשל מתעכב, תגובת release לא תקינה, יעד ללא הרשאה, מקום חסר, לחיצה ו-Enter. בכל מקרה מתקבל חיווי גלוי והכפתור אינו מאפשר התחלה כפולה. לבדוק retry לאחר שגיאה בלי לבחור יעד מחדש.

**ראיות:**

- [4kwQwIPLuFbuyPrVaLJWSewbk7QheRh0](https://otzaria.org/api/app-reports/images/4kwQwIPLuFbuyPrVaLJWSewbk7QheRh0)
- [library_setup_dialog.dart#L465-L513](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/settings/dialogs/library_setup_dialog.dart#L465-L513)
- [library_setup_dialog.dart#L703-L725](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/settings/dialogs/library_setup_dialog.dart#L703-L725)
- [library_setup_dialog.dart#L925-L950](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/settings/dialogs/library_setup_dialog.dart#L925-L950)
- [empty_library_bloc.dart#L1370-L1406](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/empty_library/bloc/empty_library_bloc.dart#L1370-L1406)

**רמת ודאות ומגבלות:** גבוהה לגבי מסלול האירוע ומיקום השגיאה; סיבת אי-ההורדה אצל המשתמש עדיין לא ידועה. נבדקו צילום וקוד; הדוח הפרטי לא זמין, לא הורצה הורדה ולא נטען שחזור. השגיאה מחוץ למסך היא הסבר אפשרי לתחושת חוסר התגובה בלבד.

<!-- otzaria-issue-audit:2026-11-28:5938 -->

