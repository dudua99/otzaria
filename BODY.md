## פיצול שני קבצים ארוכים בחיפוש

העברה בלבד. שום שורת קוד לא השתנתה, ושום שם לא השתנה.

| קובץ | לפני | אחרי | קובץ חדש | מה עבר |
|---|---|---|---|---|
| `lib/search/view/search_navigation_tree.dart` | 970 | 714 | `search_navigation_tree_rows.dart` (part, ‏259) | מחלקות הנתונים של העץ: הקטלוג, רשומות הסינון, השורות המשוטחות ואינדקס הנתיבים |
| `lib/search/view/full_text_settings_widgets.dart` | 1024 | 942 | `word_order_checkbox.dart` (‏96) | תיבת הסימון "שמור על סדר המילים המקורי" |
| `lib/search/view/full_text_settings_widgets.dart` | 942 | 728 | `fuzzy_distance.dart` (part, ‏217) | השורה של מרווח בין מילים |

- `full_text_settings_widgets.dart` מייצא את `WordOrderCheckbox`, כך שכל ייבוא קיים ממשיך לעבוד.
- קוד שיש לו רשומה ב-`tool/ui_lint/baseline.json` נשאר בקובץ המקורי. ‏baseline.json לא השתנה.
- `part` רק במקום שהקוד משתמש במחלקות פרטיות של אותו קובץ.
- ב-`docs/search_documentation.md` עודכן הנתיב של `FuzzyDistance`.

## בדיקות
- `split_check`: ‏0 שורות קוד חסרות, ‏0 שורות קוד חדשות, ‏21 שמות לפני ו-21 אחרי.
- מספר ההפניות לכל שם שעבר זהה לפני ואחרי.
- `flutter analyze` נקי, `dart format` נקי, ‏ui_lint בלי הפרות חדשות.
- 26 קבצי הבדיקה שמייבאים את הקבצים: ‏dev ‏+892, הענף ‏+892.
- CI מלא (18 jobs) על הענף ועל dev: הכל עובר.
- האפליקציה נבנתה ועלתה ב-Linux בלי שגיאות.

<!-- SUITE -->
