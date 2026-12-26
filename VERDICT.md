READY
QA בלתי תלוי (T1, 26.12) של test/audit-ta3d — ראש 924910da6, קומיט אחד על upstream/dev f742cba60. לא נדרשו קומיטים נוספים.
כותרת הקטע: בדיקות רכיבי ממשק: איחוד שתי בדיקות של לחיצה מחוץ לאזור דרך עטיפת הגלילה בגלגל
1. שורת האיחוד היחידה (middle_click_autoscroll_test): קראתי את שתי הבדיקות שהוסרו ואת המאוחדת — כל טענה נשמרה (המונה של onTapOutside = 1 בלחיצה בחוץ; התפריט נפתח ונסגר), ונוספה טענה (0 בלחיצה על "פתח").
   מוטציה חזרה ב-worktree של upstream/dev: middle_click_autoscroll.dart:364 ‏MouseRegion → opaque: false — בקובץ הישן שתי הבדיקות נכשלות (26/2), בקובץ החדש המאוחדת נכשלת (26/1). הקוד שוחזר.
2. אין הסרה בלי איחוד; תג issue #7949 נשאר בהערה שמעל הבדיקה (שמות הבדיקות המקוריות לא נשאו תג).
3. «מי משתמש»: MiddleClickAutoScroll עוטף את האפליקציה ב-lib/app.dart:146 — נכון.
4. test/widgets/*_test.dart (82 קבצים): בסיס 921/0/0 → ענף 920/0/0 (שוחזר; ההפרש = האיחוד). כיסוי 10383 = 10383, ‏middle_click_autoscroll.dart ‏193 = 193 (שוחזר). dart analyze — No issues; dart format — 0 changed. diff — רק test/ (קובץ אחד). הקובץ לא ברשימת ה-PR הפתוחים. merge-tree מול upstream/dev נקי.
אין החלטות פתוחות.
