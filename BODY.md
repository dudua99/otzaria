## מה חסר
שם שולחן העבודה הפעיל לא מופיע בסרגל העליון. היום רואים אותו רק ב-tooltip של כפתור "החלף שולחן עבודה" (e9517e91c, issue #5501) או בפתיחת חלון ההחלפה.
לפי palmoni5 בדיון ("א מובן") — ה-PR מטפל רק בסעיף א. סעיף ב (קישור לשולחנות העבודה של Windows / בחירת שולחן בפתיחה) נשאר פתוח להחלטת המתחזקים.

## היסטוריה
אין כאן רגרסיה של הסרגל העליון: הכפתור הישן `WorkspaceIconButton` הציג את השם רק בריחוף ורק במסך הספרייה; הוא הוצא משימוש ב-c28f7427e ("שיפור עיצוב מסך ספרייה") ונמחק ב-5cccfca20 כקוד שאינו בשימוש.

## השינוי
ב-`lib/navigation/view/custom_title_bar.dart` נוסף רכיב קטן אחד, `_ActiveWorkspaceName`, מיד אחרי כפתורי הפעולה (היסטוריה, סימניות, החלפת שולחן):
- מציג את שם השולחן הפעיל בטקסט מושתק (`labelLarge`, `onSurfaceVariant`), בשורה אחת, עד 160 פיקסלים ונקטע בשלוש נקודות.
- מוצג **רק כשיש יותר משולחן עבודה אחד** — עם שולחן יחיד (ברירת המחדל "שולחן עבודה 1") השם אינו מוסיף מידע ורק תופס מקום מהכרטיסיות.
- לא מוצג בחלון צר (`WindowClass.isCompact`), כמו גלולות המצב שבסרגל, כי אין שם מקום.
- מתעדכן בהחלפת שולחן ובשינוי שם (`context.select` על `WorkspaceBloc`); בלי `WorkspaceBloc` (חלון משני) לא מוצג דבר.
- השם יושב בתוך אזור הגרירה של החלון, כמו שאר הכותרת; ההחלפה נשארת בכפתור שלידו. אין הגדרה חדשה.

Refs #7033

## צילומים מהאפליקציה
בניית Linux אמיתית על Xvfb (1280×800, DPR 1, ממשק בעברית), ספריית v41. לפני = upstream/dev e44bc1dd6, אחרי = אותו בסיס עם שני הקומיטים של ה-PR. שני שולחנות עבודה: "גמרא ברכות" (פעיל) ו"שיעור ערב".

סרגל עליון, עיון — לפני (למעלה) ואחרי (למטה):
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033-real/topbar_wide_reading_before_after.png)

סרגל עליון, ספרייה — לפני ואחרי:
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033-real/topbar_wide_library_before_after.png)

| | לפני | אחרי |
|---|---|---|
| עיון, חלון רחב | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033-real/before_wide_reading.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033-real/after_wide_reading.png) |
| ספרייה, חלון רחב | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033-real/before_wide_library.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033-real/after_wide_library.png) |
| חלון צר (560) — ללא שינוי | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033-real/before_narrow_reading.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033-real/after_narrow_reading.png) |

## בדיקות
- בדיקות חדשות ב-`test/navigation/custom_title_bar_test.dart` (קבוצה "issue #7033"): שם מוצג ומתעדכן בהחלפה ובשינוי שם; שם ארוך נקטע בלי גלישה (≤160); שולחן יחיד / בלי WorkspaceBloc / חלון צר — אין שם. על upstream/dev: 2 מתוך 3 נכשלות (הבדיקה השלילית עוברת גם שם, כצפוי).
- `flutter test -j 1` על 97 קבצים (כל `test/navigation`, וכל בדיקה שמייבאת את `custom_title_bar` או את `WorkspaceBloc`): בענף 2182 עברו, 1 דולגה, 3 נכשלו; ב-upstream/dev ‏e44bc1dd6 ‏2179 עברו, 1 דולגה, 3 נכשלו. שלושת הכישלונות זהים בשניהם ואינם קשורים: `navigation_repository_test.dart` "מסד שאינו קריא" ו-`plugin_bridge_adapter_test.dart` "כשל באמצע הכתיבה" (הסביבה רצה כ-root, שכותב וקורא גם בלי הרשאות), ו-`small_screens_fixture.dart` שנטען כקובץ בדיקה.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים שנגעו — נקי. `dart tool/ui_lint_cli.dart` — אין הפרות חדשות.

<!-- SUITE -->
