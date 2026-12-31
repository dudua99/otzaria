NOT READY
ALREADY FIXED: adbb34f82 (palmoni5, 18.12, ישירות ל-dev, בלי PR) — בתנאי שאצל המדווח מחובר סנכרון Google. NEEDS REPORT: googleCalendarEnabled, ה-JSON של האירוע ב-key-calendar-events, ה-commit של הבנייה.
מה הוכח:
- ב-0.9.98.3+809 (התג, לא מכיל את adbb34f82): סנכרון Google מבקש singleEvents=true, וכל מופע של סדרה שהועלתה מאוצריא נושא את otzaria_event_id של האב. ה-merger (_GoogleEventsMerger.mergePage) מתאים כל מופע לאירוע המקומי ודורס בו baseGregorianDate/googleEventId. המופע האחרון בחלון (עכשיו+365 יום) מנצח.
- בדיקה אמיתית על התג (Flutter 3.47.7): אירוע שבועי שבסיסו 17.12.2026 -> אחרי סנכרון אחד הבסיס 30.12.2027. המופע של היום וכל החזרות עד שנה קדימה נעלמים. זה בדיוק התיאור ב-#8670. הסנכרון רץ כשלוח השנה נפתח (calendar_cubit בתג, שורה 276), למשל אחרי לחיצה על ההתראה.
- על dev 0cb9cc1b4 אותה בדיקה עוברת: מופע של סדרה מקומית רק מסמן את הסדרה לטעינה (seriesToLoad), והאב נטען בנפרד. בדיקה נוספת: אירוע שכבר נפגע ב-0.9.98.3 (בסיס במופע האחרון, googleEventId של מופע) חוזר בסנכרון הראשון ב-dev לתאריך האב ול-googleEventId של הסדרה. כלומר, אחרי עדכון גרסה הנזק מתוקן מעצמו, כל עוד הסדרה קיימת ב-Google.
- ב-dev יש כבר בדיקה של המתחזקים לאותו מקרה: calendar_google_sync_test.dart "expanded instances do not overwrite an uploaded local series" (נוספה ב-adbb34f82).
- כל שאר המסלולים נבדקו (טבלה ב-BODY.md): רק CalendarAlertsOwner כותב את key-calendar-events. מופע שני ב-Windows יוצא ב-runner (mutex) לפני המנוע. הלחיצה על ההתראה ריקה (onDidReceiveNotificationResponse). אין ניקוי של אירועים שעברו. בדיקה עם שני כותבים על אחסון אחד, כל פקודה והפעלה מחדש: אירוע חוזר ואירוע חד-פעמי ישן נשארים.
ראיות: wip/fix-cal8670 @ afe37c0c3 (test/tmp8670/repo_test.dart, owner_two_writers_test.dart). אלה בדיקות חקירה, לא ל-PR.
מה חסר כדי לסגור:
1. בדוח e4258139: האם googleCalendarEnabled=true. אם כן, אירוע בתוך key-calendar-events עם googleEventId מהצורה <series>_<YYYYMMDD> ו-baseGregorianDate בערך שנה קדימה = ההוכחה. אם כן: לסגור עם adbb34f82, ולהציע למדווח לעדכן גרסה ולסנכרן (האירוע חוזר מעצמו).
2. אם Google לא מחובר, או שהבנייה (dirty) כבר מכילה את adbb34f82: הסיבה אחרת, ואין לי הוכחה. לחפש ביומן "Settings.init with HiveCache" (מעבר ל-SharedPreferences, ואז ההגדרות נראות ריקות), "[Calendar] skipping corrupt saved event", "פקודת התראות ... נכשלה", ולצרף את ה-JSON של האירוע.
אין קוד לשנות ב-dev. בלי PR.
