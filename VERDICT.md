READY
סבב 2 של #7715. מחליף את #7748, שנסגר בסקירה של Y-PLONI.
ענף: fix/close-emptied-window-7715-r2 @ bb425e9ea1f7d9fd36ae0959cf8be97e488b4a67. הענף בנוי מהראש הישן e7a52f166, ועליו מיזוג upstream/dev 1ac6201a7 (בלי rebase), ועוד 3 commits:
  86eb09830: בדיקות. 2 התרחישים מהסקירה ובדיקת מסלול אמיתי נוספת. כולן נכשלות על הראש הישן.
  3b1cfd212: פורמט, dart format על view_window_close_flow.dart (typedef בלבד).
  bb425e9ea: התיקון.
כותרת ה-PR: תיקון issue #7715 — סגירת חלון שהתרוקן מותנית בחלון וב-TabsBloc המקוריים
התיקון:
- requestClose({onlyIf}) מעביר את התנאי דרך closeHandler אל ViewWindowCloseFlow.run({onlyIf}).
- התנאי נבדק אחרי כל המתנה: תור, isLast, אישורים, flush. הבדיקה האחרונה רצה ממש לפני endSession ו-destroy.
- התנאי מתקיים רק כשאותו entry רשום, ה-bloc לא נסגר, הרשימה ריקה ואין פתיחה ממתינה (TabsBloc.hasPendingOpens החדש).
- אין timeout ואין השהיה.
בדיקות:
- 3 הבדיקות החדשות נכשלו על הראש הישן: closeRequests 1 במקום 0, ושני מקרים של destroyed true במקום false. אחרי התיקון 4/4 עוברות.
- סבב 1: in_process_tab_drop_test ו-tab_context_menu_test עוברות, 55/55 יחד עם הקובץ החדש.
- סוויטות test/core/windowing, test/navigation ו-test/tabs (-j 1): בענף 2193 עברו, 2 דולגו, 1 נכשלה. ב-base 2181 עברו, 2 דולגו, 1 נכשלה. הבדיקה שנכשלה זהה בשניהם: navigation_repository_test "מסד שאינו קריא", בעיית סביבה כי הבדיקות רצו כ-root.
- flutter analyze מלא: No issues found. format נקי. ui_lint --check: 0 חדשות.
קונפליקטים: merge-tree מול 64 ה-PR הפתוחים, ובהם #7417 ו-#7074, לא מראה קונפליקט חדש. אף PR לא נוגע ב-closeHandler, ב-requestClose או ב-removeMovedTabs.
אין הגדרה חדשה ואין שינוי חזותי מעבר לסבב 1, ולכן אין צילומים חדשים.
WINDOWS-LOCAL-RECHECK: בחלון משני עם כרטיסייה אחת, לגרור אותה לרצועה של הראשי ולבדוק שהחלון נסגר. לחזור על זה עם "העבר לחלון קיים" ועם "העבר לחלון חדש". לבסוף לגרור את הכרטיסייה ולשחרר אותה על שולחן העבודה: החלון אמור להישאר פתוח.
