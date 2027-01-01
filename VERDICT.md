READY
QA של tests0101 (בדיקות בלבד, בלי שינוי ב-lib ובלי הגדרה חדשה). ענף wip/tests-0101 @ 315fbdd8f (היה 63b272ff7, ונוספו 4 קומיטים של QA, fast-forward).
כותרת PR: "בדיקות: נעילות ההורדה והייבוא בתיקייה פרטית לכל בדיקה". ‏Refs #5216.
אישרתי את חמשת התיקונים של הכותב: כשהנעילות תפוסות, ב-dev ‏+48 -8 ובענף ‏+56 -0.
ה-QA מצא עוד 2 קבצים מאותו סוג, ותיקנתי אותם:
- c23aeaad3 ‏library_replace_worker_busy_test: נכשלת כשהנעילות otzaria_seforim.db.zst.lock ו-otzaria_otzar-HB_catalog.db.zst.lock תפוסות ב-/tmp. תיקנתי עם IOOverrides, כמו ב-download_verify_progress.
- 58607d068 + 315fbdd8f ‏pr2066_review_repro_test: שתי בדיקות הביטול עוברות בלי לבדוק כלום כשהנעילה תפוסה, כי שגיאת "כבר רצה" היא גם EmptyLibraryError. הוספתי tempRootOverride ב-setUp. הוכחה: הודפס state לפני התיקון ("כבר רצה") ואחריו ("הייבוא בוטל").
- 321055c00: קומיט נפרד של dart format על pr2066 (הקובץ לא מפורמט גם ב-dev).
שיטת האיתור: הרצתי כל קובץ ב-test/empty_library וב-test/settings/dialogs לבד, ובדקתי אילו קובצי נעילה נוצרו ב-/tmp. בסוף הבדיקה לא נוצר אף אחד.
שבעת הקבצים, כשכל הנעילות המשותפות תפוסות: ‏+68 -0. ארבעה עותקים במקביל עם -j 4: ‏68/68 בכל אחד.
‏-j 1 test/empty_library + test/settings/dialogs: בענף 455/0/1, ב-dev ‏cc6608c2c ‏455/0/1. הכשל זהה (library_package_import_bloc, רק כ-root).
analyze ו-format נקיים. merge-tree מול dev ‏1c6c0fe91 נקי. לא הצלחתי לקרוא את רשימת ה-PR הפתוחים (ה-API של Otzaria/otzaria חסום בסשן). לכן בדקתי את כל ה-PR מ-#8500 והלאה דרך git, ואת perf/round-0101 ו-refactor/round-0101: אף אחד מהם לא נוגע בשבעת הקבצים.
הערה קטנה: אם מריצים את library_release_network_message עם ISSUE4941_SCREENSHOTS, הנתיב שמוצג בצילום הוא עכשיו תיקייה זמנית ולא build/issue4941-visual.
הממצא הצדדי של הכותב (PluginFileServer ותיקיית ההעלאות הקבועה) לא נבדק כאן, ונשאר להחלטה.
אין צורך בבדיקה חזותית.
