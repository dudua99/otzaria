## QA של p24-persist (perf/unchanged-list-write-p24-persist @ c94ca336f): בטוח, אבל לא שווה PR

### מסקנה
הקוד נכון ובטוח. החיסכון ב-isolate של ה-UI קטן מ-5ms: כ-0.5ms ביציאה מחלון יחיד, וכ-3ms לכל חלון נוסף פתוח. לכן לפי הנחיות הסבב: **NOT WORTH A PR**.

### מדידה
שתי הבדיקות מצורפות לענף הזה: BENCH_persist_test.dart ו-SAFETY_two_windows_test.dart. כדי להריץ, מעתיקים אותן ל-test/zz_bench/ ומריצים `flutter test test/zz_bench/`.
- המסד הוא קובץ אמיתי, והכתיבות רצות ב-worker isolate (`debugWriteInline=false`). בהיסטוריה 200 רשומות, 174,349 בתים, ויש 30 כרטיסיות.
- "UI busy" הוא סכום הפערים שמעל 0.15ms בשרשרת של `Timer.run`. כל מספר הוא חציון של 9, ונמדדו שלוש ריצות לכל צד.

| | dev | ענף |
|---|---|---|
| UI busy ביציאה מהחלון, בחלון הכותב (היסטוריה + כרטיסיות) | 11.1 / 8.1 / 8.6 ms | 8.0 / 8.1 / 8.2 ms |
| UI busy בטעינה מחדש של החלון השני | כ-2.9 ms | 0 (אין אות) |
| wall של mutateHistory זהה | 9.5–11.3 ms | 7.8–8.8 ms |
| wall של saveTabs זהה | 2.2 ms | 2.0 ms |
| אותות לחלון השני ב-20 יציאות | 20 | 0 |

העבודה הכבדה ב-UI לא משתנה בענף: fromJson ו-toJson של 200 רשומות בתוך apply, כ-7ms. היא רצה בכל יציאה מהחלון גם בענף.

### בטיחות (נבדק)
- המאזין היחיד לאות הוא `UserStateListRepository.remoteChanges`, והוא מסנן את הכותב עצמו.
- apply רץ על תוכן המסד בתוך `BEGIN IMMEDIATE`.
- נבדק התרחיש A כותב X, B כותב X ו-A כותב Y, גם inline וגם עם worker. בבדיקה נוספו apply שזורק והכנסה ראשונה. בכל המקרים התוצאה תקינה.
- שחזור מגיבוי עובר דרך `write`, שלא השתנה. `updated_at` לא נקרא בשום מקום.
- התנאי `WHERE ... IS NOT excluded...` ב-upsert של window_sessions נכון: הוא מטפל ב-NULL, בהכנסה הראשונה וב-slot אחר.

### בדיקות
`flutter test -j 1 test/core/user_state test/tabs test/history test/workspaces test/bookmarks test/settings/services test/data`:
- בענף: 2266 עברו, 4 דולגו, 2 נכשלו. שני הכשלים נובעים מהרשאות כשמריצים כ-root, ונכשלים גם ב-dev.
- ב-dev ‏(136465554): 2264 עברו, 4 דולגו, 4 נכשלו. אלה אותם שני כשלים, ועוד שתי הבדיקות החדשות של הענף.

analyze ו-format נקיים, `ui_lint --check` תקין, merge-tree נקי.
