NOT READY
SCOUT DONE: אין שינוי קוד ואין ענף perf/shape-3012. שום מועמד שאינו פריסת טקסט לא מגיע ל-20% מהפריים הארוך.
ה-finder תוקן: "צורת הדף" של התרחיש הקודם היא TalmudDafView, שאין לו נתונים ב-v44. תצוגת הטורים (PageShapeScreen) היא "תצוגת טורים" בתפריט "בחר תצוגה". התרחיש החדש: shape_test.dart.
חלש (cgroup, ‏40% מליבה, ‏9 דגימות לכל פעולה), dev bcaafd11b:
- פתיחת תצוגת טורים: קרה, פריים ארוך 130ms בחציון ו-197 במקסימום. חמה: 10 בחציון.
- גלילת הטורים (40 צעדי גלגלת): 143 עד 149ms בחציון, 196 במקסימום, עצירת UI כ-250ms.
פרופיל CPU מתוך האפליקציה (VM service): בגלילה הרוב הוא פריסת טקסט (‏_RenderSelectionFillParagraph.performLayout ‏13 עד 15%, ‏_NativeParagraph._layout ‏10% self) ובנייה מחדש של שורות. ה-semantics ‏(18%) קיים רק בכלי.
הפריטים הגדולים שאינם טקסט: הסרגל העליון נפרס שוב בגלילה (3.5%), ReadingExtentEstimates._refresh (‏5.1%) וטעינת הקישורים (5.5%) בפתיחה קרה. כולם רחוקים מ-20%.
"מעבר עמוד" ב-PageDown לא נמדד: שליחת מקש מתוך integration_test נכשלת ב-Null check. במקומו נמדדה חזרה ללשונית בתצוגת טורים, רק ב-normal: פריים ארוך 19 עד 25ms.
page_shape_screen.dart ו-simple_text_viewer.dart לא נגעו (יש להם PRs פתוחים).
לסקירה: למה _AdaptiveTopBarLayout נפרס בכל פריים של גלילה (3.5%).
שחזור: wip/fix-perf30-shape @ 06d457885.
