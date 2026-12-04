## מה היה שבור
כשההגדרה "פתיחת פאנל המפרשים בפתיחת ספר" דולקת, החלונית נפתחה אוטומטית גם בספר שאין בו אף אחד מהמפרשים הנבחרים — חלונית ריקה. המשתמש ביקש (ו-palmoni5 אישר את ההצעה השנייה): לפתוח אוטומטית רק כשיש מפרשים על הספר.

## שורש הבעיה
`shouldAutoOpenCommentaryPane` (lib/utils/ui/commentary_pane_policy.dart) קיבל רק `hasSelectedCommentators = activeCommentators.isNotEmpty` — מאז הוספת ההגדרה ב-5826c9d4d. רשימת הנבחרים אינה מסוננת לפי מה שיש בספר:
- בחירה שמורה פר-ספר משוחזרת כמות שהיא (`UpdateCommentators(..., isRestore: true)`), גם כשאף אחד ממנה אינו זמין;
- בחירה שמגיעה עם הלשונית (`TextBookInitial.commentators`) נכנסת ל-state לפני שרשימת מפרשי הספר נטענה, וההחלטה התקבלה כבר אז;
- ב-PDF: `_loadActiveCommentators` משחזר בחירה שמורה בלי סינון, וההחלטה לא הסתכלה ברשימת המפרשים של הספר.
(ברירת המחדל עצמה — `DefaultCommentators.getInitialSelection` — כבר מסוננת לפי הזמינים, ולכן המקרים לעיל הם המסלולים שבהם נפתחה חלונית ריקה.)

## התיקון
- המדיניות מקבלת את `selectedCommentators` ואת `availableCommentators` (null = עוד לא נטענו), ופותחת רק כשאחד הנבחרים נמצא בין הזמינים בספר.
- טקסט (`splited_view_screen.dart`): מעביר את `availableCommentators` רק אחרי `commentatorsLoaded`, ו-`listenWhen` מאזין גם למעבר של `commentatorsLoaded` — ההחלטה מתקבלת פעם אחת אחרי הטעינה, בלי פתיחה-וסגירה.
- PDF (`pdf_book_screen.dart`): מעביר את רשימת המפרשים של הספר (`commentatorsSet`) להחלטה.
- נשמר: פתיחה ידנית, בקשה מפורשת (`commentaryPaneRequest`, למשל "הצג את כל המפרשים"), כלל "החלונית כבר פתוחה על קישורים/הערות", ופתיחה פעם אחת לטעינה. אין הגדרה חדשה ואין שינוי בממשק.

### החלטות
- **"על אותו מקום" מול "על אותו ספר"**: מומש לפי ספר. הקישורים נטענים בחלונות לפי השורות הנראות ואחרי פתרון בחירת המפרשים, כך שהחלטה לפי השורה הנוכחית הייתה תלויה בגלילה ובתזמון ולא הייתה מדויקת ב"פעם אחת בפתיחה".
- **מפרש "הערות" הוירטואלי** (ספר שכל "המפרשים" שלו הם הערות בגוף הספר): נשאר כמו היום — הוא חלק מהמפרשים הזמינים של הספר, והחלונית מציגה בו תוכן אמיתי (ההערות), כך שזו לא חלונית ריקה.

Closes #6650

## בדיקות
- בדיקה חדשה ב-`test/text_book/view/splited_view_toggle_commentators_pane_test.dart` (קבוצת issue #6650, דרך `SplitedViewScreen` האמיתי): ספר עם מפרש נבחר — נפתח; ספר בלי מפרשים — לא נפתח; אף נבחר אינו זמין — לא נפתח; ההחלטה רק אחרי טעינת רשימת המפרשים. על upstream/dev (6fd2754a7): 3 מתוך 4 נכשלות (הראשונה עוברת, כצפוי).
- `test/utils/ui/commentary_pane_policy_test.dart` עודכן לחתימה החדשה + 3 מקרים חדשים (כולל המסלול שה-PDF משתמש בו).
- `flutter test -j 1` על test/text_book, test/pdf_book, test/utils/ui וכל קובץ בדיקה נוסף שמייבא את הקבצים שנגעו (attached_libraries, design_system/responsive, plugins, tabs, utils/navigation, tool/perf_probe):
  - הענף ממוזג עם upstream/dev העדכני: 4842 עברו, 2 דולגו, 1 נכשלה;
  - upstream/dev (6fd2754a7): 4835 עברו, 2 דולגו, 1 נכשלה.
  - ההפרש: 7 הבדיקות החדשות. הכישלון היחיד זהה בשני הצדדים (`page_shape_super_commentary_wait_test` — תלוי-תזמון בהרצה ארוכה; בהרצה בודדת עובר, 9/9).
- `dart analyze` ו-`dart format` נקיים בקבצים שנגעו; `dart tool/ui_lint_cli.dart` — 83 הפרות בענף ו-83 בבסיס, זהות.

<!-- SUITE -->
