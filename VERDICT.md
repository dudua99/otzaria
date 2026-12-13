NOT READY
MAINTAINER DECISION: palmoni5 — לתקן במחולל אחרי שהוכח שהגבולות באמצע עמוד? (1) רמת פרקים ב-tocEntry עם פיצול דפים (שינוי ids/רמות ב-34 ספרים), (2) רק עותק דף במבנה ה-inherited (לא פותר את "ניווט"), או (3) מיזוג באפליקציה.
LIBRARY: Otzaria/SeforimLibrary. מאומת על v41 ועל main d54658d:
- את tocEntry בונה otzariasqlite/Generator.kt רק מתגיות <hN>. במקור של 7564 אין כותרות פרק (שורה 2 היא <h2>דף ב.</h2>, ושורות 3698/10124/11903/15216 הן <h3> של מקור).
- את שמות הפרקים יוצר InheritChaptersAltTocPostProcess כמבנה חלופי בלבד, לפי הקישורים.
- ב-34 ספרים: 278 פרקים, ב-235 מהם העוגן באמצע עמוד (טבלה ב-kamai-v41.txt). לכן פרק לא יכול להיות אב של דפים בלי לפצל דף.
- 131 המקורות ברמה 1 ב-7564 (כ-6,180 ב-34 הספרים) הם קידום מכוון ב-partitionDafs ("exactly once"). שתי בדיקות ב-InheritChaptersAltTocTest נועלות אותו.
לא הוכן patch: הבנייה דורשת את AGP 9.1.1 מ-dl.google.com, וזה חסום כאן (403). JDK 25 הותקן, אבל ה-configuration נכשל.
אין ענף קוד, אין PR, אין push למאגרי ספרייה. Refs #6980.
