## מה היה חסר

הבקשה: קיצור מקשים למיקום הקודם ולמיקום הבא. palmoni5 כתב "לכאורה Alt+חץ". בדקתי על upstream/dev (f25feaa3b):

- **PDF:** הקיצור קיים. "חזרה למיקום הקודם (PDF)" (`previousPdfLocationKey`) הוא Alt+← כברירת מחדל. "מעבר קדימה למיקום הבא (PDF)" (`nextPdfLocationKey`) אפשר להגדיר בהגדרות הקיצורים, ואין לו ברירת מחדל. המסך מטפל בשניהם ב-`pdf_book_screen.dart`.
- **ספר טקסט:** אין קיצור בכלל. כפתורי החזרה והקדימה בסרגל הקורא (`LineScrollController.goBack/goForward`) קיימים, אבל אף קיצור לא מפעיל אותם. Alt+← בתוך ספר טקסט לא עושה כלום. אזורי הבחירה (SelectionArea) בולעים אותו כפעולת בחירה ריקה, כמו שקרה ל-Alt+↑/↓ (#1516).

כלומר "Alt+חץ" נכון רק ל-PDF. בספר טקסט, ששם רוב הקריאה, אין קיצור.

## התיקון

אותם שני קיצורים קיימים פועלים עכשיו גם בספר טקסט. לא נוסף מפתח הגדרה חדש.
- `KeyboardShortcuts` (המטפל הגלובלי, לצד קיצורי Alt+↑/↓ לקטעים): בכרטיסיית ספר טקסט, הקיצור של "חזרה למיקום הקודם" מפעיל `tab.lines.goBack()`, והקיצור של "מעבר קדימה" מפעיל `tab.lines.goForward()`. זו אותה פעולה כמו כפתורי החזרה והקדימה בסרגל. ב-PDF לא השתנה דבר, כי שם המסך עצמו מטפל בקיצורים.
- `passSegmentArrowsToGlobalShortcuts` (‏text_book_screen.dart) מעביר עכשיו גם את Alt+←/→ מעל אזורי הבחירה אל הקיצור הגלובלי, כמו שכבר עשה ל-Alt+↑/↓. בשדה טקסט המקשים נשארים להזזת הסמן.
- בהגדרות הקיצורים ובשמות הקיצורים הוסר "(PDF)": "חזרה למיקום הקודם", "מעבר קדימה למיקום הבא". האנגלית עודכנה ב-`settings_en.arb` והקטלוג נוצר מחדש (`dart run tool/generate_settings_l10n.dart`).

ברירות המחדל לא השתנו: חזרה = Alt+←, ולקדימה עדיין אין ברירת מחדל. אפשר להגדיר אותו בהגדרות ← קיצורי מקלדת.

Fixes #7987

## להחלטת המתחזקים

- האם לתת ל"מעבר קדימה למיקום הבא" את Alt+→ כברירת מחדל, כמו בדפדפן. השארתי אותו ריק כמו היום (גם ב-PDF). רקע: Alt+→ היה ברירת המחדל כשהקיצור נוסף (f776d3ad7, ‏10.11), ו-ypl הסיר אותה יום אחרי (394738c9d, ‏11.11, "preserve shortcuts…") — לפי הבדיקה שנוספה שם, כדי שמשתמש שכבר הקצה Alt+→ לפעולה אחרת (למשל "התאם לרוחב / לעמוד שלם") ישמור עליה בלי התנגשות. היום Alt+→ לא תפוס בברירות המחדל.

## צילומים מהאפליקציה

האפליקציה האמיתית, Linux על Xvfb, ‏1400×900, ספרייה v44. לפני = upstream/dev ‏f25feaa3b, אחרי = הענף (5eb4b6022). הגדרות ← קיצורי מקשים.

**"חזרה למיקום הקודם"** (בשורות הקיצורים; למעלה לפני, למטה אחרי)

![חזרה למיקום הקודם — לפני ואחרי](https://raw.githubusercontent.com/dudua99/otzaria/fa67b6bad87e9353fd238e752f2a6c1f1fd76e4a/crop_previous_row.png)

**"מעבר קדימה למיקום הבא"** (אין לו קיצור, ולכן הוא מופיע בחלון "בחר פעולה להוספת קיצור"; למעלה לפני, למטה אחרי)

![מעבר קדימה למיקום הבא — לפני ואחרי](https://raw.githubusercontent.com/dudua99/otzaria/fa67b6bad87e9353fd238e752f2a6c1f1fd76e4a/crop_forward_row.png)

<details><summary>המסכים המלאים</summary>

| לפני | אחרי |
|---|---|
| ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/fa67b6bad87e9353fd238e752f2a6c1f1fd76e4a/before_settings_shortcuts.png) | ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/fa67b6bad87e9353fd238e752f2a6c1f1fd76e4a/after_settings_shortcuts.png) |
| ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/fa67b6bad87e9353fd238e752f2a6c1f1fd76e4a/before_settings_forward.png) | ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/fa67b6bad87e9353fd238e752f2a6c1f1fd76e4a/after_settings_forward.png) |

