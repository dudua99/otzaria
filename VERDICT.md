LIBRARY-PATCH: האותיות (א),(ב) בתוך תשובות רש"י אינן במקור (ספריא, מהדורת ניו יורק 1943). הן נוספות בבנייה שלנו (SeforimLibrary sefariasqlite).
MAINTAINER DECISION: לתקן רק את תשובות רש"י (אפשרות א), או את כל 48 ספרי השו"ת במבנה Seif+"פסקה" (אפשרות ב)? אפשרות ב הופכת את מה שנשמר ברדב"ז ב-#6106.
- ספר 5738 ב-v43: 382 תשובות, 130 מהן מרובות פסקאות, 339 שורות עם "(אות) " שנוספה. בטקסט של ספריא אין אף אות. דוגמה להתנגשות: לט,3 "(ג) (ב) וששאלתם".
- שורש: SefariaBookPayloadReader.recursiveSections. prefixesLeaf אמת לכל עלה שאינו Integer. החריג "פסקה" מ-05252649 חל רק על Integer, וכאן הכתובת היא [Siman, Seif].
- אפשרות א (מומלצת, fix-7556-narrow.patch): d76ab706 בדיקה → b7d98b4c תיקון, על SeforimLibrary main 1ccca151. משנה 339 שורות; מזהי השורות לא זזים.
- אפשרות ב (fix-7556-general.patch): 32a61b21 → b5322d26. כ-36,600 שורות ב-48 ספרים (seif_paragraph_books_v43.tsv). 14 בדיקות רדב"ז (#6106) נכשלות.
- בדיקות :sefariasqlite:jvmTest: ב-main 1267/1267; הבדיקה החדשה נכשלת על main (1/2). א: 1269/1269. ב: 1254/1268.
- לא נדחף דבר לריפו של Otzaria. אחרי המיזוג נדרש relink בבנייה הבאה.
- סביבה: local_workarounds.diff (בלי Android, stub ל-@Stable) רק להרצה מקומית.
