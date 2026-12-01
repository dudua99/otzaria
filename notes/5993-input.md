# #5993 הצעת ייעול | חיפוש לפי שם ספר בבבילוגרפיה
filed: 2026-11-24 by OtzariaBot | labels: from-forum | assigned: Rivka-Or | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

נראה לי נצרך מאוד אפשרות להקליד שם ספר בחיפוש בבילוגרפיה ויופיעו מחברים עם כל הפרטים

---
https://otzaria.org/forum/post/49945

<!-- forum-labels: from-forum -->

## Comments
**Y-PLONI** 2026-11-24T18:03:
@Rivka-Or

**palmoni5** 2026-11-24T18:40:
כמדומה שיש על זה עוד דיווח פתוח

**mmichaelush** 2026-11-24T19:03:
> כמדומה שיש על זה עוד דיווח פתוח

https://github.com/Otzaria/otzaria/issues/5203

**Rivka-Or** 2026-11-26T21:04:
ממוש כבר, נכון?

**yom-chadash** 2026-11-28T16:53:
### אבחון קוד — כבר ממומש

נבדק מול `dev@48c441b`, לאחר קריאת הדיווח והתגובות.

**הממצא:** ב־HEAD הנוכחי החיפוש בביוגרפיות כבר בודק את כותרות bio.works בנוסף לשם המחבר וכינוייו. התאמת שם/כינוי מדורגת לפני התאמה לשם חיבור. קיימת גם בדיקה ייעודית 'שם ספר מוצא את מחברו' עם חובות הלבבות, ובדיקות דירוג, כמה חיבורים וגרשיים. לכן הבקשה העיקרית כבר ממומשת בקוד.

**דרך טיפול:** לא נדרשת הוספת מנגנון חיפוש נוסף. כדאי לאמת בגרסה המופצת חיפוש 'חובות הלבבות' ולבדוק שהחיבור המבוקש אכן מופיע ברשימת works של הביוגרפיה; חיבור חסר ברשימה הוא פער נתונים נפרד. הקישור מספר לקטלוג שנדון ב־#5203 אינו תנאי לעצם מציאת המחבר לפי שם החיבור.

**אימות ורגרסיה:** הרצת biographies_search_test.dart ובדיקת חיפוש במסך וב־API התוסף, ששניהם משתמשים באותה filter; התאמת שם/כינוי לפני חיבור, חיבורים מרובים וגרשיים. הבדיקות נקראו, לא הורצו בסביבת האפליקציה.

**ודאות ומגבלות:** גבוהה. זה אישור בקוד הנוכחי, לא אישור שכל רשומות הביוגרפיות כוללות את כל הספרים או שהגרסה שהותקנה אצל המדווח עדכנית.

**ראיות:**
- [biographies_repository.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/tools/biographies/repository/biographies_repository.dart#L154-L211)
- [biographies_search_test.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/test/tools/biographies_search_test.dart#L140-L189)
- [Issue #5203](https://github.com/Otzaria/otzaria/issues/5203)

<!-- otzaria-issue-audit:2026-11-28:5993 -->

