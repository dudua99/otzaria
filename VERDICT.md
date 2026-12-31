READY
ענף refactor/split31-d @ f9768896c5, על dev ‏aa70ad07f. חמישה commits, commit אחד לכל קובץ חדש, וכל אחד עומד בפני עצמו: analyze נקי אחרי כל אחד.
כותרת PR: פיצול rtl_text_field.dart ו-shamor_zachor_progress_provider.dart לקבצים לפי נושא (העברה בלבד)
הקבצים: lib/widgets/text/rtl_text_field.dart ‏1191→604 (+103, ‏159, ‏338), ‏lib/tools/shamor_zachor/providers/shamor_zachor_progress_provider.dart ‏1205→807 (+155, ‏258). הפירוט ב-TABLE.tsv.
בחירת הקבצים: אף אחד מ-70 ה-PRs הפתוחים (31.12 בסביבות 13:58Z) לא נוגע בהם. split31a לקח את seforim_repository, ו-split31b לקח את plugin_runtime_dispatcher ואת tabs_bloc. את שני הקבצים החופשיים הבאים לפי אורך השארתי ל-split31c: openpgp.dart ו-seforim_backend.dart. לא נלקחו: fluent_icon_resolver.dart (טבלת נתונים אחת) ו-find_ref_repository.dart (ש-split31b דילג עליו).
השיטה: part עם extension פרטי, רק למתודות פרטיות. מתודות ציבוריות נשארו במחלקה, כי בבדיקות יורשים מ-ShamorZachorProgressProvider. _HardBreakController עבר כמחלקה שלמה. אין שינוי שם.
הוכחות:
1. split_check: names 7→7, gone=[]. MISSING code 2 = שתי שורות `_logger.` שנכתבו `ShamorZachorProgressProvider._logger.` (חובה ב-extension). ADDED = שורות part, part of, כותרות extension וסוגריים, ואותן שתי שורות.
2. ספירות הפניות שוות ל-19 השמות שעברו. ShamorZachorProgressProvider ‏164→168 (+2 כותרות extension, ‏+2 קידומות).
3. flutter analyze מלא נקי (75 שניות). dart format נקי. ui_lint --check יוצא 0. ב-baseline.json עברו 2 רשומות לקובץ ולשם החדשים, והסך הכול זהה.
4. הסוויטה המלאה ב-CI של ה-fork: הענף run 52978245491, ‏dev run 52972018728 (אותו dev). המספרים זהים בכל job, והכול success. shards 0-4: ‏7438/56, ‏8319/35, ‏8256/22, ‏8064/68, ‏8442/14. Responsive ‏8504, Goldens ‏34, Windows ‏7, Analyze ‏224.
5. הפעלת האפליקציה ב-Linux על Xvfb: שמור וזכור נפתח, ושדה RtlTextField קיבל הקלדה, חיצים ותפריט הקשר (הדבק, בחר הכל). errors=0. הלוג זהה ל-dev.
6. אין ייבוא חדש. לקבצי part אין ייבוא משלהם.
התנגשויות (נבדק שוב 31.12 ~14:45Z מול 70 ה-PRs הפתוחים וגם מול dev החדש df9820af5: נקי): התנגשות חדשה אחת, עם #8156, ב-tool/ui_lint/baseline.json. אלה שורות סמוכות: #8156 מוחק את הרשומה של sidebar_nav_item.dart, שנמצאת ממש מעל הרשומה של rtl_text_field.dart שעברה לקובץ החדש. הפתרון: לשמור את שני השינויים. מול refactor/split31-a ומול refactor/split31-b: נקי. (בדיקת ה-merge-tree הראשונה שלי לא רצה, כי git כאן לא מכיר --quiet. זו הבדיקה המתוקנת.)
באג או כפילות שנמצאו בדרך: אין.
