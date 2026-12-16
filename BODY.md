## מה השתנה
- בדיאלוג החיפוש נוסף כפתור "איפוס חיפוש". זה כפתור אייקון בלבד בתוך שדה החיפוש, ליד כפתור ההיסטוריה. הוא בנוי מאותו רכיב (`OtzariaSearchFieldButton`) ובאותו גודל (40×40). ה-tooltip הוא "איפוס חיפוש", בלי הסבר ארוך.
- הכפתור מוצג רק כשסינון הספרים (קטגוריות, טווח או ממדים) או אפשרויות החיפוש שונים מברירת המחדל השמורה. אפשרויות החיפוש הן אפשרויות המילים, האפשרויות לכל מילה, המרווח, סדר המילים, טווח הקרבה ומצב ההתאמה.
- לחיצה מחזירה את הסינון ל"כל הספרים" ואת האפשרויות לברירת המחדל. **מילות החיפוש נשארות.** אין הגדרה חדשה.
- אין לוגיקה כפולה. הפעולה "חזרה לברירת מחדל" שבתפריט "ברירות מחדל לחיפוש" הייתה פונקציה פנימית ב-`_buildDefaultsMenu`. היא הועברה לשיטה `_resetOptionsToDefaults`, וגם התפריט וגם הכפתור משתמשים בה. איפוס הסינון עובר דרך `_onScopeChanged`, אותו מסלול של בחירה בבורר הטווח, ולכן הוא נשמר גם בהעדפות הטווח.
- החיפוש מתעדכן כמו היום. בחיפוש חדש מהספרייה מתבצעת הרצה חוזרת (`RerunSearch`), כמו ב"חזרה לברירת מחדל". בעריכת חיפוש או בחיפוש בתוך ספר השינוי נכנס לתוקף בלחיצה על "חפש" או "עדכן חיפוש", כמו כל שינוי סינון בדיאלוג.
- בחיפוש מקורב אין אפשרויות מילה, ולכן שם הכפתור מאפס רק את סינון הספרים. במצב החכם שדה החיפוש הזה לא מוצג.
- בחיפוש בתוך ספר אין בורר סינון. לכן שם הכפתור מאפס רק את אפשרויות החיפוש, לפי ברירות המחדל של חיפוש בתוך ספר, ולא נוגע בסינון השמור של חיפוש הספרייה.
- המחרוזת "איפוס חיפוש" נוספה ל-`settings_en.arb` ("Reset search") ולקטלוג שנוצר ממנו.

### מה השתנה מהגרסה הקודמת של ה-PR
לפי ההערות כאן: Y-PLONI כתב שהצ'יפ "איפוס סינון" לא מתאים לכפתור שלידו ושהמסך לא מסודר. Nathaniel-260 ביקש כפתור אייקון בלבד בתוך שורת החיפוש, עם tooltip קצר "איפוס חיפוש".
- הצ'יפ הוסר משורת "איפה ואיך" שמתחת לשדה. השורה חזרה להיות כמו ב-dev: "סינון לפי ספר או מחבר" ופקד המרווח.
- הכפתור עבר לתוך השדה, ככפתור אייקון בלבד עם tooltip קצר.
- המחרוזות "איפוס סינון" וההסבר הארוך הוסרו מהקטלוג.
- הלוגיקה (מתי הכפתור מוצג ומה הוא מאפס) לא השתנתה. שאר הדיאלוג לא שונה.

