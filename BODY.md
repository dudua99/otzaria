## מה חסר
שם שולחן העבודה הפעיל לא מופיע בסרגל העליון. היום רואים אותו רק ב-tooltip של כפתור "החלף שולחן עבודה" (e9517e91c, issue #5501) או בפתיחת חלון ההחלפה.
לפי palmoni5 בדיון ("א מובן") — ה-PR מטפל רק בסעיף א. סעיף ב (קישור לשולחנות העבודה של Windows / בחירת שולחן בפתיחה) נשאר פתוח להחלטת המתחזקים.

## היסטוריה
אין כאן רגרסיה של הסרגל העליון: הכפתור הישן `WorkspaceIconButton` הציג את השם רק בריחוף ורק במסך הספרייה; הוא הוצא משימוש ב-c28f7427e ("שיפור עיצוב מסך ספרייה") ונמחק ב-5cccfca20 כקוד שאינו בשימוש.

## השינוי
ב-`lib/navigation/view/custom_title_bar.dart` נוסף רכיב קטן אחד, `_ActiveWorkspaceName`, מיד אחרי כפתורי הפעולה (היסטוריה, סימניות, החלפת שולחן):
- מציג את שם השולחן הפעיל באפור משני ובמשקל רגיל (`bodyMedium` + `onSurfaceVariant`, אותו גודל 14), כך שהוא שקט מכותרות הכרטיסיות (`onSurface`, ובכרטיסיה הנבחרת w600) ואינו נראה כמו כרטיסיה: בלי רקע ובלי מסגרת. בשורה אחת, עד `_kWorkspaceNameMaxWidth` (160) פיקסלים ונקטע בשלוש נקודות.
- מתעדכן בהחלפת שולחן, בשינוי שם ובמחיקה (`context.select` על `WorkspaceBloc`). בחלון משני (ריבוי חלונות) יש `WorkspaceBloc` משלו (`WindowScopeProviders`), ולכן מוצג שם השולחן של אותו חלון.
- כל גובה הסרגל סביב השם הוא אזור גרירה של החלון (גרירה ולחיצה כפולה להגדלה), כמו שאר הכותרת; ההחלפה נשארת בכפתור שלידו.
- קורא מסך אינו קורא את השם פעמיים (`ExcludeSemantics`): השם כבר נמצא בתיאור כפתור ההחלפה ("נוכחי: …"), שנשאר גם בחלון צר ובשולחן יחיד.

החלטות (לאישור המתחזקים), בלי הגדרה חדשה:
- **אפור, פחות בולט** (לבקשת Nathaniel-260: "אם כבר אפור יותר כי זה פחות חשוב"): `onSurfaceVariant` הוא צבע הטקסט המשני של מערכת העיצוב, והאפור ביותר שעובר ניגודיות 4.5:1 לטקסט על הסרגל העליון בכל 14 הזרעים (`test/theme/contrast_matrix_test.dart`). `outline` אפור יותר, אבל מובטח בו רק 3:1 (גבול רכיב), ולכן לא שימש לטקסט; במקום זה הוסר משקל ה-w500 של `labelLarge`.
- מוצג **רק כשיש יותר משולחן עבודה אחד** — עם שולחן יחיד (ברירת המחדל "שולחן עבודה 1") השם אינו מוסיף מידע ורק תופס מקום מהכרטיסיות.
- מוצג **רק בחלון רחב** (`WindowClass.expanded` ומעלה, 840 ומעלה). בחלון בינוני (600–840) הכרטיסיות וגלולות המצב שבאותה שורה צריכות את המקום: בבדיקה ב-620 עם הרבה כרטיסיות וגלולת מצב, שם ברוחב קבוע גרם לגלישה של השורה. `Flexible` אינו פתרון, כי הוא מחלק את המקום הפנוי ומבזבז רוחב בחלון רחב.

אף PR פתוח אינו נוגע ב-`custom_title_bar.dart` (נבדקו 44 ה-PRים הפתוחים).

Refs #7033

## צילומים מהאפליקציה

אפליקציה אמיתית, בניית Linux על Xvfb, ספרייה v41, ממשק בעברית.
- **לפני:** upstream/dev ‏6f0668b34.
- **אחרי:** הענף ‏14d7e4cf6.
- **הכנה:** שני שולחנות עבודה, "גמרא ברכות" (פעיל) ו"שיעור ערב", וחמש כרטיסיות.
- **לפי לוג האפליקציה:** השם מצויר ב-`onSurfaceVariant`, במשקל רגיל (w400) ובגודל 14. בבהיר `#4F4539`, לעומת `onSurface` ‏`#201B13`. בכהה `#D3C4B4`, לעומת `#EDE0D4`.

כל תמונה: הסרגל העליון, לפני למעלה ואחרי למטה.

**עיון, 1280**

בהיר:
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real/topbar_wide_reading_light_before_after.png)

