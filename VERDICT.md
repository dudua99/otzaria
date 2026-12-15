NOT READY
ACTIVE MAINTAINER WORK: Y-PLONI (ypl) ו-palmoni5 מעדכנים את התלויות בעצמם, והעדכון האחרון נעשה היום. זה issue של רשימת משימות לפני שחרור, ולא תקלת קוד.
- בגוף ה-issue (palmoni5): "לזכור לפני הוצאת גרסה 0.9.99 לעדכן את ההצמדה לכל הריפואים והפורקים… אין לסגור issue זה לפני הרצת הגרסה החדשה".
- Y-PLONI ‏12.12: "רוב הforks שלנו טופלו, עודכנו, ואם היה ניתן - הוחזרו למקור".
- ב-upstream/dev יש 15+ קומיטים של "תלויות" מ-10.12 עד 15.12. האחרונים:
  1b20b6096 (ypl, 15.12) עדכון sentry_flutter, flutter_svg, file_picker, flutter_local_notifications, fwfh_*.
  1a5f9bddd (palmoni5, 14.12) הצמדת pdf ו-printing לפורק.
  0a821add1, cbfcb29bf, 9a050cb50 (ypl, 11-12.12) פורקים שהוחזרו ל-pub.dev, ו-pdfrx 3.7.0.
- PR מקביל של worker היה מתנגש בעבודה הזו (pubspec.yaml/pubspec.lock) ויוצר כפילות. לכן לא נפתח ענף.
מידע לרכז (flutter pub outdated --no-transitive על upstream/dev 1b20b6096, 15.12):
- flutter_local_notifications נעול על 23.1.0, ו-23.2.0 זמין בלי לשנות את האילוצים.
- zstandard ו-zstandard_native על 1.5.0, ו-1.6.0 זמין, אבל רק אם משנים את האילוץ ב-pubspec.
- screen_retriever על 0.2.2, והאחרונה היא 0.4.2. זה עדכון major.
- material_color_utilities על 0.13.0, והאחרונה 0.13.1. הגרסה נקבעת לפי ה-SDK.
- כל השאר הם overrides מכוונים לפורקים או לגרסאות wip. ההחלטה עליהם שייכת למתחזקים.
המלצה: להשאיר את ה-issue פתוח, כמו שכתוב בו, עד הרצת הגרסה. אפשר להעביר את הרשימה למעלה ל-Y-PLONI כתזכורת.
