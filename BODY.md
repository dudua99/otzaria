## מה השתנה

ארבעה קבצי בדיקות של קורא הטקסט (`test/text_book/view/`), בלי שינוי ב-`lib/`:
- `page_shape/commentary_sync_helper_test.dart` — חוזקו שתי בדיקות של `CommentarySyncHelper.glideDelta` שבדקו רק `isNotNull` כשהערך המדויק ידוע.
- `widgets/continuous_reading_paragraph_test.dart` — הוסרו 6 בדיקות שבדיקה אחרת באותו קובץ כבר בודקת את אותו דבר, עם אותן בדיקות או חזקות מהן.
- `widgets/continuous_reading_anchor_variant_test.dart` — הוסרה בדיקה אחת שכפולה בבדיקה של הקובץ הקודם.
- `widgets/link_anchor_active_test.dart` — בדיקה אחת אוחדה לתוך הלולאה שבודקת את כל הווריאנטים; הבדיקה היחידה שלא הייתה בלולאה עברה אליה.

הבדיקות הושוו לבדיקות שבאותה תיקייה ולבדיקות אחרות של אותו קוד, למשל `book_common/utils/link_anchor_*_test.dart`. בכל קומיט שונה קובץ בדיקות אחד ורק סוג שינוי אחד.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 742ea5282 | `page_shape/commentary_sync_helper_test.dart` — "מעט מעל הסף — כן זזים" | `glideDelta` — משתמש יחיד: lib/text_book/view/page_shape/page_shape_screen.dart:3171 | `expect(delta(...), isNotNull)` — הערך המדויק (2.5) ידוע | אין (בדיקות הגלילה קדימה/אחורה בודקות ערכים רחוקים מהסף) | חוזקה: `closeTo(2.5, 0.001)`. מוטציה: `return delta;` -> `return 1.0;` בשורה 51 של commentary_sync_helper.dart — הבדיקה הישנה עוברת, החדשה נכשלת |
| 2 | 742ea5282 | `page_shape/commentary_sync_helper_test.dart` — "הסף נמדד בפיקסלים ולא בשבר החלון" | כנ"ל | `isNotNull` בחלון הגבוה | אין | חוזקה: `closeTo(10, 0.001)`. אותה מוטציה |
| 3 | c124a0fbb | continuous_reading_paragraph_test.dart:26 'מקטע קצר נשאר justify — הערך מועבר כמות שהוא' | `ContinuousReadingParagraph.textAlign`, ברירת מחדל `justify` שמועברת כמות שהיא ל-RichText. קורא יחיד: `reader_line_spec.dart:421`. | אין היום בקוד הבחנה בין מקטע קצר לארוך. הבדיקה בונה פסקה בלי `textAlign` ובודקת ש-`textAlign == justify`, בדיוק כמו :202. | :202 'ברירת המחדל של textAlign היא justify' | הוסרה — כפילות. מוטציה: ברירת מחדל `start` → :202 נכשלת. מוטציה: "שורה קצרה יחידה → start" → :202 ו-:77 נכשלות. |
| 4 | c124a0fbb | continuous_reading_paragraph_test.dart:51 'מקטע ארוך משאיר justify' | כנ"ל | אותה בנייה ואותה בדיקה (`textAlign == justify`); רק הטקסט ארוך יותר. | :202; המתיחה בפועל של פסקה ארוכה נבדקת ב-:151 'פסקה רב-שורתית ב-RTL: justify מותח שורות' | הוסרה — כפילות. אותן מוטציות. |
| 5 | c124a0fbb | continuous_reading_paragraph_test.dart:577 'color: red — נצבע אדום' | `buildInlineHtmlSpans` (פירוש `style` של span). קורא: `ContinuousReadingParagraph` (`continuous_reading_paragraph.dart:314`). | אותו קלט (`<span style="color: red">`) ואותה בדיקה (`color == 0xFFFF0000`) כמו :1075. | :1075 'הדגשת חיפוש היא ערך מטמון נפרד, ושתי הגרסאות נכונות' (וגם :587, :613, :622, :631) | הוסרה — כפילות. מוטציה: התעלמות מ-`color:` → :1075 ועוד 5 נכשלות. |
| 6 | c124a0fbb | continuous_reading_paragraph_test.dart:748 'עוגן-מילה (a.link-anchor) נצבע ב-primary ובלי קו תחתון' | `buildInlineHtmlSpans`, עיצוב `a.link-anchor` כש-`hideRaisedMarkers: false` | אותו HTML, אותו `linkStyle` ואותן שתי בדיקות (צבע הקומה, בלי קו תחתון) כמו :1091, שבודקת אותן על שתי בניות. | :1091 'מחלקות עוגן שורדות את המטמון'; גם link_anchor_active_test.dart:98 | הוסרה — כפילות. מוטציה: צבע בלי גוון הקומה → :1091 נכשלת. מוטציה: קו תחתון לעוגן → :1091 נכשלת. |
| 7 | c124a0fbb | continuous_reading_paragraph_test.dart:985 'HTML שונה מפורק מחדש' | מטמון הפירוק `_parseFragmentCached` | בודקת שמונה הפירוקים הוא 2 לשתי מחרוזות שונות; :1075 בודקת את אותו מונה (2), ובנוסף את התוכן של כל גרסה. | :1075 | הוסרה — כפילות. מוטציה: פגיעה במטמון בלי התאמת מפתח → :1075 נכשלת, ועוד 21. |
| 8 | c124a0fbb | continuous_reading_paragraph_test.dart:991 'התוצאה מהמטמון זהה לפירוק טרי' | `_parseFragmentCached` | טקסט וסגנונות זהים בין בנייה טרייה לבנייה מהמטמון. :1061 משווה את הטקסט, ו-:1050 משווה את הסגנונות (גם אחרי בנייה בסגנון אחר באמצע). | :1061 'מבנה התגיות המקונן נשמר בבנייה מהמטמון'; :1050 'בנייה חוזרת אחרי סגנון אחר מחזירה בדיוק את התוצאה הראשונה' | הוסרה — כפילות. מוטציה: מהמטמון חוזר DOM עם טקסט אחר → :1061 נכשלת. מוטציה: מהמטמון חוזר DOM בלי תגיות → :1050 ו-:1061 נכשלות. |
| 9 | fff67e932 | continuous_reading_anchor_variant_test.dart:96 'עם שכבת הציור הגליף שקוף — הצבע עובר לציור המורם' | `buildInlineHtmlSpans`, גליף שקוף לעוגן כש-`hideRaisedMarkers` | עוגן לא-פעיל עם ברירת המחדל; הבדיקה רק ששקיפות הצבע היא 0. | continuous_reading_paragraph_test.dart:780 'עם שכבת הציור (ברירת המחדל) גליף העוגן שקוף ושומר recognizer' — אותה בדיקה ועוד recognizer; link_anchor_active_test.dart:165 — לכל הווריאנטים | הוסרה — כפילות. מוטציה: הסרת הצבע השקוף → :780 ו-:165 נכשלות. |
| 10 | 0209c4974 | link_anchor_active_test.dart:113 'ברירת המחדל (עם שכבה): הגליף שקוף והרקע עובר לציור המורם' | `buildInlineHtmlSpans`, סמן פעיל עם `hideRaisedMarkers` | הלולאה ב-:165 'שני המסלולים מסתירים את הגליף…' כבר בודקת לכל הווריאנטים, גם 1, ששקיפות הצבע היא 0 ושאין רקע בקריאה רציפה. הבדיקה היחידה שלא הייתה בלולאה: שסמן פעיל אינו מודגש בקריאה רציפה. | :165 | אוחדה: בדיקת המשקל בלולאה חלה עכשיו על שני המסלולים (HtmlWidget וקריאה רציפה), מול משקל הווריאנט — חזק מ-`isNot(bold)`. מוטציה: סמן פעיל מודגש בקריאה רציפה → הלולאה הישנה עוברת, החדשה נכשלת (הבדיקה שהוסרה נכשלה עליה ב-dev). |

