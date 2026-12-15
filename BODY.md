## החלטה פתוחה
ב-#7145 התבקש כפתור אחד שמאפס את כל החיפוש. Nathaniel-260 דחה איפוס של מילות החיפוש (לעתים קרובות רוצים את אותו חיפוש עם סינון אחר) ואישר את הרעיון של פקד "איפוס סינון" שמאפס רק את הסינון והאפשרויות. Y-PLONI תויג ועוד לא הגיב, ולכן ה-PR הוא טיוטה. מיקום הפקד: בשורת "איפה ואיך" שמתחת לשדה החיפוש בדיאלוג, ליד "סינון לפי ספר או מחבר" ופקד המרווח, כי שם נמצאים כל הסינונים והאפשרויות שהוא מאפס. אפשרות אחרת שלא מומשה: להציב אותו גם בסרגל העליון של מסך התוצאות.

## מה השתנה
- בדיאלוג החיפוש נוסף צ'יפ "איפוס סינון". הוא מוצג רק כשסינון הספרים (קטגוריות/טווח/ממדים) או אפשרויות החיפוש (אפשרויות המילים, אפשרויות פר-מילה, מרווח, סדר המילים, טווח הקרבה ומצב ההתאמה) שונים מברירת המחדל השמורה.
- לחיצה מחזירה את הסינון ל"כל הספרים" ואת האפשרויות לברירת המחדל. **מילות החיפוש נשארות.** אין צורך בהגדרה חדשה.
- אין לוגיקה כפולה: "חזרה לברירת מחדל" שבתפריט "ברירות מחדל לחיפוש" הייתה פונקציה פנימית ב-`_buildDefaultsMenu`. היא הועברה לשיטה `_resetOptionsToDefaults`, ועכשיו גם התפריט וגם הצ'יפ משתמשים בה. איפוס הסינון עובר דרך `_onScopeChanged` (המסלול של בחירה בבורר הטווח), ולכן נשמר גם בהעדפות הטווח.
- החיפוש עצמו מתעדכן כמו היום: בחיפוש חדש מהספרייה (`existingTab`) מתבצעת הרצה חוזרת (`RerunSearch`), בדיוק כמו ב"חזרה לברירת מחדל". בעריכת חיפוש או בחיפוש בתוך ספר השינוי ייכנס לתוקף בלחיצה על "חפש"/"עדכן חיפוש", כמו כל שינוי סינון בדיאלוג.
- בחיפוש מקורב אין אפשרויות מילה, ולכן שם הצ'יפ מתייחס רק לסינון הספרים. במצב החכם שורת השאילתה הזו לא מוצגת בכלל.
- בחיפוש בתוך ספר אין בורר סינון, ולכן שם הצ'יפ מתייחס רק לאפשרויות החיפוש (לפי ברירות המחדל של חיפוש בתוך ספר), ולא נוגע בסינון השמור של חיפוש הספרייה.
- טקסט הצ'יפ וה-tooltip (שמסתיים בנקודה, לפי #7148) נוספו ל-`settings_en.arb` ולקטלוג שנוצר ממנו.

## צילומים מהאפליקציה
זו האפליקציה האמיתית: build של Linux על Xvfb, ספרייה v41, חלון 1280×800, ממשק בעברית. BEFORE = upstream/dev ‏85421b55e, AFTER = שני הקומיטים של ה-PR על אותו SHA. בכל צילום הוקלד "בראשית ברא".
בכל תמונה משווה: למעלה BEFORE, למטה AFTER (רצועה מהדיאלוג שבה נמצאת שורת הסינון).

| מצב | בהיר | כהה |
|---|---|---|
| ברירת מחדל — אין צ'יפ | ![](https://raw.githubusercontent.com/dudua99/otzaria/266854b493f4073c4659a050e1ec3e662db831d1/cmp_defaults_light.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/266854b493f4073c4659a050e1ec3e662db831d1/cmp_defaults_dark.png) |
| סינון תנ"ך + "קידומות דקדוקיות" — הצ'יפ מופיע | ![](https://raw.githubusercontent.com/dudua99/otzaria/266854b493f4073c4659a050e1ec3e662db831d1/cmp_filtered_light.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/266854b493f4073c4659a050e1ec3e662db831d1/cmp_filtered_dark.png) |
| אחרי לחיצה — הסינון והאפשרות התאפסו והמילים נשארו | ![](https://raw.githubusercontent.com/dudua99/otzaria/266854b493f4073c4659a050e1ec3e662db831d1/cmp_after_click_light.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/266854b493f4073c4659a050e1ec3e662db831d1/cmp_after_click_dark.png) |

צילומי החלון המלאים: [after_filtered_light](https://raw.githubusercontent.com/dudua99/otzaria/266854b493f4073c4659a050e1ec3e662db831d1/after_filtered_light.png) · [after_after_click_light](https://raw.githubusercontent.com/dudua99/otzaria/266854b493f4073c4659a050e1ec3e662db831d1/after_after_click_light.png) · [after_filtered_dark](https://raw.githubusercontent.com/dudua99/otzaria/266854b493f4073c4659a050e1ec3e662db831d1/after_filtered_dark.png) · [after_after_click_dark](https://raw.githubusercontent.com/dudua99/otzaria/266854b493f4073c4659a050e1ec3e662db831d1/after_after_click_dark.png)

Refs #7145

## בדיקות
- `test/search/search_dialog_reset_filter_test.dart` (חדש, 4 בדיקות): בברירת המחדל הצ'יפ לא מוצג; סינון ממדי מציג אותו, ולחיצה מנקה את הסינון ומשאירה את המילים; שינוי של מרווח, סדר ואפשרות מילה מציג אותו, ולחיצה מחזירה את כולם לברירת המחדל ומשאירה את המילים; בחיפוש בתוך ספר סינון ממדי שמור של הספרייה לא מציג אותו ונשאר שמור. על upstream/dev: 1 עוברת ו-2 נכשלות (בדיקת הספר עוברת שם כי אין צ'יפ). הבדיקה הרביעית נכשלה גם על הקומיט הראשון של התוספת, לפני התיקון שלה. על הענף: 4/4 עוברות.
- `flutter test -j 1` על test/search, test/semantic_search, test/settings/l10n, test/pdf_book, test/navigation/small_screens, keyboard_shortcuts, library_search_results_grid, search_tools_responsive, semantic_release_components ו-semantic_history_capture: בענף 4379 עוברות, 4 מדולגות ו-1 נכשלת; ב-upstream/dev ‏04dd3bb51 ‏4385 עוברות, 4 מדולגות ו-1 נכשלת. הפער בספירה נובע רק מבדיקות שנוספו ל-dev אחרי נקודת ההסתעפות (השוואת שמות הבדיקות: חוץ מ-4 הבדיקות החדשות, ההבדלים הם רק בבדיקות שנוספו או שונו ב-dev). הכישלון זהה בשניהם ואינו קשור לשינוי (`semantic_models_test`: "מחיקה שנכשלה באמצע משאירה את סימן הבעלות").
- `dart analyze` ו-`flutter analyze lib/search lib/settings test/search` נקיים; `dart format` נקי; `ui_lint` בלי חריגות חדשות.
- `git merge-tree` מול upstream/dev הנוכחי נקי, ומול כל 36 ה-PRs הפתוחים אין קונפליקט חדש.

<!-- SUITE -->
