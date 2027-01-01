READY
QA עצמאי של prbody/speed62-fix. ענף perf/settings2-0101 @ da076c0f1, על perf/round-0101 @ 35ffe1b87 (ראש #8678). לא הוספתי commits.
כותרת PR (לזוג הראשון): ביצועים: שמירת הגדרה שאף ספר לא מציג אינה בונה מחדש את הקורא בטאבים הפתוחים. אין issue, ולכן אין Fixes. שייך ל-PR המאוחד של הביצועים.
כישלון בבסיס: העתקתי את שתי הבדיקות ל-worktree של perf/round-0101. ‏text_book_hidden_tab_settings_test: ‏Expected 0, Actual 44. ‏commentary_settings_rebuild_test: ‏Expected 0, Actual 1778. בענף: ‎+10, כולן עוברות.
איכות (חיפשתי מקרה אחד שבו המשתמש רואה משהו אחר):
- 22 השדות שמדלגים עליהם: ‏git grep מחוץ ל-lib/settings. הם נקראים רק במסך הספרייה, באינדקס, בחלון הראשי, בלוח הכלים וב-open_tool_tab, ושם הקריאה היא context.read בזמן הפעולה. אף אחד מהם לא נקרא בעץ הקורא, בשורות, בחלונית המפרשים או ב-laaz. שלושה מהשדות (mergeUserBooksIntoLibrary, ‏protectedModePasswordSet, ‏downloadsWifiOnly) לא נקראים בכלל מחוץ ל-lib/settings.
- flutter_bloc: ‏buildWhen משווה כל מצב למצב הקודם שנשלח, גם כשהבנייה דולגה. לכן שינוי שהקורא מציג תמיד מזוהה, גם אחרי רצף של שינויים שדולגו וגם כשהוא מגיע באותה שליחה עם שדה שמדלגים עליו. בבדיקות יש גם מקרה חיובי: גופן מודגש ו-commentatorsFontSize עדיין בונים.
- שדה חדש שיתווסף בעתיד ל-SettingsState ייחשב כשינוי ויבנה את הקורא. זה הכיוון הבטוח.
- ‏_shouldRebuildLineForSettings ב-combined view: לפני כן הוא החזיר true לכל שינוי כשהרוחבים לא השתנו. עכשיו גם כאן מדלגים רק על 22 השדות. רוחב החלוניות עדיין נבדק כמו קודם.
- חלון שני: לכל חלון SettingsBloc משלו, והלוגיקה זהה. אין קריאה אסינכרונית ואין מצב שנשמר בזמן שהחלון סגור.
בדיקות test/text_book + test/settings + test/widgets/commentary + test/tools/dictionary ‏(-j 2): ענף ‎+6027 ~3 -2, בסיס ‎+6025 ~3 -2 (בבסיס בלי הבדיקות החדשות). אותם שני כשלים בשני הצדדים, הרשאות כ-root: personal_books_import_service ו-orphan_library_service.
dart analyze על 8 הקבצים: No issues. ‏dart format: 0 שינויים. ‏ui_lint --check: 0 חדשות. ‏pubspec.lock לא שונה.
merge-tree: נקי מול dev 1eb40eb62. אין התנגשות חדשה מול 79 ה-PR הפתוחים. נקי גם מול perf/results-0101, ‏lists-0101, ‏textsize-0101, ‏dafview-0101, ‏sidepanels-0101, ‏pdf-0101 ו-openbook-0101.
בדיקה חזותית: אין שינוי חזותי.
