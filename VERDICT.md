READY (check, no code)
stack0101b: כל 19 ה-PRs מוזגו על dev ‏0f5df3b1c, בסדר של ההערה, ב-wip/stack0101b @ 35e465e8f6. אין קונפליקט באף מיזוג.
flutter analyze על הערימה: No issues found. ui_lint: 0 חדשות.
הסוויטה המלאה רצה פעם אחת על הערימה (‎-j 4): 42,877 עברו, 27 נכשלו, 456 דולגו, ב-16 קבצים.
16 הקבצים הורצו שוב על הערימה ועל dev (‎-j 2): 779/27/5 בשניהם, אותן 27 בדיקות (diff ריק). אין בדיקה שנכשלת רק כשה-PRs יחד.
רוב הכישלונות הם של הסביבה: root (app_paths, library_update_repository, file_sync, verified_artifact ועוד) וכלי שחרור (release_packaging, linux_split_update_packages, release_draft_upload). את הסיבה של plugin_bridge_adapter ושל wal_fallback_connection לא בדקתי. שתיהן נכשלות אותו דבר גם על dev.
#8741 משנה את pubspec.yaml ו-pubspec.lock (pdfrx 3.9.1). pub get --enforce-lockfile על הערימה עבר.
כדי להריץ את הסוויטה כאן היה צריך libgtk-3-dev (super_native_extensions בונה gdk-sys). זה עניין של הסביבה, לא של הקוד.
מגבלה: הסוויטה המלאה של dev לא רצה. ההשוואה מול dev נעשתה על כל הקבצים שנכשלו.
אין PR, אין תגובות, לא נדחף דבר לענפי PR.