## צילומים מהאפליקציה
זו האפליקציה האמיתית: build של Linux על Xvfb, ספרייה v41 עם אינדקס החיפוש שלה, חלון 1280×800, ממשק בעברית. BEFORE = הגרסה הקודמת של ה-PR (a3e3d6687, הצ'יפ), AFTER = ראש הענף (1d775e122). בכל הצילומים הוקלד "בראשית ברא".
בכל תמונה משווה: למעלה BEFORE ולמטה AFTER. זו רצועה מהדיאלוג שכוללת את שדה החיפוש ואת השורה שמתחתיו.

| מצב | בהיר | כהה |
|---|---|---|
| ברירת מחדל: אין כפתור | ![](https://raw.githubusercontent.com/dudua99/otzaria/4ddc507d525b5a922b685b48d4eacfe92a6a2ceb/cmp_defaults_light.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/4ddc507d525b5a922b685b48d4eacfe92a6a2ceb/cmp_defaults_dark.png) |
| סינון תנ"ך ו"קידומות דקדוקיות": הכפתור מופיע בשדה | ![](https://raw.githubusercontent.com/dudua99/otzaria/4ddc507d525b5a922b685b48d4eacfe92a6a2ceb/cmp_filtered_light.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/4ddc507d525b5a922b685b48d4eacfe92a6a2ceb/cmp_filtered_dark.png) |
| ריחוף על הכפתור: tooltip | ![](https://raw.githubusercontent.com/dudua99/otzaria/4ddc507d525b5a922b685b48d4eacfe92a6a2ceb/cmp_hover_light.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/4ddc507d525b5a922b685b48d4eacfe92a6a2ceb/cmp_hover_dark.png) |
| אחרי לחיצה: הסינון והאפשרות התאפסו, והמילים נשארו | ![](https://raw.githubusercontent.com/dudua99/otzaria/4ddc507d525b5a922b685b48d4eacfe92a6a2ceb/cmp_after_click_light.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/4ddc507d525b5a922b685b48d4eacfe92a6a2ceb/cmp_after_click_dark.png) |

צילומי החלון המלאים: [after_filtered_light](https://raw.githubusercontent.com/dudua99/otzaria/4ddc507d525b5a922b685b48d4eacfe92a6a2ceb/after_filtered_light.png) · [after_hover_light](https://raw.githubusercontent.com/dudua99/otzaria/4ddc507d525b5a922b685b48d4eacfe92a6a2ceb/after_hover_light.png) · [after_filtered_dark](https://raw.githubusercontent.com/dudua99/otzaria/4ddc507d525b5a922b685b48d4eacfe92a6a2ceb/after_filtered_dark.png) · [after_hover_dark](https://raw.githubusercontent.com/dudua99/otzaria/4ddc507d525b5a922b685b48d4eacfe92a6a2ceb/after_hover_dark.png)

## להחלטת המתחזקים
- האייקון הוא `FluentIcons.arrow_reset_24_regular`, כמו ב"חזרה לברירת מחדל" שבתפריט ובשאר כפתורי האיפוס באפליקציה. ב-otzaria_icons אין אייקון איפוס.
- Refs ולא Closes: ב-#7145 התבקש איפוס של כל החיפוש, כולל המילים. כאן המילים נשארות, לפי Nathaniel-260. אם זה מספיק כדי לסגור את ה-issue, אפשר לשנות ל-Closes.

Refs #7145

## בדיקות
- `test/search/search_dialog_reset_filter_test.dart` (4 בדיקות):
  - בברירת המחדל הכפתור לא מוצג.
  - סינון ממדי מציג אותו בתוך `EnhancedSearchField`, כאייקון בלי טקסט ועם ה-tooltip "איפוס חיפוש". לחיצה מנקה את הסינון ומשאירה את המילים.
  - שינוי של מרווח, סדר ואפשרות מילה מציג אותו. לחיצה מחזירה את כולם לברירת המחדל ומשאירה את המילים.
  - בחיפוש בתוך ספר, סינון ממדי שמור של הספרייה לא מציג אותו, והסינון נשאר שמור.
  
  בדיקת המיקום החדשה נכשלה על הגרסה הקודמת של ה-PR (a3e3d6687) ועוברת על הענף: 4/4.
- `flutter test -j 1` על test/search, test/semantic_search/semantic_search_dialog_test.dart, test/settings/l10n ו-mac_edit_menu_english_labels_test:
  - בענף: 1855 עוברות, 4 מדולגות, 0 נכשלות.
  - ב-upstream/dev ‏4a51d40eb: 1860 עוברות, 4 מדולגות, 0 נכשלות.
  
  ההפרש מוסבר לפי שמות הבדיקות: בענף יש 4 בדיקות חדשות. ב-dev יש 9 בדיקות שנוספו אחרי נקודת ההסתעפות: 7 ב-search_navigation_tree_sticky_header_test ו-2 ב-magic_dictionary_downloader_test.
- בדיקה נוספת (QA בלתי תלוי) על סוויטה רחבה יותר: test/search, ‏test/settings/l10n וכל קובץ בדיקה שמייבא את `search_dialog.dart`, `enhanced_search_field.dart`, `otzaria_search_field_button.dart` או את הקטלוג (168 קבצים):
  - בענף 1d775e122: ‏2575 עוברות, 4 מדולגות, 0 נכשלות.
  - ב-upstream/dev ‏4a51d40eb: ‏2575 עוברות, 4 מדולגות, 0 נכשלות.

  המספרים זהים במקרה. בענף יש 4 בדיקות חדשות ב-search_dialog_reset_filter_test. ב-dev יש בדיקות שנוספו אחרי נקודת ההסתעפות, ב-library_search_results_grid_test וב-magic_dictionary_downloader_test.
- `dart analyze` נקי. `dart format` נקי על כל הקבצים שנגעו בהם. `ui_lint`: exit 0, בלי חריגות חדשות. הקטלוג תואם ל-`generate_settings_l10n`, גם אחרי מיזוג עם upstream/dev הנוכחי.
- `git merge-tree` מול upstream/dev הנוכחי (4a51d40eb) נקי. מול כל 113 ה-PRs הפתוחים האחרים אין קונפליקט חדש.

<!-- SUITE -->
