## מה היה שבור

בספרים שיובאו מספריא נשארו בטקסט קישורים פנימיים של ספריא, כמו שהם:
`<a data-ref="Talmud Eser HaSefirot, Section I, List of Questions on Terminology 1" href="/Talmud_Eser_HaSefirot,_Section_I,_List_of_Questions_on_Terminology_1">לשאלה</a>`.
בספרייה v43 יש 6,403 קישורים כאלה ב-5 ספרים. רובם (6,252) בתלמוד עשר הספירות, והשאר בכף החיים או"ח ויו"ד, בתוספות ב"ק ובדרשות מהר"ל.

האפליקציה צבעה את המילה בצבע קישור, הוסיפה קו תחתון וסמן יד, אבל לחיצה עליה לא עשתה דבר.
הסיבה: `HtmlLinkHandler.handleLink` מחזיר `false` לנתיב יחסי, והרינדור צובע כל `<a href>` בלי לבדוק אם אפשר לפתוח אותו.
זו לא רגרסיה, כי קישור כזה מעולם לא נתמך.

התיקון בצד הספרייה (המרה לקישור פנימי או הסרת התגית) הוא עבודה נפרדת. ה-PR הזה הוא ההגנה בצד האפליקציה, ולכן הוא Refs ולא Closes.

## התיקון

- `HtmlLinkHandler.canFollow(url)` הוא המקום היחיד שקובע אם הקורא יודע לפתוח קישור. נתמכים הקישורים שהקורא מוסיף בעצמו (`otzaria://anchor`, `otzaria://note`, `otzaria://note-marker`, `otzaria://book-note`, `otzaria://inline-link`) וכל מה ש-`handleLink` פותח: `#עוגן`, `book://`, `otzaria://open/book|pdf/…`, ו-http/https/mailto תקינים. גם `handleLink` עצמו בודק אותו.
- בסוף `TextRendererService.processText` נמחק ה-`href` מכל `<a>` שהקישור שלו לא נתמך. לפני הבדיקה מפוענחות ישויות HTML, כי סמן המקור המוזרק עובר `HtmlEscape`, שמקודד גם את `/`.
- התגית עצמה, הטקסט, העיצוב שבתוכה ושאר המאפיינים (למשל `data-ref`) נשארים, ולכן ההעתקה, הבחירה, הדגשת החיפוש והערות אישיות לא משתנות. מה שמשתנה: אין צבע קישור, אין קו תחתון, אין סמן יד, אין ריחוף ואין לחיצה.

כל מסלולי הרינדור של טקסט הספר מקבלים את הפלט של `processText`, ולכן השינוי במקום אחד מכסה את כולם:

| מסלול | דרך `processText`? | מצב |
|---|---|---|
| קורא, שורה בודדת — מסלול הספאנים (`InlineHtmlDocument`) | כן (`SmartTextWidget`) | מתוקן |
| קורא, שורה בודדת — `HtmlWidget` | כן (`SmartTextWidget`) | מתוקן |
| קורא, פסקה ממוזגת (`continuous_reading_paragraph`) | כן (`readerParagraphLine`) | מתוקן |
| תצוגה משולבת, צורת הדף (הטקסט), חלוניות מפרשים, חלונית קישורים, תצוגה מקדימה בריחוף | כן (`SmartTextWidget`) | מתוקן |
| תצורת הדף (tzurat_hadaf), הדפסה/ייצוא, תוצאות חיפוש | לא: מוצגים כטקסט נקי (`stripHtml`) | לא היה עיצוב קישור |
| עורך דיווח הטעות (`text_correction_editor`) | `prepareInlineMarkers`; קישורים שם לקריאה בלבד | ללא שינוי |
| הערות גרסה בדיאלוג הגרסאות | HTML של ספריא עם מטפל משלו | ללא שינוי |

שינוי לוואי: קישור מתוכן ספר בסכימה שלא נתמכת (`file:`, `javascript:`, `ftp:`, פעולות `otzaria://` אחרות) כבר לא מוצג כקישור. עד עכשיו, כש-`handleLink` החזיר `false`, הרינדור עוד ניסה לפתוח אותו דרך מערכת ההפעלה (`UrlLauncherFactory` ב-fwfh ו-`InlineHtmlText._handleTap`). זה תואם את הכוונה של הבדיקה הקיימת "otzaria:// actions inside book content".