מספרי השורות בטבלה הם של הקבצים לפני השינוי.

## בדיקות

- `test/text_book/view/page_shape/` ו-`test/text_book/view/widgets/`: בבסיס (upstream/dev 1f3cddd86) 538 עברו, 0 נכשלו, 0 דולגו; בענף 530 עברו, 0 נכשלו, 0 דולגו. ההפרש (8) הוא בדיוק הבדיקות שהוסרו; האיחוד והחיזוק לא שינו את מספר הבדיקות.
- כיסוי (`--coverage` על `test/text_book/view/widgets/`, בבסיס 1df72681d ובענף): 2790 שורות קוד מכוסות בשניהם, 0 שורות שאיבדו כיסוי. החיזוק ב-`commentary_sync_helper_test.dart` לא הסיר קריאות.
- עם המוטציות שבטבלה: הבדיקות הישנות עוברות, החדשות נכשלות; ובכל הסרה — בדיקה שנשארה נכשלת.
- `dart analyze` ו-`dart format --set-exit-if-changed` על ארבעת הקבצים: נקי.
- השינוי רק ב-`test/`; אף PR פתוח לא נוגע בקבצים. תגית ה-issue היחידה בשורות שהוסרו (#4394, בהערה) נשארת בבדיקות שבאותה תיקייה.

<!-- SUITE -->
