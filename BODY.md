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

- **פס הפרדה אפור בין השם לכרטיסיות** (לבקשת Y-PLONI ב-PR, "כדי לבדל"): קו אנכי דק (`VerticalDivider`, עובי 1, גובה 24) בצבע `outlineVariant` — אותו צבע וגובה של המפרידים שבין הכרטיסיות עצמן, בלי צבע או מידה חדשים — עם 8 פיקסלים מכל צד. הוא חלק מאותו רכיב, ולכן מופיע רק כשהשם מופיע (כמה שולחנות, חלון רחב). הסדר: השם, הפס ואז הכרטיסיות.

החלטות (לאישור המתחזקים), בלי הגדרה חדשה:
- **אפור, פחות בולט** (לבקשת Nathaniel-260: "אם כבר אפור יותר כי זה פחות חשוב"): `onSurfaceVariant` הוא צבע הטקסט המשני של מערכת העיצוב, והאפור ביותר שעובר ניגודיות 4.5:1 לטקסט על הסרגל העליון בכל 14 הזרעים (`test/theme/contrast_matrix_test.dart`). `outline` אפור יותר, אבל מובטח בו רק 3:1 (גבול רכיב), ולכן לא שימש לטקסט; במקום זה הוסר משקל ה-w500 של `labelLarge`.
- מוצג **רק כשיש יותר משולחן עבודה אחד** — עם שולחן יחיד (ברירת המחדל "שולחן עבודה 1") השם אינו מוסיף מידע ורק תופס מקום מהכרטיסיות.
- מוצג **רק בחלון רחב** (`WindowClass.expanded` ומעלה, 840 ומעלה). בחלון בינוני (600–840) הכרטיסיות וגלולות המצב שבאותה שורה צריכות את המקום: בבדיקה ב-620 עם הרבה כרטיסיות וגלולת מצב, שם ברוחב קבוע גרם לגלישה של השורה. `Flexible` אינו פתרון, כי הוא מחלק את המקום הפנוי ומבזבז רוחב בחלון רחב.

הענף מוזג עם upstream/dev העדכני (797992332). אין קונפליקט חדש מול אף אחד מ-54 ה-PRים הפתוחים (`git merge-tree`).

Refs #7033

## צילומים מהאפליקציה — פס ההפרדה

אפליקציה אמיתית, בניית Linux על Xvfb, ספרייה v41, ממשק בעברית, חלון 1280×800.
- **לפני:** הענף לפני הפס, ‏797992332 (השם בלי הפס, על upstream/dev העדכני).
- **אחרי:** ‏5e1e2e764.
- **לפי לוג האפליקציה:** מפריד אחד בתוך רכיב השם, בעובי 1, בצבע `outlineVariant` (בבהיר `#D3C4B4`, בכהה `#4F4539`), בין השם לכרטיסיות. השינוי בתמונות מוגבל לסרגל העליון (y < 44).

כל תמונה: לפני למעלה ואחרי למטה.

**עיון, 1280** — הסרגל העליון, ובהגדלה ×2 של אזור השם:

בהיר:
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real3/topbar_wide_reading_light_before_after.png)
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real3/zoom_wide_reading_light_before_after.png)

כהה:
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real3/topbar_wide_reading_dark_before_after.png)
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real3/zoom_wide_reading_dark_before_after.png)

**ספרייה, 1280**

בהיר:
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real3/zoom_wide_library_light_before_after.png)

כהה:
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real3/zoom_wide_library_dark_before_after.png)

<details><summary>החלונות המלאים (פס ההפרדה)</summary>

| | לפני | אחרי |
|---|---|---|
| עיון 1280, בהיר | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real3/before_wide_reading_light.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real3/after_wide_reading_light.png) |
| עיון 1280, כהה | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real3/before_wide_reading_dark.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real3/after_wide_reading_dark.png) |
| ספרייה 1280, בהיר | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real3/before_wide_library_light.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real3/after_wide_library_light.png) |
| ספרייה 1280, כהה | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real3/before_wide_library_dark.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7041-real3/after_wide_library_dark.png) |
</details>

## צילומים מהאפליקציה — השם עצמו (לפני הפס)

אפליקציה אמיתית, בניית Linux על Xvfb, ספרייה v41, ממשק בעברית.
- **לפני:** upstream/dev ‏6f0668b34.
- **אחרי:** הענף ‏14d7e4cf6 (לפני פס ההפרדה).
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
- השם בצבע `onSurfaceVariant`, במשקל רגיל ובגודל הקודם (נכשלה על a57ae35b2, w500).
- בדיקה חדשה לפס ההפרדה: בדיוק מפריד אחד בתוך רכיב השם, בצבע `outlineVariant`, בין השם לכרטיסיה הראשונה; כשנשאר שולחן יחיד — אין שם ואין פס. נכשלה על 797992332 (הענף לפני הפס) ועוברת אחרי התיקון.
- `custom_title_bar_test.dart` כולו: בענף 199 עברו; על upstream/dev (d4c2615e4) 190 עברו (בלי בדיקות השם).
- הקבצים שמייבאים את `custom_title_bar.dart` (8 קבצים): בענף 477 עברו, על upstream/dev 468 עברו.
- בדיקה חוזרת מול upstream/dev העדכני (aa2dcb38d, 110 commits אחרי נקודת המיזוג): אותם 8 קבצים — בענף 477 עברו, על upstream/dev 468 עברו, ובתוצאת המיזוג של הענף עם upstream/dev 477 עברו. המיזוג נקי (`git merge-tree`).
- `flutter test -j 1 test/navigation test/workspaces test/design_system/responsive test/core/windowing/multiview test/theme/contrast_matrix_test.dart`: בענף 2944 עברו, 1 נכשלה; על upstream/dev (d4c2615e4) 2935 עברו, 1 נכשלה. הכישלון זהה בשניהם ואינו קשור (`navigation_repository_test.dart` "מסד שאינו קריא" — הסביבה רצה כ-root, שקורא גם קובץ בלי הרשאות).
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים שנגעו — נקי. `dart tool/ui_lint_cli.dart` — אין הפרות חדשות.

<!-- SUITE -->
