READY
ענף test/audit-core-windowing-ta11-11, ראש 985863015 (בסיס upstream/dev c9c41a09b)
כותרת PR: בדיקות core/windowing: חיזוק בדיקות ביטול שחרור מעל חלון המקור
ספירות: חוזקו 4, הוסרו 0. test/core/windowing (30 קבצים): 270/2/0 בבסיס ובענף; כיסוי: 0 שורות אבדו.
ממצא: הביטול בשורה 406 של cross_window_tab_drag.dart לא היה מוגן בשום בדיקה (מחיקתו לא הפילה אף אחת מ-87 הבדיקות).