בשתי בדיקות של `text_renderer_service_test` הוחלף הקישור הפיקטיבי `href="x"` ב-`href="#x"`. הבדיקות האלה בודקות סימוני sup, ו-`x` הוא עכשיו קישור שלא נפתח.

## צילומים מהאפליקציה

האפליקציה האמיתית ב-Linux ‏(Xvfb, חלון 1280x800, ‏DPR 1, ממשק בעברית), ספרייה v43 ‏(v43-20261212161059).
לפני = upstream/dev ‏e9d50c3de. אחרי = 2 הקומיטים של הענף על אותו dev.

תלמוד עשר הספירות (ספר 7502), מהשורה 612 (בשורות 616 ו-618 יש קישור כזה). לפני (משמאל): "לשאלה" חום, עם קו תחתון וסמן יד, ולחיצה לא עושה דבר. אחרי (מימין): טקסט רגיל.

![תלמוד עשר הספירות, בהיר, לפני ואחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7617-real/compare_tes_light.png)

![תלמוד עשר הספירות, כהה, לפני ואחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7617-real/compare_tes_dark.png)

שמירת שבת כהלכתה - מפתחות (קישורי `otzaria://inline-link` אמיתיים): הקישורים נשארים כמו שהם.

![שמירת שבת כהלכתה - מפתחות, לפני ואחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7617-real/compare_ssk_light.png)

מצב הווידג'טים שנרשם בהרצה: לפני, לספאן "לשאלה" היה `TapGestureRecognizer`, סמן click, קו תחתון וצבע הקישור (בהיר `#805610`, כהה `#F4BD6F`). אחרי, אין recognizer ואין קו תחתון, והצבע זהה לטקסט הרגיל (`#201B13` / `#EDE0D4`). ב"שמירת שבת כהלכתה" "כו ד" ו"יב יא-יד" נשארו קישורים בשתי ההרצות.
(בצילומי "לפני" מופיעה בפינה הודעת "אינדוקס ספרים", כי בהרצה הראשונה עוד לא היה אינדקס חיפוש. אין לה קשר לשינוי.)

## בדיקות

- בדיקה חדשה, `test/widgets/smart_text/unfollowable_link_plain_text_test.dart`: `processText` משמיט href יחסי ושומר את `book://`; במסלול הספאנים וב-`HtmlWidget` ל-"לשאלה" אין recognizer, אין קו תחתון והצבע הוא של הטקסט, ו-`book://` באותה שורה נשאר קישור. בדיקה נוספת מוודאת שהקישורים שהקורא מוסיף בעצמו (כולל סמן מקור מקודד ב-HtmlEscape) לא משתנים. ב-dev נכשלות 3 מתוך 4.
- קבוצה חדשה ב-`test/utils/text/html_link_handler_test.dart`: טבלת `canFollow` (15 קישורים נתמכים, 11 לא נתמכים).
- `flutter test -j 1` על 122 קובצי הבדיקה שמייבאים את `text_renderer_service`, `html_link_handler`, `smart_text_widget`, `continuous_reading_paragraph` או `reader_line_spec`, יחד עם כל `test/widgets/smart_text` ו-`test/utils/text`: בענף 1968 עברו, 0 נכשלו, 0 דולגו. ב-dev ‏(e9d50c3de), על אותם קבצים בלי הקובץ החדש, 1963 עברו, 0 נכשלו, 0 דולגו. ההפרש הוא 5 הבדיקות החדשות. (שני קובצי עזר ב-test, `support/issue6516_notes_marker_fixture.dart` ו-`smart_text/inline_parity_harness.dart`, אינם קובצי בדיקה והוצאו מהרשימה בשני הצדדים.)
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים שנגעתי בהם: נקיים. `dart tool/ui_lint_cli.dart --check`: תקין, אין הפרות חדשות.
<!-- SUITE -->

Refs #7617