כהה:
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real/topbar_wide_reading_dark_before_after.png)

**ספרייה, 1280**

בהיר:
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real/topbar_wide_library_light_before_after.png)

כהה:
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real/topbar_wide_library_dark_before_after.png)

**חלון בינוני, 700:** השם לא מוצג, וזה ללא שינוי.

בהיר:
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real/topbar_medium_reading_light_before_after.png)

כהה:
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real/topbar_medium_reading_dark_before_after.png)

<details><summary>החלונות המלאים</summary>

| | לפני | אחרי |
|---|---|---|
| עיון 1280, בהיר | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real/before_wide_reading_light.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real/after_wide_reading_light.png) |
| עיון 1280, כהה | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real/before_wide_reading_dark.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real/after_wide_reading_dark.png) |
| ספרייה 1280, בהיר | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real/before_wide_library_light.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real/after_wide_library_light.png) |
| ספרייה 1280, כהה | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real/before_wide_library_dark.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real/after_wide_library_dark.png) |
| עיון 700, בהיר | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real/before_medium_reading_light.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real/after_medium_reading_light.png) |
| עיון 700, כהה | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real/before_medium_reading_dark.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real/after_medium_reading_dark.png) |
</details>

## בדיקות
- `test/navigation/custom_title_bar_test.dart`, קבוצה אחת לשני השמות (tooltip ושם בסרגל) עם עזר משותף: השם מוצג ומתעדכן בהחלפה, בשינוי שם ובמחיקה עד שולחן יחיד; שם ארוך נקטע בשורה אחת בלי גלישה; אזור הגרירה בגובה הסרגל; קורא מסך אינו מקבל את השם בנפרד; חלון משני מציג את שם השולחן שלו; שולחן יחיד / בלי `WorkspaceBloc` / חלון צר — אין שם; חלון 620 עם 12 כרטיסיות וגלולת מצב — אין שם ואין גלישה.
- בדיקה חדשה: השם בצבע `onSurfaceVariant`, במשקל רגיל ובגודל הקודם. נכשלה על a57ae35b2 (w500) ועוברת אחרי התיקון.
- `custom_title_bar_test.dart` כולו: בענף 198 עברו; על a57ae35b2 197 עברו; על upstream/dev (6f0668b34) 190 עברו (בלי בדיקות השם).
- בדיקות שמייבאות את הקובץ + מטריצת הניגודיות (7 קבצים + `contrast_matrix_test.dart`): 280 עברו בענף ו-280 בבסיס.
- על upstream/dev נכשלות בדיקות השם בסרגל (אין רכיב). על הגרסה הקודמת של הענף (519636ba0) נכשלות שלוש: גלישה של 10 פיקסלים ב-620, אזור גרירה בגובה הטקסט, וקריאה כפולה בקורא מסך.
- `flutter test -j 1 test/navigation test/workspaces test/design_system/responsive test/core/windowing/multiview`: בענף 2934 עברו, 1 נכשלה; בבסיס (e44bc1dd6) 2927 עברו, 1 נכשלה. הכישלון זהה בשניהם ואינו קשור (`navigation_repository_test.dart` "מסד שאינו קריא" — הסביבה רצה כ-root, שקורא גם קובץ בלי הרשאות).
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים שנגעו — נקי. `dart tool/ui_lint_cli.dart` — זהה לבסיס, אין הפרות חדשות.

<!-- SUITE -->
