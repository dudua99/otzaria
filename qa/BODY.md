## מה המשתמש עושה
פותח ספר, מחכה כמה שניות, לוחץ "חיפוש" (Ctrl+F) ומקליד מילה בחלונית החיפוש בספר. במצב ברירת המחדל (חיפוש פשוט, בלי אפשרויות מילה) החיפוש סורק את שורות הספר.

## מה היה
בחיפוש הראשון אחרי פתיחת החלונית, `contentLoader` ב-`text_book_screen.dart` קרא את **כל הספר שוב מהמסד** (`repository.getBookContent`) ופיצל אותו לשורות. זה קרה גם כשהקורא כבר החזיק את כל שורות הספר: החימום ברקע (`_warmContentCacheInBackground`, תקציב 48 מיליון תווים, כלומר כמעט כל ספר) טוען את כל הספר זמן קצר אחרי הפתיחה. כך הספר נקרא פעמיים, ועוד עותק שלו נשמר בזיכרון כל עוד חלונית החיפוש פתוחה.

## מה שונה
פונקציה אחת ב-`TextBookBloc`: ‏`loadSearchContent(book)`. היא מחזירה את `state.content` רק כשהקורא מחזיק את **הספר כולו**: אותו אובייקט ספר, הספר שה-bloc עוקב אחריו (`_loadedContentBookTitle`), מספר השורות שווה לסך השורות שהמסד מסר (`_loadedContentTotalLines`), ואין שורה שלא נטענה. בכל מקרה אחר היא קוראת מהמסד בדיוק כמו קודם. `contentLoader` בתצוגה רק קורא לה.

למה הסך ולא רק "אין שורה לא טעונה": כשאין טעינת טווחים לספר, הקורא נפתח בתצוגה מקדימה מהירה (כ-20 שורות מתחילת הספר) שכל שורותיה מסומנות כטעונות, והספר המלא נטען ברקע. חיפוש ברגע הזה (למשל ספר שנפתח מתוצאת חיפוש עם מילת החיפוש) היה סורק 20 שורות בלבד ושומר את הרשימה החלקית לכל החיפושים הבאים. בתצוגה המקדימה ה-bloc לא מקבל סך שורות, ולכן הקיצור לא חל שם.

אין מטמון חדש ואין מצב חדש: זו אותה רשימה שהקורא מציג, והיא מתחלפת יחד עם הספר. החיפוש אינו משנה את הרשימה (נבדק: אין כתיבה לרשימה ב-`text_book_search_screen.dart` וב-`section_search_utils.dart`, והיא מועתקת ל-isolate החיפוש).
נטו ב-lib: ‎+18 (‎+19/‎−1), בשני קבצים (`text_book_bloc.dart`, `text_book_screen.dart`).

## לפני / אחרי (האפליקציה האמיתית, Linux profile, ספריית v44)
@@NUMBERS@@

## הוכחה שהתוצאה זהה
* **כל הספרים הרשמיים**: על ספריית v44 האמיתית (8,372 ספרים) השוויתי, לכל ספר, את השורות שהקורא מחזיק אחרי החימום (טווחים של 640 שורות דרך `getBookContentRange`, כמו בקורא) מול `splitContentLines(getBookContent(book))`, מה שהחיפוש קרא עד היום. זהים: 8,372, שונים: 0. בכל 8,372 הספרים מספר השורות שווה ל-`book.totalLines`, כלומר הקיצור חל בכולם אחרי החימום.
* **ספרים אישיים**: ספר שיובא לתוך המסד (txt): `totalLines` שווה למספר השורות במסד ולשורות הקובץ, גם אחרי ייבוא מחדש של קובץ ארוך יותר וקצר יותר (בדיקה מקומית על `DatabaseGenerator`). לספר כזה גם הקריאה המלאה של dev וגם הטווחים קוראים את אותן שורות במסד. ספר שנשאר בקובץ (txt/docx/md חיצוני) נשמר עם `totalLines = 0`, ולכן הקורא טוען אותו בקריאה המלאה עצמה; הרשימה זהה מעצם הבנייה. אם הקובץ השתנה אחרי שהספר נפתח, dev היה מחפש בקובץ החדש ומציג מספרי שורות שאינם מתאימים למה שעל המסך; עכשיו החיפוש סורק בדיוק את השורות שעל המסך.
* **מהדורה חלופית (versionTitle)**: גם הקריאה המלאה של dev עוברת דרך `getBookContentRange`, ולכן זהה.
* **Markdown**: נטען בקריאה המלאה (אין טווחים), זהה מעצם הבנייה.
* מקרי קצה שנשארים בקריאה מהמסד כמו קודם: לפני שהחימום הסתיים, תצוגה מקדימה, טאב מפוצל (החימום כבוי), תוכן ששוחרר בטאב רקע, ספר אחר מזה שבקורא. לכל אחד יש בדיקה.

## בדיקות
* `test/text_book/view/text_book_search_reader_content_test.dart` (ספירת קריאות, בלי זמן):
  * כל השורות בקורא: 0 קריאות של `getBookContent` בזמן החיפוש. על dev נכשלת (Expected 0, Actual 1).
  * שורה שלא נטענה: קריאה אחת מהמסד, כמו קודם.
  * תצוגה מקדימה לפני שהספר המלא נטען: החיפוש קורא את הספר ומוצא מילה מהשורה האחרונה. עוברת על dev; הייתה נכשלת בלי בדיקת הסך (Expected 2, Actual 1).
* `test/text_book/bloc/search_content_from_reader_test.dart`: כל השורות נטענו (0 קריאות, אותה רשימה), רק חלק נטען, אחרי שחרור תוכן של טאב רקע, ספר אחר: קריאה מהמסד.
@@SUITE@@
<!-- SUITE -->

## איך לשחזר
```
tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/nav_test.dart --cpu normal --runs 5 --warm 1 \
  --only 'in-book search small,in-book search big' --out before.tsv      # על upstream/dev
# אותו דבר על הענף -> after.tsv
python3 tool/perf_probe/compare_action_probe.py before.tsv after.tsv
# weak: --cpu weak --only 'in-book search big' --no-build   (perf/action-probe-btn >= 68c650bb3)
```
השוואת הנתונים לכל הספרים: `nav_search_content_bench_test.dart` בענף prbody/btn-nav-qa (מקומי, לא נכנס ל-PR):
`LD_LIBRARY_PATH=<dir of libzstandard_linux_plugin.so> BENCH_SKIP_TIME=1 BENCH_ALL=1 OTZARIA_BENCH_DB=/path/seforim.db flutter test test/zz_local/nav_search_content_bench_test.dart`

Refs #1692
