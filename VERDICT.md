READY
תיקון שורה אחת בפורק Otzaria/flutter_inappwebview: ב-coveringAncestorsAt יעד TextSpan בראש נתיב הפגיעה החזיר קבוצה ריקה, ולכן תוכן שבמרכזו טקסט לא נחתך מחלון ה-HWND.
התיקון: `final target = entry.target; if (target is! RenderObject) continue;`.
מקור הבאג: 5b6a84485 (ypl, 15.11) שהחליף את isCoveredAt מ-28e0b0f79 בקבוצת אבות.
fork.patch = git format-patch של 2 קומיטים על master 06b094957 (ענף מקומי fix/hwnd-text-hit-cover-6737, ראש 9b727587a; לא נדחף לשום מקום):
  1. בדיקת אימות: תוכן שבמרכזו טקסט אינו נחתך מחלון HWND (Otzaria/otzaria#6737)
  2. תיקון: תוכן שבמרכזו טקסט לא נספר ככיסוי — TextSpan בנתיב הפגיעה החזיר קבוצה ריקה (Otzaria/otzaria#6737)
כותרת ל-PR בפורק: כותרת קומיט 2.
בדיקות חבילת windows: לפני התיקון 278/2 (שתי החדשות נכשלות, אין clip); אחרי 280/0 ב-Flutter 3.47.9 וגם 3.50.1; הבסיס בלי שינוי 277/0.
נוספה גם בדיקה שלילית: טקסט בתוך IgnorePointer בלי רקע עדיין לא נחתך (עוברת לפני ואחרי).
analyze: 4 הערות info קיימות בקובץ, אותן בבסיס; format נקי.
באפליקציה, ענף fix/nav-rail-tooltip-above-plugin-6737 (e40d1c502), nav_rail_item_test.dart ב-Flutter 3.50.1:
  - pin הנוכחי d56dcc4eb: 10/2. pin + שורת התיקון בלבד: 13/0.
  - פורק 06b094957: 11/2. פורק 06b094957 + התיקון (9b727587a): 13/0.
  (הוחלף זמנית ה-lib ב-pub-cache ושוחזר.)
הצעד הבא (מתאם): לפתוח PR בפורק עם fork.patch, ואחרי המיזוג לעדכן את ה-ref בכל ה-overrides בענף האפליקציה.
נשאר לבדוק ב-Windows עם FLUTTER_INAPPWEBVIEW_WINDOWS_FORCE_HWND=1: הבועה נראית מעל תוסף פתוח. אין צילומים: ב-Linux אין שכבת HWND.
לא נוספה הגדרה.
