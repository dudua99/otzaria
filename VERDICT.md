READY
QA עצמאי של prbody/dead31-fix. ענף refactor/dead-3112 @ de9c6d3db (4 commits מעל df9820af5). לא הוספתי commits.
כותרת ל-PR: "ניקוי: הסרת קוד שאיש אינו משתמש בו (sqlite_auto_extension, RetryableInit, migrationLinesToText, decodePatchToFile)". אין issue, ולכן אין Fixes.
בדקתי בעצמי כל אחד מ-4 הפריטים:
- git grep בכל הקבצים של הענף (כל הנתיבים: lib, test, integration_test, tool, packages, docs, assets, JSON, JS): 0 מופעים. ב-dev העדכני 7c7efc06c מופיעות רק ההגדרות עצמן. אין שם שמועבר כמחרוזת ואין שם של גשר התוספים. התלויות בנתיב (packages/*) נבדקו, וגם ב-pub-cache אין שימוש.
- commits המקור נכונים (git log -S): e34af2750 #8213 (sqlite_auto_extension, RetryableInit), 2949037de (migrationLinesToText), e2ec6c062 (decodePatchToFile).
- RetryableInit נוספה בזמנו לתיקון #1012 (פתיחת מנוע שנכשלה נעלה את החיפוש). המנוע החדש שומר על ההתנהגות הזאת בעצמו: SeforimBackend._start מנקה פתיחה שנכשלה, והחיפוש הבא מנסה שוב. לכן אין כאן רגרסיה.
- decodePatchToFile: _runPatch עדיין בשימוש של decodePatchVerifiedToFile ושל קורא נוסף. השורה הריקה ב-model_adapters היא באמת מה ש-dart format מייצר (בדקתי).
71 ה-PR הפתוחים: אף אחד לא מוסיף שימוש באחד השמות ולא נוגע באחד הקבצים (diff מול merge-base). merge-tree מול dev 7c7efc06c נקי.
flutter analyze על כל הפרויקט נקי, dart format נקי, ui_lint exit 0, וה-baseline לא השתנה.
בדיקות קשורות (49 קבצים שמייבאים את הקבצים ששונו), ענף מול df9820af5: 1219/3/3 בשני הצדדים, ואותם 3 כשלונות (תלויי root).
CI של ה-fork: run 52985297053 (ענף) מול 52985300324 (df9820af5). כל רסיס זהה, 40519 עברו ו-195 דולגו. ב-Windows 25/16.
נמצא בדרך: ברסיס 1 של הענף נכשלה פעם אחת test/utils/file/plain_text_book_off_main_isolate_test.dart, ועברה ב-retry של ה-CI. היא לא קשורה לשינוי (מייבאת רק את document_converter ו-text_encoding), ועברה 3/3 מקומית. זו בדיקה רגישה לעומס.
8 (Y-PLONI): לא רלוונטי. זו מחיקה בלבד, בלי state, בלי אירועים ובלי DB.
אין שינוי חזותי, ולכן אין צילומים.
