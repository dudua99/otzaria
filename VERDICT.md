READY
עותקי rebase של #8144 ו-#7417 על dev העדכני (upstream/dev ‏7c7efc06c), בלי קונפליקט ובלי שינוי בתוכן ה-PR. לא נדחף דבר לענפי ה-PR עצמם.
- wip/rebase-8144 @ 3f217aee9 (7 קומיטים, מ-8ac5fcf7a שבסיסו 4ba95a19d)
- wip/rebase-7417 @ 16ed11c82 (2 קומיטים, מ-4111d70c5 שבסיסו 4ba95a19d)
סיבת הכשל ב-CI: בענפים הישנים אין .github/actions/seforim-engine-from-source, ובשני העותקים החדשים היא קיימת.
השוואת ה-diff לפני ואחרי: שורות ה-+/- של כל PR זהות (diff בין diff-ים ריק). range-diff: ב-#7417 שני הקומיטים "=". ב-#8144 שישה "=", ובקומיט 2 (7b286c78f) השתנה רק ההקשר: dev הוסיף `_preserveReaderItems = false;` בראש CombinedView.didUpdateWidget, והקוד של ה-PR נכנס אחרי super כמו קודם. אין ביניהם תלות, כי זה דגל של רשימת הקורא וה-PR מחליף מאזינים.
בדיקות (flutter test -j 1, קבצי הבדיקה של ה-PR וכל בדיקה שמייבאת קובץ lib שהוא נוגע בו):
- 8144: ‏+1911 ‎-2. שני ה"כשלים" הם קבצי עזר בלי main שנכנסו לרשימה (test/support/issue6516_notes_marker_fixture.dart, issue6519_commentary_host.dart). כל הבדיקות האמיתיות עוברות.
- 7417: ‏+2780 ~1 ‎-5. ארבעה קבצי עזר כאלה, ועוד plugin_bridge_adapter_test "כשל באמצע הכתיבה" (הרשאות קבצים כשהבדיקות רצות כ-root).
- dev, באותה רשימה ובלי הקבצים החדשים של ה-PR: ‏+4461 ~1 ‎-7. אותם 7 בדיוק, ואין כשל שקיים רק בענף.
flutter analyze על כל הפרויקט: No issues found בשני הענפים וב-dev. dart format: ‏0 שינויים בקבצים שנגעו בהם. ui_lint: אין הפרות חדשות.
קונפליקטים מול 82 ה-PR הפתוחים (merge-tree, רק מה שאין מול dev):
- #7417 × #8599 ב-lib/tabs/reading_screen.dart. זה ידוע, והפתרון נמצא ב-resolve-8599-x-7417.diff ב-prbody/union32-fix: המינוי ל-_tabPeek עובר לראש didChangeDependencies החדש של #8599, לפני ה-return של viewId. רק רשמתי, לא פתרתי.
- #8144 × #8391 ו-#8144 × #8606 ב-lib/text_book/view/splited_view/splited_view_screen.dart. אותו קונפליקט היה כבר בראש הישן 8ac5fcf7a, כך שה-rebase לא יצר אותו.
מה נשאר לרכז: להעביר כל ענף PR לעותק שלו (fast-forward אי אפשר, צריך החלפה בהסכמת בעל הענף או PR חדש). אחרי זה ה-CI אמור למצוא את ה-action.
