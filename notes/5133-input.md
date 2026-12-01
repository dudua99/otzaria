# #5133 [דיווח מהתוכנה] מסך שחור אחר הדבקת תמונה שהומרה לטקסט
filed: 2026-11-15 by OtzariaBot | labels: bug,from-app,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

האם נין להדביק תמונה שהומרה לטקסט בהערות האישיות?

### שלבים לשחזור

הדבקתי בהערה תמונה שהומרה לטקסט

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26200) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/8914333d-ebe8-4475-bffd-645c8a6fa91f)

<!-- app-report: 8914333d-ebe8-4475-bffd-645c8a6fa91f -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**yom-chadash** 2026-11-28T19:50:
### טקסט שחולץ ב־OCR נתמך במסלול ההדבקה; סיבת המסך השחור עדיין צריכה בידוד

אם ההמרה כבר הפיקה **טקסט שניתן להעתיק**, הוא מיועד להידבק בהערה כמו טקסט רגיל. יש להבחין בינו לבין העתקת קובץ תמונה או תמונה ללוח: עורך ההערות אינו מבצע OCR בעצמו.

בדקתי את מסלול ההדבקה ב־`dev@48c441b8c` ובחבילת `flutter_quill` הנעולה לקומיט `88f594ee8`. [פעולת ״הדבק״ מעבירה ל־controller](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/personal_notes/widgets/personal_note_editor.dart#L346-L370). [ההגדרה מכבה הדבקת HTML/Markdown חיצונית](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/personal_notes/widgets/personal_note_editor.dart#L654-L664), ואינה מגדירה `onImagePaste`; [בחבילה עצמה קריאת תמונה חיצונית מותנית ב־callback הזה, ואחריה מגיע מסלול הטקסט הפשוט](https://github.com/Otzaria/flutter-quill/blob/88f594ee8378f403bf308ce57ca83920d2677f8f/lib/src/controller/quill_controller.dart#L589-L650). לכן עצם העובדה שמקור הטקסט היה תמונה אינה מצריכה מסלול תמונה חדש. אין עדיין ראיה לאיזה פורמט לוח הגיע הקלט המדווח.

שתי הגנות קיימות שחשוב להביא בחשבון:

- [#5152 מוזג ב־16 בנובמבר](https://github.com/Otzaria/otzaria/pull/5152) בעקבות תקיעות מהערות ענקיות. [ה־controller מגביל גדילה ל־50,000 יחידות אורך של Dart, כולל הטקסט שכבר נמצא בהערה ולאחר ניכוי הבחירה המוחלפת](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/personal_notes/widgets/personal_note_editor.dart#L666-L699). טקסט החורג מהתקרה נדחה עם הודעה; אין חיתוך שקט של ההערה. [בדיקות המקור מכסות הדבקה בתוך התקרה, חריגה והחלפת בחירה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/test/personal_notes/widgets/personal_note_editor_size_cap_test.dart#L82-L124).
- [השלמת הדבקה לאחר סגירת העורך נחסמת](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/personal_notes/widgets/personal_note_editor.dart#L675-L718), ויש [בדיקה ייעודית לדיאלוג ולעורך הפנימי](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/test/personal_notes/widgets/personal_note_editor_lifecycle_test.dart#L374-L428).

אלה מנגנונים מאומתים בקוד הנוכחי, ולא שחזור של ההשחרה: לא נמסרו אורך הטקסט, יישום ה־OCR או פלט ההמרה, ואין כאן קריאת דוח פרטי או הרצת Windows. בדיקות המקור נקראו ולא הורצו בסבב זה. בחיפוש לפי #5133 וברשימת ה־PRים הפתוחים לא נמצא תיקון שמוכיח שהאירוע הזה נפתר.

**החסר המינימלי להמשך:** דוגמת טקסט קצרה שמפעילה את הכשל, אחרי הסרת פרטים אישיים; שם היישום שממנו הועתק ואורך הקלט המלא; והאם אותה הדבקה עדיין משחירה אחרי העברת הטקסט דרך עורך טקסט פשוט. חשוב לציין אם שחור רק אזור ההערה או כל החלון, ואם הטקסט נשמר לאחר פתיחה מחדש. אין צורך בתמונה המקורית אם אפשר לשחזר עם פלט הטקסט לבדו.

**הטיפול לפי הבידוד:** לתעד בבנייה מזוהה קריאת לוח → יצירת השינוי במסמך → פריסה → שמירה, ולבדוק חריגה או דגימת תקיעה באותו זמן. קלט מעל התקרה צריך להידחות עם הודעה ולהשאיר את ההערה; קלט נתמך מתחתיה צריך להופיע ולהישמר. לרגרסיה יש לכלול טקסט OCR עברי קצר וארוך, טקסט בלוח לצד HTML, תמונה ללא טקסט, החלפת בחירה וסגירה בזמן קריאת הלוח. בלי קלט או trace כזה אין בסיס לייחס את ההשחרה לתמונה, לגופן, ל־GPU או למסד ההערות.

<!-- otzaria-issue-audit:2026-11-28:5133 -->

