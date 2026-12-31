READY
ה-flake של plugin_disable_other_window_test.dart נסגר. השאר של הענף לא שונה.
ענף: fix/close-disabled-plugin-tabs-7883-v5 @ d0c441596 (3 קומיטים מעל 0f8cc07af). כותרת ה-PR כמו קודם: סגור את כרטיסיות התוסף לאחר השבתה או הסרה מאושרת (#7883). Fixes #7883.
שתי סיבות, שתיהן מתוקנות:
1. (העיקרית) הבדיקה הפעילה את CalendarAlertsOwner האמיתי. אחרי pluginEventsChanged התיאום שלו (getPublishedRecordsFull) פתח את מסד התוספים אחרי tearDown. נמצא מ-stack trace: קובץ .otzaria_write_probe נוצר בתיקייה הזמנית בזמן המחיקה (Directory not empty), והפתיחה דלפה לבדיקה הבאה. כך נכשלו גם "פתיחה מושהית (מיקוד)" וגם "רשימת תוספים...". התיקון בבדיקה בלבד: FakeAlertsClient לשני החלונות ול-installer שנכשל בניקוי (d0c441596). בלי שינויי זמנים.
2. השמירה ב-PluginSystemDatabase._connection: פתיחה שאינה הנוכחית אחרי resetForTests נסגרת, והקורא מקבל את המסד הנוכחי (2b033e922). בדיקה דטרמיניסטית: test/plugins/storage/plugin_system_database_reset_test.dart (6e9878fac). שער IOOverrides משהה את הפתיחה הישנה עד שהבדיקה הבאה פתחה את המסד שלה. נכשלת 3/3 בלי התיקון.
   close() במוצר: הקורא נרשם על הפתיחה לפני close(), ולכן _opening עדיין זהה כשהוא ממשיך, וההתנהגות כמו קודם. נתיב העברת האחסון (continue כש-_storageMoveReleased) נמצא לפני השמירה, ולא השתנה. בדיקות הסגירה וההעברה הקיימות (plugin_system_database_off_ui_test) עוברות.
בדקתי גם נתיב שנקבע באיחור (_dbPath של פתיחה ישנה). לא נמצאה דליפה: AppPaths קורא את השורש אחרי await, והפתיחה הישנה מקבלת את הנתיב הנוכחי. לכן לא שיניתי שם כלום.
קבלה: הקובץ הורץ 10 פעמים במקביל, עם 6 תהליכי CPU מלאים ברקע, 6 סבבים: 60/60 בלי כשל. לפני התיקון היו 6 כשלים מתוך 30. תיקון הבדיקה לבדו (בלי השמירה) עבר 30/30, והשמירה נוספה כפי שהתבקש.
flutter test -j 1 test/plugins: בענף 5549/17 דילוג/1 נכשלת. ב-0f8cc07af: 5547/17/2. ה-flake נכשל שם גם בריצה הזו. הנכשלת המשותפת היא plugin_bridge_adapter_test, שנכשלת בגלל root ונכשלת גם ב-dev.
analyze ו-format נקיים על 3 הקבצים. ui_lint exit 0. merge-tree מול dev aa70ad07f נקי. מול 59 ה-PR הפתוחים אין קונפליקט חדש.
אין הגדרה חדשה, pubspec.lock לא שונה, אין שינוי חזותי.
לבדוק ב-QA הקצר: בדיקות אחרות של PluginSystemBloc בלי alertsClient מפעילות גם הן את הבעלים האמיתי. לא נגעתי בהן, כי הן מחוץ לתחום של הפריט.
BODY.md: הסעיף של הבדיקות עודכן. הוסר ההערה FLAKY ועודכנו מספרי החבילה.