</details>

## בדיקות

- `test/shortcuts/keyboard_shortcuts_test.dart` (בדיקה חדשה): בכרטיסיית ספר טקסט, Alt+← (ברירת המחדל) מוציא את היעד מהיסטוריית החזרה, ו-Alt+→ (כשהוגדר) מוציא אותו מהיסטוריית הקדימה. קיצורי הקטעים לא מופעלים.
- `test/shortcuts/reader_arrow_routing_test.dart` (9 מקרים: תצוגה רגילה, צרה ו"צורת הדף" × Linux/macOS/Windows): כשהפוקוס בתוך הספר, עטוף כמו ב-TextBookScreen, ‏Alt+← חוזר ו-Alt+→ מתקדם.
- `test/text_book/view/segment_arrows_passthrough_test.dart` (בדיקה חדשה): Alt+←/→ באזור בחירה מגיעים לקיצור הגלובלי, ובשדה טקסט נשארים לשדה.
- על upstream/dev ‏(f25feaa3b): 11 הבדיקות החדשות נכשלות (130 עוברות מתוך 141 בשלושת הקבצים). בענף: 141/141.
- 172 קובצי בדיקה (`flutter test -j 1`): כל `test/shortcuts`, וכל מי שמייבא את `keyboard_shortcuts.dart`, ‏`shortcut_validator.dart`, ‏`shortcuts_settings_tab.dart`, ‏`text_book_screen.dart`, ‏`settings/l10n` או `line_scroll_controller.dart`. הענף ממוזג מקומית עם #7995 (‏4f66af08b, Alt+↑/↓): 3006 עוברות, 2 מדולגות, 0 נכשלות. על upstream/dev ‏(f25feaa3b): 2994 עוברות, 2 מדולגות, 0 נכשלות. ההפרש = 11 הבדיקות החדשות + 1 של #7995. המיזוג עם #7995 נקי, ואין התנגשות מקשים (#7995 משתמש ב-Alt+↑/↓, כאן Alt+←/→).
- האפליקציה האמיתית (Linux, ספרייה v44), לפני מול אחרי: בספר טקסט (בראשית, תצוגה משולבת עם מפרשים בצד) קפיצה ל-600 ואז Alt+← — ב-dev נשאר ב-600, בענף חוזר ל-0; אותו דבר אחרי לחיצה בתוך הטקסט ואחרי בחירת טקסט בגרירה. Alt+→ בלי קיצור מוגדר לא עושה כלום; אחרי הגדרת Alt+→ — מתקדם חזרה ליעד. קיצור חזרה מותאם (Ctrl+Alt+←): Alt+← לבד לא חוזר, Ctrl+Alt+← חוזר. "צורת הדף" (ברכות): קפיצה ל-800 ← Alt+← ← 400. Alt+↓ (הקטע הבא) ממשיך לעבוד. בשדה החיפוש בחלונית הניווט Alt+← מזיז את הסמן (8 ← 0) והמיקום בספר לא משתנה. ב-PDF הקוד לא השתנה.
- `dart analyze` ו-`dart format` נקיים על הקבצים שנגעו בהם; `dart tool/ui_lint_cli.dart`: 0 הפרות חדשות.

<!-- SUITE -->
