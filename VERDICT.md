READY
QA עצמאי של split38. הענף refactor/split38 @ be0b4ff47a (בסיס upstream/dev 23f98fdfd, שהוא עדיין ה-dev העדכני). לא נדחפו commits של QA: לא נמצא מה לתקן.
כותרת PR: חלק מה-PR המאוחד של הפיצולים (אין issue).
הוכחה 1, ‏split_check (הרצתי בעצמי): ‏MISSING 0, ‏ADDED code 0, ‏NAMES 21->21 (‏gone [] new []). כל קובץ חדש הוא בלוק אחד. ‏17 שורות ADDED, כולן import/export/part. עברתי על כל אחת:
- 10 ייבואים ב-word_order_checkbox.dart. analyze לא מדווח על ייבוא מיותר, ואף ייבוא לא הוסר מהקובץ הישן בלי צורך.
- export show WordOrderCheckbox. היום רק fuzzy_distance.dart (part של הקובץ הישן) משתמש בו, אבל הוא שומר על נתיב הייבוא הציבורי.
- 2 זוגות part / part of. השימוש ב-part מוצדק, כי הקוד משתמש בשמות פרטיים: ‏_FlatRow, ‏_FacetPathIndex, ‏_ScopeAndMatchMenu.
הוכחה 2, ספירת הפניות (‏git grep -w ב-lib/test/integration_test/tool, בלי שורות import) זהה לפני ואחרי ל-14 שמות. ההבדל היחיד: WordOrderCheckbox עולה מ-3 ל-4, כי נוספה שורת ה-export.
baseline.json: אף אחת מהרשומות של שני הקבצים (‏UIL-013 ‏SearchNavigationTree._build*, ‏UIL-017/020/029 ‏ExternalResultsPositionControl, ‏_SearchTermsDisplayState, ‏OrderOfResults, ‏GroupingOfResults, ‏_ScopeAndMatchMenu) לא שייכת לקוד שעבר. ‏baseline.json לא השתנה, ו-ui_lint --check מחזיר 0 חדשות.
הוכחה 3: ‏flutter analyze על כל הפרויקט נקי. ‏dart format על 5 הקבצים: 0 שינויים.
הוכחה 4: החבילה המלאה, מתוך הלוגים של ה-CI ב-fork שקראתי בעצמי: ריצה 53070289170 (הענף, be0b4ff47) וריצה 53070291365 (dev, 23f98fdfd), ‏18/18 jobs עברו בשתיהן.
- shards 0-4 בענף: ‏7910/19, ‏8275/20, ‏8156/38, ‏8065/25, ‏8302/56, כלומר 40,708 עוברים ו-158 מדולגים.
- ב-dev אותם מספרים. ב-shard 2 נכשל שם note_text_utils_test פעם אחת ועבר ב-retry. הבדיקה הזו לא קשורה לשינוי, ובענף היא לא נכשלה.
- Test (Windows): ‏+25 ~16 בשניהם.
docs: רק הנתיב של FuzzyDistance ב-search_documentation.md. ‏OrderOfResults ו-SearchTermsDisplay נשארו בקובץ הישן, ולכן הנתיב שלהם נכון. אין בדיקה שקוראת את הקבצים כטקסט.
התנגשויות: merge-tree מול dev נקי. אף אחד מ-73 ה-PR הפתוחים לא נוגע בקבצים, ואין קונפליקט חדש. מבין ענפים שלנו מ-27.12 ואילך, רק perf/reader-dialog-rebuild-on-8306 נוגע בהם. הבסיס שלו ישן, והוא כבר מתנגש ב-201 קבצים מול dev (203 מול הענף). המחבר כבר ציין אותו.
בדיקה ויזואלית: לא נדרשת, זו העברה בלבד. המחבר הריץ את האפליקציה תחת Xvfb.
