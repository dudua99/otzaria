# #5760 [דיווח מהתוכנה] שמות של נשים באודות הספרים
filed: 2026-11-22 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: yom-chadash | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

נראה לי שזה לא כל כך מתאים לתוכנה תורנית....
צריך לקצר את השמות, או למחוק אותם.
תודה רבה!

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26200) (x64) |
| מקור | ידני |

### צילומי מסך

[image]

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/661bb6a5-4e4a-47a8-936a-83c8aca8b684)

<!-- app-report: 661bb6a5-4e4a-47a8-936a-83c8aca8b684 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**Y-PLONI** 2026-11-22T12:57:
כתבתי תגובה לא ראויה, לא הבנתי את הissue.
מתנצל!

**Y-PLONI** 2026-11-22T12:58:
@Bshlomecha 
מה דעתך?

**Bshlomecha** 2026-11-22T19:53:
דעתי [כנראה] כדעתך,
 כי לא יעשה כן במקומנו להקדים אשה לאישה,
ולא יוכל לבכר ה'אהובה' על פני הבן,
ואם על דבר הזכרת שם אשה בכלל,
שהיתה אהובה בימי האבות ....

[ראה הזמנת רבנו הגר"ח מבריסק לחתונת בנו 
<img width="625" height="851" alt="image" src="https://github.com/user-attachments/assets/3d75ff70-e915-4e9f-b0ac-298b14c006f0" />
וראה - שתי הזמנות לאותה חתונה:
<img width="865" height="614" alt="image" src="https://github.com/user-attachments/assets/f0ea77e8-97a6-4711-8108-1904690b339a" />

<img width="865" height="580" alt="image" src="https://github.com/user-attachments/assets/4a02bdee-48be-4166-b586-2eea5b5d1d4a" />

איני יודע מה לומר. אין בזה פסול בעצם, אבל זה עלול גרום ליחס מסויים לספר הזה, ובכלל...

לכן הדבר תלוי בשיקול, כמה זה בוער להם, או כמה הם ייפגעו.
אם היה אפשר בחכמה ועדינות לקצר את הנוסח בלי להדגיש היכן ה'בעיה' [למשל לכתוב את כולם בר"ת]. 
אלא שבלא"ה הסגנון של ההקדמה מסגיר את סוד האנשים שאינם בדיוק הסטנדרט של 'תלמידי החת"ס'.
כ"כ הרבה לועזות בלע"ז....

**Y-PLONI** 2026-11-23T16:01:
בהקשר להסרת השם לגמרי - אנא פנה לחנניה.
בהקשר להקדמה/איחור - הגש PR בבקשה.

**yom-chadash** 2026-11-28T18:39:
<!-- otzaria-issue-audit:2026-11-28:5760 -->
### בדיקת מקור הקרדיט שבצילום

הטקסט שבראש ״מסעי היר״ח ומאמריו״ מגיע **מבאנר הקרדיט של הספר**. הוא קיים גם בספריית v41 הנוכחית, ולא הוחלף באמצעות שינוי תיאור הספר.

אימתתי את השרשרת המדויקת:

- ב[קובץ `ForDB/book_banners.csv`](https://github.com/Otzaria/otzaria-library/blob/b51a108cbb20148e8b824c8295e89baa5dd19a8c/ForDB/book_banners.csv#L886-L887) נמצאת רשומה `id=112`, מקור `MoreBooks`, שם ספר ״מסעי היר״ח ומאמריו״. השדה שלה מכיל את משפט ההקלדה והעריכה המופיע בצילום.
- הקובץ שבארכיון ForDB ששימש לבניית v41 זהה בייט־לבייט לקובץ שבקישור. במסד עצמו `bookId=8502` מקושר ל־`bannerId=112`, וטקסט הבאנר זהה לשדה המקור.
- [הגנרטור קורא את שדה הטקסט](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SeedBookNoticesPostProcess.kt#L86-L109) ו[כותב אותו לטבלאות `banner` ו־`book_banner`](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SeedBookNoticesPostProcess.kt#L212-L232). האפליקציה [טוענת את שתי הטבלאות](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/migration/database/repository/seforim_repository.dart#L3507-L3520) ו[מציגה את הבאנר מעל השורה הראשונה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/combined_view/combined_book_screen.dart#L2676-L2689), באותו סדר שמות שבנתון; אין כאן מנגנון שמוסיף או מסדר שמות לפי מגדר.

**היקף הטיפול:** זו בקשת עריכה של נוסח הקרדיט. אחרי הכרעה על הנוסח, השינוי המקומי הוא ברשומה הזו בקובץ הבאנרים, ולא ב־`heDesc`, בטקסט הספר או בקוד התצוגה. [החלטת המתחזק בשרשור](https://github.com/Otzaria/otzaria/issues/5760#issuecomment-7106485391) כבר מפרידה בין שינוי סדר לבין הסרת השם; הבדיקה הטכנית אינה מחליפה את אותה הכרעה.

**אימות לאחר שינוי:** לייצר את נתוני הבאנר מהקובץ, לבדוק שהרשומה הנכונה מקושרת לספר 8502 ושהטקסט המתקבל הוא הנוסח שנקבע, ואז לבדוק את הבאנר בפתיחת הספר. אין צורך במסנן שמות כללי באפליקציה.

**רמת ההוכחה:** השוואה של קובץ המקור המדויק, רשומות המסד וקריאת מסלול התצוגה ב־`dev@48c441b`. לא בוצע שינוי בנוסח ולא הורץ ממשק Windows של המדווח.

