READY
QA קצר ובלתי תלוי של 3 הקומיטים של close7883f בלבד (6e9878fac, 2b033e922, d0c441596). לא נמצאה בעיה, לא נדחפו קומיטים.
ענף: fix/close-disabled-plugin-tabs-7883-v5 @ d0c441596. כותרת ה-PR: סגור את כרטיסיות התוסף לאחר השבתה או הסרה מאושרת (#7883). Fixes #7883.
נכשלת לפני התיקון: plugin_system_database_reset_test.dart נכשלת 3/3 על lib של 0f8cc07af (Expected true, Actual false) ועוברת בענף.
השמירה ב-_connection נבדקה מול כל מי שמשנה את _opening או את _database: קוראים מקבילים על אותה פתיחה (השני מקבל את אותו מסד, כי _database==opened), close() (מחכה לפתיחה ועוד תור, ולכן הקוראים כבר קבעו את המסד, וההעברה עוברת ב-continue לפני השמירה), _readFailed (אחרי הצלחה בלבד, כש-_opening כבר null). הענף opened.close() מגיע רק אחרי resetForTests. אין שינוי התנהגות במוצר.
ה-flake: 4 ליבות + 4 תהליכי CPU מלאים, 10 ריצות במקביל × 3: בענף 30/30. ב-0f8cc07af: 28/30 (2× "פתיחה מושהית שנשלחה לפני סגירה לא חוזרת (מיקוד: false)").
flutter test -j 1 test/plugins: בענף 5549/17 דילוג/1 נכשלת. ב-0f8cc07af (עם בדיקת האיפוס החדשה שהועתקה) 5547/17/3: בדיקת האיפוס, ה-flake (הפעם "הסרה שאושרה להתקנה קודמת...") ו-plugin_bridge_adapter_test. plugin_bridge_adapter נכשלת בשניהם (הרצה כ-root).
dart analyze ו-dart format נקיים על 3 הקבצים. ui_lint exit 0.
merge-tree מול dev aa70ad07f נקי (dev כבר בתוך הענף). מול 61 ה-PR הפתוחים: אין קונפליקט חדש לעומת dev.
הערה, לא חוסמת: עוד כ-30 קבצי בדיקה בונים PluginSystemBloc בלי alertsClient. רובם עם מאגר מדומה. השמירה החדשה במסד מונעת גם שם דליפה של פתיחה אחרי resetForTests. אין צורך לגעת בהם ב-PR הזה.
אין הגדרה חדשה, pubspec.lock לא שונה, אין שינוי חזותי (אין צורך בבדיקה חזותית).
BODY.md: הגוף של close7883f-fix, עם שורת אימות של ה-QA ומספר ה-PR הפתוחים מעודכן ל-61.
