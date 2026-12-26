READY
ענף: test/audit-ta3d — ראש 924910da6, קומיט אחד על upstream/dev f742cba60 (רק test/).
כותרת הקטע: בדיקות רכיבי ממשק: איחוד שתי בדיקות של לחיצה מחוץ לאזור דרך עטיפת הגלילה בגלגל
למה ענף חדש: test/audit-ta3 ו-test/audit-ta3c כבר READY+QA — לא נגעתי בהם.
מה נבדק (T3, 26.12): קריאה מלאה של המקרים החדשים ב-5 הקבצים של ta3 שנקראו קודם רק כ-diff (app_card, app_top_bar_merged_menu, links_list_selected_text_drag, middle_click_autoscroll, simple_inline_html). widgets — 2 אוחדו ל-1; השאר נשארו.
אימות: test/widgets/*_test.dart בסיס 921/0/0 → ענף 920/0/0; כיסוי 10383 = 10383; analyze/format נקיים; 28 ה-PR הפתוחים לא נוגעים בקובץ; merge-tree נקי (הענף על dev הנוכחי).
צריך QA בלתי תלוי (qa-ta3d-g) — לא T3.
