## חנות התוספים: המונה שעל שבב הקטגוריה סופר רק את מה שעונה לחיפוש

Fixes #479

### מה היה שגוי
בחנות התוספים, המספר שעל כל שבב קטגוריה (וגם על "הכול") נשאר מספר כל התוספים שבקטגוריה גם אחרי שהוקלד חיפוש. המדווח חיפש "ביוגרפיות", ראה קטגוריה עם מונה, לחץ עליה וקיבל "אין תוצאות".

### הסיבה
`plugin_filters_bar.dart` חישב את המונה כ-`pluginsIn(category).where(inActiveSection).length` — בלי טקסט החיפוש. הרשימה עצמה (`_filterIn`) כן מסננת לפי החיפוש, ולכן המונה והרשימה לא הסכימו.

### השינוי
- `PluginsModuleController.countIn(category)`: תוספי הלשונית הפתוחה בקטגוריה (`null` = הכול) שעונים גם לחיפוש, באותה התאמה שהרשימה משתמשת בה (`normalizeStoreQuery` + `_matchesQuery`).
- שני השבבים ב-`plugin_filters_bar.dart` קוראים לה.
- כל השבבים נשארים במקומם (שבב בלי התאמה מראה 0), כדי שהשורה לא תקפוץ בזמן הקלדה ושבב שנבחר לא ייעלם.

### מה נבדק
- בדיקה חדשה ב-`launcher_app/test/plugin_store_test.dart`: "מוני השבבים סופרים רק את מה שעונה לחיפוש (#479)". נכשלת על main (Expected 1, Actual 2) ועוברת עם השינוי.
- `flutter test` על plugin_store_test, plugins_controller_test, plugin_trust_sections_test, plugin_visibility_test, plugin_download_filter_page_test: 210 עברו.
- `flutter analyze --no-pub --no-fatal-infos` ב-launcher_app: info אחד קיים מראש ב-test/app_session_test.dart, לא קשור.
- `dart format` על הקבצים שהשתנו.
- הרצה מלאה של launcher_app על Linux: 17 קבצים אחרים נכשלים גם על main בלי השינוי (סביבה), פירוט ב-VERDICT.md.

### מה לא נבדק
- לא רץ על Windows אמיתי. התמונות לפני/אחרי צולמו בבדיקת ווידג'ט זמנית על Linux עם DejaVu Sans במקום Segoe UI (הבדיקה לא נכללת בקומיט).

### להחלטת המתחזקים
המונה סופר לפי החיפוש בלבד, כמו שהמדווח ביקש. אפשר גם לספור לפי כל המסננים (מותקנים, יציבות, תגית), כלומר "כמה יוצגו אם אלחץ". לא עשיתי זאת כי זה משנה את המונים גם בלי חיפוש.
