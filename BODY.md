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
<!-- REAL SHOTS NEEDED: אותם שלושה מצבים (עיון 1280, ספרייה 1280, עיון 700), בהיר וכהה, אחרי 14d7e4cf6 — השם במשקל רגיל; ל-qa-shots/7041-real -->
הצילומים שלהלן צולמו לפני שהשם עבר למשקל רגיל (הצבע זהה).

בניית Linux אמיתית על Xvfb (DPR 1, ממשק בעברית), ספריית v41. לפני = upstream/dev 57a7b0b0f, אחרי = אותו בסיס עם ארבעת הקומיטים של ה-PR. שני שולחנות עבודה: "גמרא ברכות" (פעיל) ו"שיעור ערב".

סרגל עליון, עיון, 1280 — לפני (למעלה) ואחרי (למטה):
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033-real2/topbar_wide_reading_before_after.png)

סרגל עליון, ספרייה, 1280 — לפני ואחרי:
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033-real2/topbar_wide_library_before_after.png)

סרגל עליון, חלון בינוני 700 — לפני ואחרי (השם אינו מוצג, ללא שינוי):
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033-real2/topbar_medium_reading_before_after.png)

| | לפני | אחרי |
|---|---|---|
| עיון, 1280 | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033-real2/before_wide_reading.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033-real2/after_wide_reading.png) |
| ספרייה, 1280 | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033-real2/before_wide_library.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033-real2/after_wide_library.png) |
| עיון, 700 — ללא שינוי | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033-real2/before_medium_reading.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033-real2/after_medium_reading.png) |

## בדיקות
- `test/navigation/custom_title_bar_test.dart`, קבוצה אחת לשני השמות (tooltip ושם בסרגל) עם עזר משותף: השם מוצג ומתעדכן בהחלפה, בשינוי שם ובמחיקה עד שולחן יחיד; שם ארוך נקטע בשורה אחת בלי גלישה; אזור הגרירה בגובה הסרגל; קורא מסך אינו מקבל את השם בנפרד; חלון משני מציג את שם השולחן שלו; שולחן יחיד / בלי `WorkspaceBloc` / חלון צר — אין שם; חלון 620 עם 12 כרטיסיות וגלולת מצב — אין שם ואין גלישה.
- בדיקה חדשה: השם בצבע `onSurfaceVariant`, במשקל רגיל ובגודל הקודם. נכשלה על a57ae35b2 (w500) ועוברת אחרי התיקון.
- `custom_title_bar_test.dart` כולו: בענף 198 עברו; על a57ae35b2 197 עברו; על upstream/dev (6f0668b34) 190 עברו (בלי בדיקות השם).
- בדיקות שמייבאות את הקובץ + מטריצת הניגודיות (7 קבצים + `contrast_matrix_test.dart`): 280 עברו בענף ו-280 בבסיס.
- על upstream/dev נכשלות בדיקות השם בסרגל (אין רכיב). על הגרסה הקודמת של הענף (519636ba0) נכשלות שלוש: גלישה של 10 פיקסלים ב-620, אזור גרירה בגובה הטקסט, וקריאה כפולה בקורא מסך.
- `flutter test -j 1 test/navigation test/workspaces test/design_system/responsive test/core/windowing/multiview`: בענף 2934 עברו, 1 נכשלה; בבסיס (e44bc1dd6) 2927 עברו, 1 נכשלה. הכישלון זהה בשניהם ואינו קשור (`navigation_repository_test.dart` "מסד שאינו קריא" — הסביבה רצה כ-root, שקורא גם קובץ בלי הרשאות).
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים שנגעו — נקי. `dart tool/ui_lint_cli.dart` — זהה לבסיס, אין הפרות חדשות.
- בדיקה בלתי תלויה: הענף מוזג מקומית עם upstream/dev הנוכחי (6f0668b34, כולל 582224726 של #7123 שנגע באותם קבצים). המיזוג היה נקי. `custom_title_bar_test.dart`, 7 הקבצים שמייבאים אותו ו-`contrast_matrix_test.dart`: אחרי המיזוג 478 עברו, ב-upstream/dev 470 עברו, 0 נכשלו בשניהם. ההפרש הוא 8 בדיקות השם.

<!-- SUITE -->
