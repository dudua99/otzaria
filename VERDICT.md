READY
ענף refactor/split31-d @ f9768896c5 (בלי commits חדשים מה-QA). כותרת PR: פיצול rtl_text_field.dart ו-shamor_zachor_progress_provider.dart לקבצים לפי נושא (העברה בלבד). אין issue (שורת split של הבעלים), אין Fixes/Refs.
QA עצמאי (00-E), חזרתי על הוכחות 1-4 בעצמי:
1. split_check מול upstream/dev: שמות 7→7, gone=[]. MISSING code 2 = שתי שורות `_logger.` שנכתבות עכשיו `ShamorZachorProgressProvider._logger.` (חובה ב-extension; dart format פרס את אחת מהן ל-5 שורות). כל שאר ה-ADDED: part / part of / כותרות extension / תיעוד ה-extension / סוגריים.
   בנוסף: בדקתי שהסדר נשמר: כל קובץ חדש הוא תת-סדרה לפי הסדר של הקובץ המקורי (חוץ מכותרת ה-extension ושורות ה-_logger).
2. ספירת הפניות ב-lib+test+integration_test, dev מול ענף, לכל 16 המתודות שעברו + _HardBreakController + _logger: שוות בדיוק. ShamorZachorProgressProvider ‏164→168 ו-_RtlTextFieldState ‏2→4 = כותרות ה-extension והקידומות בלבד.
   סיכונים של מעבר ל-extension שבדקתי: אף מתודה שעברה לא משמשת tear-off (add/removeListener נשארו במחלקה, אז שוויון tear-off לא נפגע); אין @override שעבר; המחלקות היורשות בבדיקות לא יכולות לדרוס מתודות פרטיות (ספרייה אחרת); הכתובת בחריגת UIL-011 ב-tool/ui_lint/config.yaml עדיין נכונה (ה-TextField הגולמי נשאר ב-rtl_text_field.dart). אין קובץ אחר שקורא את המקור כטקסט.
3. flutter analyze ‏(3.50.1) על כל הפרויקט: No issues. dart format על 8 הקבצים: 0 שינויים. ui_lint --check: תקין, 0 חדשות. וגם אחרי כל אחד מ-5 ה-commits בנפרד: analyze נקי ו-ui_lint תקין.
4. בדיקות קשורות מקומית (test/widgets/text, test/shamor_zachor, reader_mishnah_progress_test, personal_tools_responsive_test): ענף 792 עברו / 0 נכשלו, dev ‏aa70ad07f ‏792 / 0. הסוויטה המלאה: וידאתי ב-API שה-runs שהמחבר ציין הם על ה-SHA הנכונים: 52978245491 על f9768896c ו-52972018728 על aa70ad07f, כל ה-jobs (5 shards, Windows, Goldens, Responsive, Analyze, Builds) success בשניהם.
התנגשויות: מול dev החדש 7c7efc06c נקי. מול 73 ה-PRs הפתוחים (31.12 ~15:20Z): התנגשות חדשה אחת בלבד, #8156 ב-tool/ui_lint/baseline.json (שורות סמוכות; לשמור את שני השינויים), כמו שהמחבר כתב. מול refactor/split31-a/b/c: נקי.
אין הגדרה חדשה, אין שינוי pubspec. בדיקה חזותית מקומית: לא נדרשת (העברה בלבד).
