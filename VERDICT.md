READY
PR רק אחרי ש-#8306 ו-#8320 ימוזגו (כמו שכתוב ב-prbody/load-settings-fix): מול כל אחד מהם יש קונפליקט חדש באותן שורות פוקוס; הווריאנטים perf/reader-dialog-rebuild-on-8306 @ df67e23a5 ו-perf/reader-dialog-rebuild-on-8320 @ 9b017053d מכילים את ראשי ה-PR הנוכחיים (8a5066422, 636ab8ad8).
QA בלתי תלוי (00-D). ענף: perf/reader-dialog-rebuild-load-settings @ 1bbab3a8f (ללא commits של QA; dev לא זז: 2eb9b4caa).
כותרת PR: ביצועים: פתיחת דיאלוג ועדכון של שולחנות העבודה אינם בונים מחדש את כל הקוראים הפתוחים
Refs #1692 (ביצועים, אין issue שנסגר).
נכשל על הבסיס: שתי הבדיקות של reader_dialog_rebuild_test.dart נכשלות על dev ועוברות בענף.
בדיקות, 460 קבצים (כל test/text_book, test/tabs, test/workspaces, test/bookmarks + כל מי שמזכיר את מסך הספר / WorkspaceScope), -j 1:
  ענף 5,649 עברו / 2 דולגו / 0 נכשלו; בסיס 5,647 / 2 / 2 (שתי הבדיקות החדשות). (בלי 2 בדיקות QA זמניות שלי, שעברו בשני הצדדים.)
analyze + format על הקבצים שנגעו: נקיים. ui_lint --check: 0 חדשות.
merge-tree: נקי מול dev; אין קונפליקט חדש מול 7528 8156 8157 8307 8309 8314 8316-8319 8325 8335-8350; 7710/7732 מתנגשים כבר מול dev; 8306/8320 = הווריאנטים.
נקודות ה-QA של המחבר:
(1) פוקוס אחרי דיאלוג: בדיקה שלי — 3 פתיחות/סגירות ברצף מחזירות את הפוקוס לאותו node; ספר שסיים להיטען בזמן שהדיאלוג פתוח — אחרי הסגירה הפוקוס בתוכן (לא ב-scope). Flutter מחזיר את הפוקוס בעצמו ב-pop, כך שה-rebuild של dev לא היה נחוץ לזה.
(2) מעבר שולחן ולשונית הסימניות: text_book_bookmarks_navigation_test.dart ושאר test/workspaces עוברים.
(3) closure של ה-Builder: כל build של ה-State יוצר Builder חדש עם closure חדש, ולכן אין מופע ישן; רק כש-isCurrent משתנה מוחזר אותו מופע מה-build האחרון — זה נכון.
(4) WorkspaceBloc אחד לחלון (window_scope_providers.dart:208), לא מוחלף; חלון שני = bloc ומנוי משלו.
עלות לאחרים: מנוי stream אחד לקורא, fromState זול בכל פליטה; setState רק כשהנראות של הסימניות משתנה.
אין הגדרה חדשה, אין שינוי UI, אין שינוי pubspec. בדיקה ויזואלית מקומית לא נדרשת (אין שינוי פיקסלים).
