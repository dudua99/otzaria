READY
QA בלתי תלוי ל-ta2-9. לא נדרשו קומיטים: הענף test/audit-plugins-view-ta2-9 נשאר ב-634455dc4 (5 קומיטים מעל dev 04dd3bb51).
כותרת PR: בדיקות plugins/view: הסרת כפילויות וחיזוק בדיקות חלשות
4 שורות, נבדקו כולן במוטציה (מוחזרו אחרי כל אחת):
- חיזוק webview_environment_holder: override=value??false — הישנה עוברת, החדשה נכשלת.
- הסרה מ-plugin_tab_page_entrypoint: if(!exists)→if(false) — נכשלות הבדיקה המקבילה ב-:847 וגם זו שהוסרה. השלב הראשון של :847 זהה לבדיקה שהוסרה ([false,false], אותן טענות).
- הסרה מ-plugin_drop_zone: החלפת טקסט החיווי — נכשלת :161 ("סיום הגרירה מנקה") וגם זו שהוסרה.
- חיזוק plugin_search_field_actions: האזנה תמידית ל-_conditions (שורה 203) — הישנה עוברת, החדשה נכשלת.
- "מי משתמש היום": isRuntimeAvailable ב-plugin_tab_page.dart:1135 וב-plugin_background_host.dart:233; PluginSearchFieldActions ב-find_ref_dialog.dart:1410 — נכון.
ספירות (Flutter 3.50.1, ‏test/plugins/view/): ענף 645 עברו / 4 דולגו / 0 נכשלו; dev ‏647 / 4 / 0. ההפרש = 2 ההסרות.
analyze נקי. format נקי בראש הענף ב-3.50.1. קומיט הפורמט הנפרד תקין: dev לא מפורמט בקובץ הזה.
רק test/ השתנה. אין תגיות issue בשורות שהוסרו. הקבצים לא ברשימת ה-PRs הפתוחים.
קונפליקטים: merge-tree מול dev 1b20b6096 נקי. ‏PR #7405 (חדש, פתוח) נוגע ב-plugin_tab_page_entrypoint_test.dart — המיזוג עם הענף נקי, בלי קונפליקט.
אין החלטות פתוחות. אין שינוי חזותי.
