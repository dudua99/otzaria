READY
QA בלתי תלוי ל-6155nt (worker 00-D). לא נדחפו קומיטים, כי לא נמצא מה לתקן.
ענף: fix/nav-pane-empty-toc-text-6155 @ 690e62663b9f7f8461bbbd703ca366787e9cf10b (2 קומיטים מעל 7ebeda0f2).
כותרת PR: תיקון issue #6155 — חלונית הניווט לא נפתחת בספר בלי תוכן עניינים. Refs #6155 (טקסט בלבד).
הוכחת כשל: empty_toc_left_pane_test.dart הועתק ל-upstream/dev 161265224. המקרה הראשי נכשל (Expected false, Actual true) ו-3 האחרים עוברים. בענף 4/4 עוברות.
שורש: ההחלטה ב-BookOpenCoordinator (shouldAutoOpenReadingLeftPane) מתקבלת לפני שתוכן העניינים ידוע. התיקון ב-TextBookBloc, במקום שבו ה-TOC כבר נטען ולפני ה-emit הראשון של Loaded. זה המקום הנכון והשינוי קטן (8 שורות lib נטו).
בדקתי את כל הקוראים: כל ה-openLeftPane שאינם fromJson/clone מבוססים על key-default-sidebar-open, ולכן אין מסלול שבו פתיחה מפורשת של החלונית נבלעת. פתיחה מחיפוש, שחזור, שכפול, CommentatorsTab.fromJson (דרך TextBookTab.fromJson) ו-preserveState לא משתנים. ToggleLeftPane אחרי הטעינה עובד כרגיל.
סוויטות (Flutter 3.50.1, text_book/bloc + tabs + utils/ui + 233 קבצים שמזכירים showLeftPane/openLeftPane/TextBookInitial/ToggleLeftPane/TextReadingSnapshot):
- ענף: 5003 עברו, 2 דולגו, 1 נכשלה.
- dev עם הבדיקה: 5004 עברו, 2 דולגו, 2 נכשלו (הבדיקה החדשה, ו-plugin_bridge_adapter_test שנכשל גם בענף בגלל root).
dart analyze ו-dart format --set-exit-if-changed נקיים על 4 הקבצים. ui_lint זהה לבסיס.
merge-tree מול upstream/dev נקי. אין קונפליקט חדש מול 117 ה-PRs הפתוחים. dev התקדם ב-72 קומיטים, ואף אחד מהם לא נוגע בקבצים שהשתנו.
מקרה קצה (לא חוסם): ספר בלי TOC שיש לו מבנה חלופי במסד (לשונית "כותרות") לא יפתח את החלונית אוטומטית. המבנים נטענים במסך אחרי Loaded. dibburim מחייבים TOC לא ריק (hasDibburimEntries), ולכן הם לא מושפעים. לא נמצא בפועל ספר כזה.
החלטות פתוחות (ב-BODY, "להחלטת המתחזקים"): לכלול גם PDF, או לסגור את האיסיו כ"לא לתיקון". Y-PLONI: "לשמור פר-ספר? לא נראה לי". התיקון לא שומר מצב לכל ספר ולא מוסיף הגדרה.
צילומים: עדיין REAL SHOTS NEEDED. פריט 6155sh בתור מכסה זאת.
