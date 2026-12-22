# #7194z — עדכון ספרייה: "database is locked" אחרי כיבוי מסך באמצע ההחלה

אין PR בשלב זה — ראו VERDICT.md (ANDROID-LOCAL-CHECK).

## מה נבדק
- השרשור המלא (notes/in/7194.md) ותוצאות 7194a/7194b: המדווח על 0.9.98.3 (stack ב-_runApplyIsolate שורה 1184 של התג), ה-DROP TABLE הראשון נכשל ב-SQLITE_BUSY 3 פעמים במשך ~3 דקות, והעדכון הצליח ~80 ש' אחרי הכישלון האחרון.
- **ניסוי Dart VM (חדש):** isolate_orphan_lock_probe.dart — isolate "שורש" מריץ `Isolate.run` שמחזיק טרנזקציית כתיבה; הורגים את השורש. התוצאה:
  ```
  t=1s before kill: busy(5)
  parent killed
  t~3s after kill: busy(5)
  t~5s after kill: busy(5)
  t~7s after kill: busy(5)
  t~11s after kill: free
  ```
  כלומר ה-apply היתום ממשיך עד הסוף ומחזיק את הנעילה, ואז היא משתחררת לבד — תואם לדוח.
- **נתיבי ה-bloc ב-dev (f4a5074dc):** אחרי `report(applying)` (repository:681, לפני ה-isolate) אין ביטול/איפוס/timeout/מראה שיכולים להתחיל ריצה שנייה באותו מנוע (bloc:487, :1041, :1056, :252, :309). לכן הריצה השנייה מגיעה ממנוע Flutter חדש באותו תהליך.
- **מה כבר ב-dev:** #5955 (2d708f65d) — חריגה ייעודית, הודעה ברורה (library_messages.dart:294-298) ואבחון ב-errors.txt; אין ניתוב שגוי להורדה מלאה.

## מה נשאר
להוכיח במכשיר שה-Activity/המנוע נוצר מחדש באותו pid בזמן "מחיל" (שלבים ב-VERDICT). אם כן — תיקון שורש מוצע: סימון `<db>.applying` עם pid שה-apply הבא מזהה, הודעה "עדכון קודם עדיין מסתיים ברקע" והמתנה אוטומטית לשחרור. בלי הגדרה חדשה.

Refs #7194
