# #5804 [דיווח מהתוכנה] ברוב המסכתות של גמ' חברותא לא מופיע הביאור של החברותא בצד.
filed: 2026-11-22 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

ברוב המסכתות של גמ' חברותא לא מופיע הביאור של החברותא בצד.

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26300) (x64) |
| מקור | ידני |

### צילומי מסך

[image]

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/9c99af75-35fb-403b-9e3a-430c4da7693b)

<!-- app-report: 9c99af75-35fb-403b-9e3a-430c4da7693b -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**otzaria-bot** 2026-11-26T19:44:
**נשלח מייל למדווח**

נושא: שאלה על הדיווח — #5804

> שלום, ותודה על הדיווח!
> 
> בגרסת הספרייה האחרונה, מ-23.11, ביאור החברותא מקושר לכל המסכתות. לפי הפרטים שנשלחו עם הדיווח, אצלך הייתה עדיין הגרסה הקודמת.
> 
> אפשר לעדכן את הספרייה ולבדוק שוב? אם עדיין לא מופיע, באיזו מסכת ובאיזה דף?
> 
> מספיק לכתוב תשובה קצרה. תודה רבה!

[הדוח המלא (למפתחים)](https://otzaria.org/library/admin/app-reports/9c99af75-35fb-403b-9e3a-430c4da7693b)

<!-- app-report-contact: 9c99af75-35fb-403b-9e3a-430c4da7693b -->

**yom-chadash** 2026-11-28T18:39:
<!-- otzaria-issue-audit:2026-11-28:5804 -->
### בדיקה מול הפסקאות שבצילום והמקור המדויק

בצילום פתוח **״חברותא על פסחים״, דף קה:**, ובגוף הספר נראים הסימנים 6–8. לכן בדקתי את ההערות על חברותא עצמה ואת מסלול הצגתן בצד.

במסד [v41](https://github.com/Otzaria/SeforimLibrary/releases/tag/v41-20261126162443) מצאתי את שלושת המיקומים המדויקים:

| הסימן בצילום | שורת הספר במסד | `lineIndex` | שורת ההערה בקובץ המקור, במספור מ־1 |
| --- | --- | --- | --- |
| 6, ״המברך… צריך שיטעום״ | 10579322 | 12022 | 1826 |
| 7, ההסבר של ״טעמו — פגמו״ | 10579323 | 12025 | 1827 |
| 8, ההסבר של ״טעם — מבדיל״ | 10579324 | 12027 | 1828 |

לכל אחת יש רשומת `line_note` עם גוף ההערה המלא, וזהה לקובץ המקור לאחר הפרדת המספר המוביל. ההשוואה הורחבה לכל פסחים: **כל 1,958 ההערות שבקובץ הקישורים נמצאות בשורת הבסיס המתאימה ובאותו תוכן במסד**. בנוסף, לכל 38 ספרי חברותא שבמסד הנוכחי יש רשומות `line_note`; אין בו חסר גורף של הערות ברוב המסכתות. רק פסחים נבדק כאן במלואו מול המקור.

שרשרת הנתון: [סימני ההפניה בטקסט חברותא](https://github.com/Otzaria/otzaria-library/blob/b51a108cbb20148e8b824c8295e89baa5dd19a8c/ToratEmetToOtzaria/%D7%A1%D7%A4%D7%A8%D7%99%D7%9D/%D7%90%D7%95%D7%A6%D7%A8%D7%99%D7%90/%D7%AA%D7%9C%D7%9E%D7%95%D7%93%20%D7%91%D7%91%D7%9C%D7%99/%D7%A1%D7%A4%D7%A8%D7%95%D7%AA%20%D7%A2%D7%96%D7%A8/%D7%91%D7%99%D7%90%D7%95%D7%A8%20%D7%97%D7%91%D7%A8%D7%95%D7%AA%D7%90/%D7%97%D7%91%D7%A8%D7%95%D7%AA%D7%90%20%D7%A2%D7%9C%20%D7%A4%D7%A1%D7%97%D7%99%D7%9D.txt#L12023-L12028) ו[קובץ ההערות](https://github.com/Otzaria/otzaria-library/blob/b51a108cbb20148e8b824c8295e89baa5dd19a8c/ToratEmetToOtzaria/%D7%A1%D7%A4%D7%A8%D7%99%D7%9D/%D7%90%D7%95%D7%A6%D7%A8%D7%99%D7%90/%D7%AA%D7%9C%D7%9E%D7%95%D7%93%20%D7%91%D7%91%D7%9C%D7%99/%D7%A1%D7%A4%D7%A8%D7%95%D7%AA%20%D7%A2%D7%96%D7%A8/%D7%94%D7%A2%D7%A8%D7%95%D7%AA%20%D7%A2%D7%9C%20%D7%91%D7%99%D7%90%D7%95%D7%A8%20%D7%97%D7%91%D7%A8%D7%95%D7%AA%D7%90/%D7%94%D7%A2%D7%A8%D7%95%D7%AA%20%D7%A2%D7%9C%20%D7%97%D7%91%D7%A8%D7%95%D7%AA%D7%90%20%D7%A2%D7%9C%20%D7%A4%D7%A1%D7%97%D7%99%D7%9D.txt#L1826-L1828) → [מיזוג ההערה בשורת הבסיס](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/otzariasqlite/src/commonMain/kotlin/io/github/kdroidfilter/seforimlibrary/otzariasqlite/HearotCompanionMerge.kt#L71-L100) → [הפרדת הגוף לטבלת `line_note`](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/common/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/common/notes/LineNoteIndex.kt#L114-L140). לכן היעדר ספר נפרד בשם ״הערות על חברותא על פסחים״ ב־v41 אינו היעלמות התוכן.

ב־`dev@48c441b` [הטוען קורא את הטבלה ומחבר כל גוף לסימן שלו](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/data/data_providers/database_library_provider.dart#L1534-L1606). [בעת טעינת הספר](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/bloc/text_book_bloc.dart#L1202-L1208) נוסף מפרש וירטואלי בשם **״הערות״**, והוא [נבחר אוטומטית רק כאשר אין בחירה ידנית קודמת ואין מפרש פעיל אחר](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/bloc/text_book_bloc.dart#L2524-L2547). [פאנל המפרשים](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/commentary_list_base.dart#L2043-L2083) מציג את ההערות של השורות הנבחרות כשהמפרש הזה פעיל. זהו ״הערות״ בתוך בחירת המפרשים, ולא הכרטיסייה של ההערות האישיות.

הרצתי את פונקציות `bookNoteMarkers` / `BookNotes` / [`notesForLines`](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/utils/inline_notes_utils.dart#L259-L284) המקוריות, שחולצו ללא שינוי לוגיקה, על שלוש הרשומות האמיתיות: כל שורה החזירה את הערתה הנכונה; בחירה של שלושתן החזירה שלוש הערות; שורה סמוכה ללא הערה החזירה אפס. הבדיקה מכסה בחירת סמן וגוף לפני עיצוב שמות הקודש, ולא הרצת פאנל Flutter מלא.

**הטיפול הבא:** לבדוק את אותן פסקאות בספרייה המעודכנת, כאשר ״הערות״ פעיל בבחירת המפרשים. אם הפאנל עדיין ריק, די בגרסת הספרייה ובצילום של בחירת המפרשים באותו מצב כדי להבדיל בין נתונים ישנים, טעינת ההערות ובחירה שמורה. אין הצדקה לייצר מחדש קישורי הערות כפולים כשהרשומות הנוכחיות כבר תקינות. יש לשמר גם בחירה ידנית שבה המשתמש בחר להסתיר הערות.

**רגרסיה:** הערות 6–8 בדף קה: בפאנל, מעבר לשורה סמוכה ובחירה מרובה; פתיחה רגילה ופתיחה מטאב משוחזר, עם ובלי בחירת מפרשים מפורשת.

**גבול ההוכחה:** המקור והמסד הנוכחיים נבדקו, ופונקציות בחירת ההערה הורצו ב־Dart. הגנרטור לא הורץ מחדש ולא שוחזר הבינארי/מצב הבחירה שבצילום מ־22.11; אין כאן קביעה שהתקלה ההיסטורית כבר נפתרה אצל המדווח.

