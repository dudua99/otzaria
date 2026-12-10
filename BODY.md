## מה התבקש

סעיף 4 ב-#6996 (Y-PLONI): "ליצור כפתור פסים מעל לספרייה/איתור/עיון, שיעלים את הסרגל, כמו ב-gmail. להגדיר שבמצב מסך מלא הוא יוסתר גם."
הרווח לפי הבקשה: מקום, וחיבור בין הסרגל לכפתורים שמעליו (היסטוריה/סימניות/שולחנות עבודה).

## מה יש היום (upstream/dev)

- בחלון רחב יש סרגל ניווט צדי (ספרייה/איתור/עיון/חיפוש/כלים…/הגדרות) ברוחב 74 (52 בצפיפות קומפקטית) + קו מפריד, ואין דרך להסתיר אותו.
- מעליו, בפינת שורת הכותרת, שלושה כפתורים: היסטוריה, סימניות, החלפת שולחן עבודה (`_buildActionButtons` ב-`custom_title_bar.dart`).
- במסך מלא (קריאה) הסרגל ושורת הכותרת כבר מוסתרים (`showRail = isLandscape && !isImmersive`, `FullscreenHelper.shouldUseImmersiveLayout`) — את זה לא היה צריך לשנות.

## מה השתנה

- כפתור "פסים" (`line_horizontal_3`) ראשון בפינת שורת הכותרת, לפני היסטוריה/סימניות/שולחנות עבודה — כלומר ישר מעל סרגל הניווט, כמו ב-Gmail.
- לחיצה עליו מסתירה את הסרגל (רוחב 0, גם הקו המפריד) והתוכן מתרחב. הכפתור נשאר באותו מקום בדיוק, ולחיצה נוספת מחזירה את הסרגל. tooltip ושם נגיש: "הסתר את סרגל הניווט" / "הצג את סרגל הניווט". זה `AppIconButton` רגיל, ולכן מגיעים אליו ב-Tab ומפעילים ב-Enter/רווח.
- המצב נשמר בזיכרון לזמן ההפעלה בלבד: **אין הגדרה חדשה ואין מפתח שמור**. אחרי הפעלה מחדש הסרגל מוצג.
- הכפתור מוצג רק בחלון שיש בו סרגל צדי (`WindowClass.usesSideNavigationOf`). בחלון צר, עם סרגל ניווט תחתון, אין שינוי.
- במסך מלא שורת הכותרת כולה מוסתרת, ולכן גם הכפתור — כמו שהתבקש.
- בזמן הסיור המודרך הסרגל מוצג גם אם הוסתר, כי הסיור מצביע על פריטיו.

**ברירת המחדל שמומשה** (העיצוב בידי Y-PLONI / Nathaniel-260): הכפתור בשורת הכותרת ולא בתוך הסרגל עצמו, כדי שיהיה מקום אחד קבוע לכפתור בשני המצבים ולא "יקפוץ" כשהסרגל נעלם. הוא מוסיף 35 פיקסלים לאזור הכפתורים בפינה. את רעיון ה"גלולה" הצפה לכל הגובה לא מימשתי — אפשר להוסיף אחר כך אם תחליטו.

## צילומים מהאפליקציה

צילומים מהאפליקציה האמיתית (בניית Linux על Xvfb, ספרייה v41, חלון 1536×864, ממשק בעברית). "לפני" = upstream/dev, "אחרי" = הענף הזה.

| | לפני | אחרי — סרגל מוצג | אחרי — סרגל מוסתר |
|---|---|---|---|
| עיון, בהיר | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v4-real/before_light_shown.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v4-real/after_light_shown.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v4-real/after_light_hidden.png) |
| עיון, כהה | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v4-real/before_dark_shown.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v4-real/after_dark_shown.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v4-real/after_dark_hidden.png) |
| ספרייה | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v4-real/before_library_shown.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v4-real/after_library_shown.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v4-real/after_library_hidden.png) |

(ב"לפני" מופיעה הודעת אינדוקס בפינה כי בסביבת הצילום אין אינדקס חיפוש; אין לה קשר לשינוי.)

## בדיקות

- בדיקה חדשה `test/navigation/nav_rail_toggle_test.dart` (4 בדיקות, דרך `MainWindowScreen` האמיתי):
  - הכפתור מופיע ישר מעל הסרגל, מסתיר אותו, נשאר במקומו ומחזיר אותו.
  - הכפתור נגיש: כפתור עם שם, פעולת הקשה ופוקוס.
  - במסך מלא אין סרגל ואין כפתור.
  - בחלון צר (סרגל תחתון) אין כפתור.
  - על upstream/dev: 2 נכשלות (שתי הראשונות — אין כפתור), 2 עוברות. על הענף: 4/4 עוברות.
- סוויטות קשורות (`test/navigation`, `test/widgets/navigation`, `test/settings/l10n`, `test/design_system` וכל בדיקה שמייבאת את `custom_title_bar.dart` או `main_window_screen.dart`; `flutter test -j 1`): בענף 3553 עברו, 2 נכשלו; ב-upstream/dev 3549 עברו, 2 נכשלו. אותם שני כשלונות בשניהם, ולא קשורים לשינוי: `navigation_repository_test.dart` ("מסד שאינו קריא" — בסביבה שרצה כ-root כל קובץ קריא), ו-`small_screens_fixture.dart` (קובץ עזר בלי `main`, שנטען כבדיקה כשמריצים את התיקייה). ההפרש (+4) הוא הבדיקות החדשות.
<!-- SUITE -->
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים ששונו: נקי. `dart tool/ui_lint_cli.dart`: אין הפרות חדשות.
- אין התנגשות חדשה מול אף אחד מ-41 ה-PR הפתוחים (`git merge-tree`).

Refs #6996
