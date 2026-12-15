## מה השתנה

נבדקו קבצי הבדיקות בתיקיית `test/utils/` (שורש) ובתיקיית `navigation/`. שונו שמונה קבצים: הוסרו 6 בדיקות שהן כפילות של בדיקה מקבילה חזקה יותר באותו קובץ, וחוזקו 8 בדיקות שהיו עוברות גם כשההתנהגות נשברת (הטענות `contains`/`isNotEmpty`/`isA<Exception>` במקום ערך מדויק, ושתי בדיקות שחזרו מוקדם בפלטפורמה לא נכונה במקום לדלג).

בכל קומיט שונה קובץ בדיקות אחד ורק סוג שינוי אחד, כך שאפשר לעקוב אחרי כל שינוי ולבטל אותו בנפרד. שונו קבצים תחת `test/` בלבד.

| # | קומיט | בדיקה (קובץ, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | f9bcda4d3 | `test/utils/talmud_bavli_library_open_test.dart` — הוסרה — כפילות (2) | `utils/navigation/talmud_bavli_open_format.dart` — 15 קבצי lib מייבאים אותו, למשל `find_ref/view/find_ref_dialog.dart` | 'forcePdf גובר על הגדרת הטקסט' — אותה קריאה כמו 'בחירת PDF מפורשת: מסכת בלי מיקום נפתחת בדף 1' (שורה ~217), שמוודאת בנוסף דף 1 וניווט; 'forcePdf בלי מהדורת PDF' — אותו קלט כמו 'בחירת PDF מפורשת בלי מהדורה בספרייה' (שורה ~467); ההבדל היחיד הוא ההגדרה key-talmud-bavli-open-format שמתעלמים ממנה (talmudBavliOpensInPdf() => false) | שורה ~217, שורה ~467 | הוסרה — כפילות. מוטציה: resolveTalmudBavliPdfBook מתעלם מ-forcePdf — הבדיקות שנותרו נכשלות. |
| 2 | 5fdec496b | `test/utils/text_manipulation_test.dart` — חוזקה (3) | `utils/text/text_manipulation.dart` — 129 קבצי lib מייבאים אותו, למשל `book_common/utils/commentary_plugin_menu_entries.dart` | highLight: single word - highlights the word / single word with nikud in text / yellowBackground ציטוט שנקטע באמצע מילה — הטענות contains(...) התקיימו גם כשהפלט שגוי (המילה נמצאת בקלט). הוחלפו בהשוואה מדויקת לפלט | אין (הבדיקה נשארת כפי שהיא, ראו עמודת הסיבה) | חוזקה. מוטציה: כתיבת '</span>x' בסוף כל סימון ב-text_manipulation.dart:1739 — הישנות עוברות, החדשות נכשלות. |
| 3 | 70924c12a | `test/utils/move_directory_test.dart` — חוזקה (2) | `utils/move_directory.dart` — 2 קבצי lib מייבאים אותו, למשל `settings/dialogs/change_location_dialog.dart` | זורק Exception כשתיקיית המקור לא קיימת / כשהיעד בתוך המקור — isA<Exception>() מתקיים גם כש-FileSystemException נזרקת מהמשך הקוד (FileSystemException היא Exception), כלומר גם בלי השמירות. נוספה בדיקת הודעת השגיאה | אין (הבדיקה נשארת כפי שהיא, ראו עמודת הסיבה) | חוזקה. מוטציה: הסרת בדיקת exists ב-moveDirectory — הישנה עוברת, החדשה נכשלת. |
| 4 | 6ecfcfbd9 | `test/utils/highlight_match_policy_test.dart` — חוזקה (1) | highlight_match_policy.dart (לא נמצא) | מילה כפולה בשאילתה אינה משנה את ההכרעה — ההטענה השנייה הייתה isNotEmpty ואילו התוצאה המדויקת ידועה (['תדע']), כמו בבדיקות האחיות בקובץ | אין (הבדיקה נשארת כפי שהיא, ראו עמודת הסיבה) | חוזקה. מוטציה: computeHighlightRanges מוסיף כל טווח פעמיים — isNotEmpty עוברת, ההשוואה המדויקת נכשלת. |
| 5 | 92817e2cc | `test/utils/context_menu_target_line_links_test.dart` — הוסרה — כפילות (1) | `services/target_line_links_service.dart` — 9 קבצי lib מייבאים אותו, למשל `core/app_runtime_reset.dart` | עם onNavigateToLink נוספים שני הפריטים — אותו קלט והטענות כמו 'הפריטים מופיעים אחרי ההעתקות ולפני פתיחת הספר' (שורה ~117) שמוודאת containsAll של שני הפריטים ואת סדרם | שורה ~117 | הוסרה — כפילות. מוטציה: שינוי התווית 'מפרשים' ב-target_line_links_service.dart — הבדיקה שנותרה נכשלת. |
| 6 | 950c61dc3 | `test/utils/context_menu_optional_bloc_test.dart` — הוסרה — כפילות (1) | `utils/ui/context_menu_utils.dart` — 9 קבצי lib מייבאים אותו, למשל `pdf_book/view/pdf_commentary_panel.dart` | נבנה בהצלחה גם כשאין TextBookBloc בעץ — רק expect(entries, isNotEmpty) על אותה בנייה בדיוק שבודקות 'דווח על טעות בספר קיים בתפריט' ו'העתק את כל הפסקה קיים בתפריט' (שורות ~110, ~118), ושתיהן היו נופלות על חריגה בבנייה | אין (הבדיקה נשארת כפי שהיא, ראו עמודת הסיבה) | הוסרה — כפילות. מוטציה: buildCommentaryContextMenu מחזיר [] — שתי הבדיקות שנותרו נכשלות. |
| 7 | 8a1619b15 | `test/utils/book_format_icon_test.dart` — הוסרה — כפילות (2) | `utils/ui/book_format_icon.dart` — 10 קבצי lib מייבאים אותו, למשל `bookmarks/view/bookmark_screen.dart` | 'ספר אישי: הפורמט קובע את האייקון' ו'Markdown בספר רשמי נשאר המסמך הגנרי' — אותם זוגות (סיומת, אישי/רשמי) כבר נבדקים במטריצת הפורמטים באותו קובץ (שורה ~82) מול bookFormatIconFor ו-bookFormatIcon | שורה ~82 | הוסרה — כפילות. מוטציה: החלפת אייקון Word / ביטול ענף Markdown האישי — 9 בדיקות נכשלות, כולל המטריצה. |
| 8 | fd87e8399 | `test/utils/navigation/otzar_utils_test.dart` — חוזקה (2) | `utils/navigation/otzar_utils.dart` — 3 קבצי lib מייבאים אותו, למשל `book_common/view/book_source_dialog.dart` | שתי בדיקות checkBookExistence חזרו מוקדם (if (!Platform.isMacOS) return) ולכן עברו בלי הטענה בפלטפורמה הלא נכונה. הוחלפו בפרמטר skip כך שהן מדווחות כדולגות במקום כעוברות. | אין (הבדיקה נשארת כפי שהיא, ראו עמודת הסיבה) | חוזקה.  |

## בדיקות

הורצה כל תיקיית `test/utils` על הבסיס ועל הענף (`tool/flutter_test_in_ram.sh`, `-r json`):

| | סה"כ בדיקות | עברו | דולגו | נכשלו |
|---|---|---|---|---|
| בסיס (04dd3bb51) | 2692 | 2646 | 46 | 0 |
| ענף | 2686 | 2639 | 47 | 0 |

ההפרש (-6 בדיקות) הוא בדיוק הבדיקות המופיעות בטבלה; אין בדיקה חדשה שנכשלה. מספר הבדיקות שדולגו עלה ב-1: בדיקה של `otzar_utils` ב-Linux שחזרה מוקדם ועברה בלי להטעין דבר מדווחת כעת כדולגה.

`dart analyze` ו-`dart format --set-exit-if-changed` על כל הקבצים ששונו — נקיים. `git diff --stat` מול הבסיס מציג קבצים תחת `test/` בלבד.

הכיסוי נמדד על קבצי הבדיקות ששונו: 3375 שורות מכוסות בבסיס ו-3375 בענף.

<!-- SUITE -->
