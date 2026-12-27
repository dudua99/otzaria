READY
QA בלתי תלוי (T1) של test/audit-ta9c @ f6809c450 (תוצאת היצרן prbody/ta9c-g-fix). לא נדרשו קומיטים חדשים.
כותרת הקטע: בדיקות מסדים מצורפים בכונן נייד: חיזוק שתי בדיקות לולאה שלא בדקו את רוב התרחישים
חיזוקים (2 שורות, 7 מוטציות, כולן חזרו; בכל אחת הבדיקה הישנה מ-dev עוברת והחדשה נכשלת):
- 8a29ae870 ‏(:680, 11 תרחישים): כל אחד מהתנאים slug, fingerprint, bookCount, capabilities, updateSource ב-attached_library_portability.dart:422-429 → true.
- f6809c450 ‏(:775, 4 תרחישים): נתיב יעד כפול (:415 → false), תיקייה שכבר ברשימה (:455 → false).
הסיבה נכונה: אחרי התרחיש הראשון המעבר E→F כבר נשמר כמעבר שהושלם, ולכן recordMove לא רשם מעבר ממתין, ו-preparePortablePaths חזר מיד (repository :141 בודק hasPending). freshPortability מאפס את ההגדרות ומחליף את AttachedLibraryPortability.instance, שה-repository קורא (:173). ה-expect(hasPending) החדש מגן מפני חזרה של הבעיה.
"אין בדיקה מקבילה" נכון: 7 קובצי הבדיקה שנוגעים בקוד, על הבסיס ועם המוטציות, עוברים 215/2.
ספירות: test/attached_libraries בבסיס 2eb9b4caa ‏485/13/0 = ענף 485/13/0. הקובץ לבדו 35/0/0. הקומיט הראשון לבדו ירוק.
כיסוי: 16261 = 16261 בהרצה חוזרת (0 שורות אבדו). attached_library_portability.dart ‏334 = 334.
analyze ו-format נקיים. רק test/ (קובץ אחד, ‎+26 −9). אין תגי issue בשורות שהוסרו. הענף מבוסס על upstream/dev 2eb9b4caa (ה-dev הנוכחי).
testaudit-openprs: הקובץ רשום שם בגלל #6385, שנסגר בלי מיזוג ב-20.12. אף אחד מ-68 ה-PR הפתוחים לא נוגע בקובץ או ב-lib שלו.
סעיף 8 של QA.md לא רלוונטי: זה שינוי בבדיקות בלבד.
