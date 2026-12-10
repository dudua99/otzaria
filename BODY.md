## מה היה שבור

לחיפוש הכרטיסיות יש קיצור מקלדת קיים: Ctrl+Shift+A (`key-shortcut-search-tabs`), שאפשר לשנות בהגדרות → קיצורי מקלדת → "חיפוש כרטיסיות". אבל ה-tooltip של כפתור חיפוש הכרטיסיות (החץ בקצה רצועת הכרטיסיות, וגם בחלונית הכרטיסיות שבצד) הציג רק "חיפוש כרטיסיות", ולכן לא היה איך לגלות את הקיצור. כפתורי ההיסטוריה והסימניות שבכותרת כן מציגים את הקיצור שלהם ב-tooltip.

## הסיבה

הכפתור והקיצור נוספו יחד ב-e4df5a4cc2 ("כרטיסיות אנכיות בצד + חלונית חיפוש כרטיסיות"), וה-tooltip של `TabSearchButton` נכתב בלי הקיצור.

## התיקון

`TabSearchButton` (`lib/navigation/view/tab_search_menu.dart`) מציג עכשיו "חיפוש כרטיסיות (CTRL + SHIFT + A)":
- הקיצור נקרא מהערך הנוכחי של המשתמש (`ShortcutValidator.getShortcutValue`) ומוצג באותו פורמט של כפתורי ההיסטוריה והסימניות (`ShortcutHelper.formatShortcutForDisplay`, כולל ⌘ ב-macOS).
- כשהמשתמש משנה את הקיצור, ה-tooltip מתעדכן (הכפתור מאזין למפת הקיצורים ב-`SettingsBloc`).
- קיצור שבוטל: התווית לבדה, כמו קודם.

אין הגדרה חדשה ואין מחרוזת חדשה לתרגום. השינוי חל על כל המקומות שבהם הכפתור מופיע (כותרת החלון, רצועת הכרטיסיות, חלונית הכרטיסיות שבצד).

## צילומים מהאפליקציה

האפליקציה האמיתית, בנייה ללינוקס על Xvfb, ספרייה v41, חלון 1280×800, ממשק בעברית. העכבר הוזז מעל כפתור חיפוש הכרטיסיות ב-xdotool (שני ספרים פתוחים). לפני = upstream/dev ‏2e78cbd90; אחרי = שני הקומיטים של הענף מעליו. בכל תמונה: למעלה לפני, למטה אחרי.

בהיר — לפני: "חיפוש כרטיסיות"; אחרי: "חיפוש כרטיסיות (CTRL + SHIFT + A)":
![compare_tooltip_light](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7067-real/compare_tooltip_light.png)

כהה:
![compare_tooltip_dark](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7067-real/compare_tooltip_dark.png)

חלון מלא: [לפני בהיר](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7067-real/before_tooltip_light.png) · [אחרי בהיר](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7067-real/after_tooltip_light.png) · [לפני כהה](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7067-real/before_tooltip_dark.png) · [אחרי כהה](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7067-real/after_tooltip_dark.png)


Closes #7067

## בדיקות

- בדיקה חדשה ב-`test/navigation/tab_search_menu_test.dart`: ה-tooltip מציג "חיפוש כרטיסיות (CTRL + SHIFT + A)", ואחרי שינוי הקיצור ל-ctrl+k מציג "חיפוש כרטיסיות (CTRL + K)". **נכשלת על upstream/dev ועוברת בענף.**
- `reading_tabs_side_panel_hover_test.dart` חיפש את הכפתור לפי ה-tooltip המדויק; עכשיו לפי תחילת הטקסט.
- 14 קובצי בדיקה קשורים (כל מה שמייבא את `tab_search_menu`, `custom_title_bar`, `reading_tabs_side_panel` או משתמש ב-`TabSearchButton`), Flutter 3.50.1:
  - בענף: 701 עברו, 0 נכשלו, 0 דולגו.
  - ב-upstream/dev: 700 עברו, 0 נכשלו, 0 דולגו (בלי הבדיקה החדשה).
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים שנגעתי בהם: נקי. `tool/ui_lint_cli.dart`: 86 ממצאים בענף וב-dev, ללא חדשים.
- ללא קונפליקט מול upstream/dev, וללא קונפליקט חדש מול ה-PR הפתוחים.

<!-- SUITE -->
