READY
התיקון: theme.changed נשלח לתוספים כשבהירות המערכת משתנה ומצב התצוגה "לפי המערכת". עד עכשיו נשלח רק בשינוי הגדרה.
ענף: fix/plugins-follow-system-theme-6575, ראש 69aa63f7b156b395639aea4fe5f9ac8af2cf1cef. שני קומיטים מעל upstream/dev 67fab7dbf: קודם הבדיקה, אחר כך התיקון.
כותרת PR: תיקון issue #6575 — תוספים עוברים לכהה/בהיר עם המערכת במצב "לפי המערכת"
שורש: לא רגרסיה. האירוע קשור ל-SettingsBloc בלבד מאז c9f7c23ac, וגם e071846b8 קרא את בהירות המערכת רק בשינוי הגדרה.
שינוי: lib/navigation/view/main_window_screen.dart, ‏17 שורות נוספו ושום שורה לא נמחקה. ב-didChangeDependencies נקרא MediaQuery.platformBrightnessOf, ובשינוי נקרא _dispatchThemeChanged הקיים.
בדיקות (flutter test -j 1, ‏test/navigation, בדיקות theme/dispatcher של התוספים וכל מי שמייבא את main_window_screen):
- בענף: 850 עברו, 1 נכשלה.
- בבסיס: 848 עברו, 1 נכשלה.
- הכישלון זהה בשניהם: navigation_repository_test "מסד שאינו קריא", כי הבדיקות רצות כ-root.
- הבדיקה החדשה נכשלה על upstream/dev (Expected ['theme.changed'], Actual []) ועוברת אחרי התיקון.
analyze: נקי. format: השורות שנוספו מעוצבות. בקובץ יש שורה ישנה שהפורמטר המקומי היה משנה, כבר בבסיס, ולא נגעתי בה.
ui_lint: זהה לבסיס.
קונפליקטים: 126 PR פתוחים נבדקו ב-merge-tree, ואף אחד מהם לא מוסיף קונפליקט חדש.
חזותי: אין שינוי בווידג'טים של האפליקציה, רק שליחת אירוע לתוספים, ולכן לא צולם. בדיקה ידנית ב-Windows: מצב "לפי המערכת", לפתוח תוסף, להחליף את Windows לכהה, והתוסף מתחלף בלי טעינה מחדש.
Flutter 3.50.1 (גרסת ה-CI).
