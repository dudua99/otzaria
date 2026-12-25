NOT READY
MAINTAINER DECISION: אין באג — שינוי "מקורות אחרים לספרים" כבר מרענן את החיפוש הפתוח. נשארת רק הצעת המדווח (24.12): להציג במסך "לא נמצא" רמז שהמקורות החיצוניים כבויים (ואולי מתג). צריך החלטה של Y-PLONI / Nathaniel-260 (עיצוב) אם להוסיף רמז כזה ואיך.

בדיקה (לבקשת Y-PLONI מ-24.12 09:20Z: "הוא אמור לרענן את החיפוש, ואם לא — זה באג"):
- ב-upstream/dev (8e3de824c) יש ב-lib/library/view/library_browser.dart (שורות 706-715) BlocListener על SettingsBloc. הוא מקשיב ל-showExternalBooks, showHebrewBooks, showLocalHebrewBooks ו-showOtzarHachochma, ומריץ מחדש את _searchWithSettings כשהשאילתה באורך 3 תווים ומעלה. הוא קיים מאז 58ebe599b (10.4.2026), כלומר גם בגרסה 0.9.99 של המדווח.
- לוח ההגדרות שבעמוד הספרייה (_buildSettingsOverlay → LibrarySettingsPanel) ומסך ההגדרות המלא משנים את אותו SettingsBloc דרך ExternalCatalogSettingsHelper.updateExternalSourceMode. עמוד הספרייה נשמר ב-KeepAlivePage (main_window_screen.dart:4069), ולכן ה-listener חי גם כשעוברים למסך ההגדרות.
- בדיקה אמיתית: test/library/view/library_external_sources_refresh_test.dart (branch wip/fix-8132 @ f2bc241f9). היא משתמשת ב-LibraryBrowser, LibraryBloc ו-DataRepository.findBooksAndCategories האמיתיים, ורק הקטלוגים החיצוניים מזויפים. מחפשים "חיצוני" כשהמצב "אל תציג", ומתקבלות 0 תוצאות. אחר כך שולחים את אותם שלושה מצבים שה-helper של 'all' שולח, ושני הספרים החיצוניים מופיעים במסך. לא היה צורך לחפש שוב.
  - על dev: 1 עבר / 0 נכשל.
  - כשמנטרלים את ה-listener (בדיקת שפיות, לא נשמרה): 0 עבר / 1 נכשל ("Actual: []"). כלומר הבדיקה באמת תלויה במסלול הרענון.
- לא נבדק באפליקציה החיה: מסד הקטלוגים החיצוני לא הורד בסביבה הזאת. כדאי לבדוק מקומית: לחפש ספר שקיים רק באוצר החכמה כשהמצב "אל תציג", לפתוח את גלגל השיניים בעמוד הספרייה ולבחור "הצג הכל". הספר אמור להופיע בלי חיפוש חוזר.

אין branch לתיקון ואין PR. הצעה לתגובה ב-issue: הרענון קיים, והשאלה הפתוחה היא אם להציג רמז במסך "לא נמצא". בלי הגדרה חדשה: מספיק רמז עם קישור ללוח ההגדרות הקיים.
