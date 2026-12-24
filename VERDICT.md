READY
p24-screens — סריקה + מימוש של רווח אחד: בחירת יום בלוח השנה.
ענף: perf/calendar-select-p24-screens @ 5eea0cedfbe900f76330b343345031c6befe6bf5 (מ-upstream/dev 4d8293300), 2 קומיטים:
  20a60f5bd בדיקה: בחירת יום בלוח החודש בונה מחדש את כל 42 התאים  (נכשלת על dev: Expected 2, Actual 42)
  5eea0cedf ביצועים: בחירת יום בלוח השנה בונה מחדש רק את שני התאים שהבחירה עוברת ביניהם
כותרת PR: ביצועים: בחירת יום בלוח השנה בונה מחדש רק את שני התאים שהבחירה עוברת ביניהם
שורות lib נטו: +27 (‏62+/35−, ‏3 קבצים).

מועמדים שנבדקו (בניות = debugOnRebuildDirtyWidget, ‏1400×900, חציון 5 ריצות; זמן = מצב debug של flutter_test, יחסי ורועש):
| פעולה | לפני | אחרי | הכרעה |
|---|---|---|---|
| לוח שנה: בחירת יום ×4 | 10,014 בניות (תאים 3,092) | 6,812 (תאים 184) | התקבל: ‎−32% בניות, ‎~−28% זמן |
| לוח שנה: פתיחה | 5,423 | 4,660 | ‎−14% (תופעת לוואי: פליטות האתחול שמשנות רק זמנים/בחירה) |
| לוח שנה: חודש הבא ×4 | 15,568 | 15,905 | ‎+2.2%: ‏Builder אחד לתא (42 למעבר) + 2 תאים בחודש היוצא בזמן ה-fade; בזמן לא נמדד הבדל |
| הגדרות: פתיחה / מעבר 4 לשוניות | 1,429 / 5,332 (test/perf) | — | נדחה: settings_screen.dart ו-settings_tab_scroll_view.dart ב-#8046 |
| חיפוש בהגדרות | טקסטים מנורמלים כבר במטמון (Expando) | — | אין מה לחסוך |
| מסך הכלים | הפאנל לא בנוי כשהוא סגור (deferChildBuildOnOpen) | — | אין מה לחסוך |
| שולחנות עבודה: פתיחה/מעבר | GridView.builder עצל; השמירה = p24-persist (נדחה) | — | אין מה לחסוך |
| הערות אישיות | טעינה בדפים (_loadMore); המסך ב-#8027 | — | נדחה |
| היסטוריה / סימניות | המסכים ב-#8046 / #8022 | — | נדחה (perf-avoid) |
| תפריט לחיצה ימנית | reader_context_menu.dart ב-#3036 | — | נדחה (perf-avoid) |
| לוח שנה: אירועים ליום | eventsForDate כבר במטמון לפי זהות state.events | — | אין מה לחסוך |

בדיקות: test/tools/calendar + test/design_system/responsive/personal_tools_responsive_test.dart ‏-j 4: ‏945 עברו, 12 דולגו, 0 נכשלו. flutter analyze (כל הפרויקט): נקי (מלבד קובץ המדידה המקומי שלא נדחף). dart format על הקבצים שנגעתי: נקי. ui_lint --check: תקין (0 חדשות; שם הפונקציה buildDayCell נשמר כדי שה-baseline לא ישתנה).
התנגשויות: merge-tree מול #8113 (היחיד שנוגע ב-calendar_screen.dart): נקי. calendar_day_cell.dart ו-calendar_main_panel.dart לא ברשימת perf-avoid.
אין שינוי UI/טקסט/הגדרות/pubspec. ‏Refs #1692.
שחזור המדידה: קובץ המדידה calendar_probe_test.dart.txt בענף הזה → להעתיק ל-test/zz_local/calendar_probe_test.dart ולהריץ flutter test test/zz_local/calendar_probe_test.dart (שורות PERF), על upstream/dev ועל הענף.
