PARTIAL
ענף: perf/search-field-caret-btn-widgets @ 84b98d644 (מעל upstream/dev 33c88bb0f). 3 commits: 362b1e037 בדיקות ספירה (נכשלות על dev), dcd3d47a6 התיקון, 84b98d644 פורמט של קובץ הבדיקה.
כותרת PR: ביצוע: שדות חיפוש נבנים מחדש רק כשהטקסט השתנה, לא בהזזת סמן או בחירה. Refs #1692.
הממצא: המאזינים לבקר הטקסט ב-OtzariaSearchField, ב-ItemsListView וב-SelectionDialog בנו מחדש בכל הודעה של הבקר, גם בהזזת סמן ובבחירה. ב-ItemsListView זה דירוג וקיבוץ מחדש של כל הרשימה. lib: ‏11 שורות נטו.
מספרים באפליקציה האמיתית (Linux profile, Xvfb, v44 + אינדקס, 5 הפעלות לכל צד, n=15, חציון):
- normal, היסטוריה עם 200 רשומות, הזזת סמן: בניית פריים 24.1 ← 1.9 ms, תגובה 362 ← 143 ms, ווידג'טים 3,851–12,176 ← 1,501–1,521.
- normal, בחר הכל: ‏25.6 ← 2.0 ms, תגובה 360 ← 160 ms.
- normal, לחיצה בשדה של הספרייה: 1,928 ← 1,893 ווידג'טים. הרווח קטן, כי שינוי הפוקוס עדיין בונה את השדה.
- weak: ‏95.1 ← 75.7 ms (הזזת סמן), ‏103.7 ← 93.3 ms (בחר הכל). זה לא חד-משמעי: ב-setup נפתח ספר, וב-weak בניית השורות שלו (SmartTextWidget=108–144) נמשכה לתוך חלון המדידה בשני הצדדים. התרחיש תוקן (בלי ספר פתוח) ב-wip/fix-btn-widgets, אבל לא הורץ שוב כי לא נשאר זמן. צריך למדוד weak מחדש עם ‏btn-widgets/widgets_test.dart מה-wip, ‏5 הפעלות לכל צד.
איכות: כל מה שמוצג תלוי בטקסט בלבד ועדיין מתעדכן. הזזת סמן ב-ItemsListView עדיין מנקה את השורה הממוקדת (יש בדיקה). אין cache חדש, ואין קריאות DB.
בדיקות: 274 קובצי בדיקה שמייבאים את הקבצים שהשתנו או קבצים שמייבאים אותם (‏flutter test -j 1): בענף 5,941 עברו, 0 נכשלו, 9 דולגו. על dev ‏5,938 / 0 / 9. ההפרש הוא 3 הבדיקות החדשות.
analyze, format ו-ui_lint נקיים (0 חדשות). merge-tree מול #8046 (נוגע ב-items_list_view) נקי. pubspec לא השתנה.
קבצים: FILES.tsv. כל lib/widgets נקרא (146 קבצים, 37,115 שורות, בלי commentary). lib/utils, lib/models, lib/data/cache ו-ui_snack לא נקראו (131 קבצים, 36,586 שורות). להמשיך מ-lib/core/ui_snack.dart ואז lib/utils.
ACTIONS.tsv: נמדדו 4 פעולות. 469 התאמות של handlers ב-lib/widgets נבדקו בקוד בלבד.
next (מועמדים מהקריאה, לא נמדדו; הפירוט ב-cands_part1-3.md ב-wip):
- link_preview_overlay.dart:440: ‏setState על כל פריים גלילה, ובונה מחדש את תוכן התצוגה המקדימה (stripHtml + regex).
- packages/otzaria_context_menu menu_rows.dart:27: ‏Typography.material2021 נבנה בכל שורת תפריט.
- font_dropdown_field.dart:62: כל תפריט הגופנים נבנה בכל build של השדה הסגור.
- app_dropdown_field.dart:112: מדידת רוחב של כל התוויות בכל build.
- indexing_warning.dart:152: ‏buildWhen בונה את הבאנר מחדש על כל ספר שאונדקס.
- overflow_tooltip_text.dart:137 ו-PanelTab.labelFits: ‏TextPainter נוסף בכל שינוי רוחב (גרירת חלונית).
- context_overlay_panel.dart:170: חלונית סגורה נשארת פעילה ב-opacity 0 (בלי Offstage/TickerMode).
- scrollable_positioned_list_scrollbar.dart:168: ‏setState על כל פריים גלילה בקורא.
פקודות לשחזור: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/widgets_test.dart --cpu normal|weak --data real --runs 5 --warm 2 --count-builds --out <f>.tsv (התרחיש ב-wip/fix-btn-widgets:btn-widgets/widgets_test.dart; הכלים מ-perf/action-probe-btn f1509e686).
