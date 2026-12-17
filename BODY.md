## מה הוסר

לבקשת Y-PLONI בסגירת #7583:
> בקיצור: אני סוגר את הpr הזה. הגש בבקשה pr חדש להסרת החץ, וכלל הקוד והבדיקות הקשורים בו.

ה-PR מסיר את החץ "המפרש הבא" מסרגל חלונית המפרשים, בקורא הטקסט וב-PDF, ואת כל הקוד, המחרוזות והבדיקות שקיימים רק בשבילו. שום התנהגות אחרת לא משתנה, ואין הגדרה חדשה.

## מקור החץ

- 3f21f242d (#6223, issue #6183) — הוסיף את הכפתור `המפרש הבא` בסרגל, את `nextCommentaryGroupTitle`, ובשתי החלוניות `ValueNotifier` של המפרש הבא, יעד ניווט ועדכון אחרי כל פריים.
- de07ed0bc (#7222) — חזרה מהמפרש האחרון לראשון בתוך `nextCommentaryGroupTitle`.

## מה בדיוק הוסר

- `CommentaryPanelToolbar`: הכפתור והפרמטר `onNextCommentator`. נשארים ארבעה כפתורים: בחירת מפרשים, הרחבה או כיווץ של כולם, פתיחה בכרטיסייה וחיפוש.
- `commentary_flat_items.dart`: הפונקציה `nextCommentaryGroupTitle`.
- `CommentaryListBaseState` (קורא הטקסט): `_nextCommentator`, `_navigatedCommentator`, `_scheduleNextCommentatorUpdate` וכל הקריאות אליהם. `scrollToCommentator` נשאר, כי גם הקליק על מפרש בתצוגת "מפרשים מתחת" משתמש בו.
- `PdfCommentaryPanelState`: `_nextCommentator`, `_navigatedCommentator`, `_groupHeaderFlatIndex`, `_groupsReady`, `_scheduleNextCommentatorUpdate`, `_scrollToCommentator` וה-listener שנרשם בשבילם על `itemPositions`.
- המחרוזת `'המפרש הבא'` מ-`settings_en.arb` ומהקטלוג שנוצר ממנו.
- הבדיקות של החץ: הלחיצה והנגישות במקלדת בסרגל, הניווט בקורא הטקסט (`commentary_anchor_scroll_test`) וב-PDF (`pdf_commentary_search_scroll_test`), והבדיקה של `nextCommentaryGroupTitle`. בבדיקות המרווח והסרגל הצפוף הוסר החץ מרשימת הכפתורים הצפויה.
- נוספה בדיקה אחת שבסרגל ארבעה כפתורים ואין בו חץ, בעברית ובאנגלית. `commentary_panel_toolbar_test.dart` מהענף נכשל על dev (0 עברו, 13 נכשלו: יש חמישה כפתורים במקום ארבעה), ועל הענף עוברות כל 13 הבדיקות.

Refs #7157

## בדיקות

- `flutter test -j 1 test/book_common test/pdf_book test/text_book/view test/settings/l10n`:
  - הענף אחרי מיזוג עם upstream/dev העדכני (e0293da15): 4609 עברו, 0 נכשלו, 0 דולגו
  - upstream/dev ‏e0293da15: 4619 עברו, 0 נכשלו, 0 דולגו. ההפרש של 10 הוא בדיוק הבדיקות שהוסרו: 11 בדיקות של החץ הוסרו ובדיקה אחת נוספה
- `commentary_panel_toolbar_test.dart` מהענף, כשמריצים אותו על upstream/dev: 0 עברו, 13 נכשלו (יש חמישה כפתורים במקום ארבעה). על הענף: 13 עברו.
- `flutter analyze` (כל הפרויקט, אחרי מיזוג עם dev): אין בעיות. `dart format --set-exit-if-changed` על הקבצים שנגעתי בהם: נקי. `dart tool/ui_lint_cli.dart --check`: אין הפרות חדשות, ה-baseline לא השתנה.
- `git grep` על `onNextCommentator`, `nextCommentaryGroupTitle`, `_nextCommentator`, `_navigatedCommentator`, `'המפרש הבא'` ו-`Next commentator`: נשארו רק ההופעות בבדיקה החדשה, שמוודאת שהחץ איננו.
- אין התנגשות מול upstream/dev ואין התנגשות חדשה מול אף אחד מ-48 ה-PR הפתוחים (`git merge-tree`).

<!-- SUITE -->

## צילומים מהאפליקציה

מהאפליקציה עצמה, בבנייה ל-Linux על Xvfb עם ספרייה v41 ובממשק בעברית. החלון 1280x800 ב-DPR 1. הספר הוא בראשית בשורה 12, עם חלונית מפרשים פתוחה (רש"י, רמב"ן, אבן עזרא וספורנו). "לפני" הוא upstream/dev ‏389c137e4, ו"אחרי" הוא שני הקומיטים של הענף מעליו.

הסרגל לפני (למעלה) ואחרי (למטה), במצב בהיר ובמצב כהה:

![סרגל בהיר לפני ואחרי](https://raw.githubusercontent.com/dudua99/otzaria/e98ebdba238ae161720ffeb61dcb04b15fca1f12/toolbar_light_before_after.png)

![סרגל כהה לפני ואחרי](https://raw.githubusercontent.com/dudua99/otzaria/e98ebdba238ae161720ffeb61dcb04b15fca1f12/toolbar_dark_before_after.png)

<details><summary>החלון המלא</summary>

לפני, בהיר:
![לפני בהיר](https://raw.githubusercontent.com/dudua99/otzaria/e98ebdba238ae161720ffeb61dcb04b15fca1f12/before_light.png)

אחרי, בהיר:
![אחרי בהיר](https://raw.githubusercontent.com/dudua99/otzaria/e98ebdba238ae161720ffeb61dcb04b15fca1f12/after_light.png)

לפני, כהה:
![לפני כהה](https://raw.githubusercontent.com/dudua99/otzaria/e98ebdba238ae161720ffeb61dcb04b15fca1f12/before_dark.png)

אחרי, כהה:
![אחרי כהה](https://raw.githubusercontent.com/dudua99/otzaria/e98ebdba238ae161720ffeb61dcb04b15fca1f12/after_dark.png)

</details>
