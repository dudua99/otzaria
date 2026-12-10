## מה ביקשו
סעיף 6 ב-#6996: "להחליף את שם ההגדרה "כתב" למשהו נורמלי".

"כתב" הוא שם הלשונית במסך ההגדרות שמרכזת את הגדרות הטקסט בספרים: גופן טקסט וגופן מפרשים, גודל גופן, מרווח בין שורות, רוחב הטקסט, מצב קריאה בתנ"ך ובתלמוד, תצוגת הטקסט (ניקוד, טעמים, פיסוק) והעתקה.

## השינוי
השם **"כתב"** הוחלף ב-**"טקסט"**:
- זה המונח שכבר משמש בשורות הלשונית עצמה: "גופן טקסט", "רוחב הטקסט", "תצוגת הטקסט", "הגדרות גופן ועיצוב".
- זה גם השם שהלשונית כבר הציגה באנגלית ("Text"), והמפתח "טקסט" → "Text" כבר קיים בקטלוג התרגום.
- זו מילה אחת, כמו שאר הלשוניות (מראה, ספרייה, כלים, מערכת).

השם הופיע בשלושה מקומות, וכולם עודכנו:
- רשימת הלשוניות במסך ההגדרות (`settings_screen.dart`);
- כותרת הלשונית בתוצאות חיפוש ההגדרות (`settings_search_results_view.dart`);
- טקסט שלב הסיור של ההגדרות ("כאן תוכל להתאים אישית מראה, טקסט, ספרייה…", `tour_steps.dart`).

גם הקישור העמוק `otzaria://open/settings/text` מתועד עכשיו כ"הגדרות › טקסט" (`docs/deep_links.md` וההערה ב-`external_uri_router.dart`). `tour_steps.dart` עוצב לפי הפורמטר, כי הוא השתנה ב-PR (ב-upstream/dev הוא לא היה מפורמט).

המפתח "כתב" הוסר מ-`settings_en.arb` והקטלוג `settings_catalogs.g.dart` חולל מחדש (`dart run tool/generate_settings_l10n.dart`). אין שינוי בהתנהגות ואין הגדרה חדשה.

Refs #6996

## צילומים מהאפליקציה
זו בניית Linux אמיתית של אוצריא שרצה על Xvfb עם ספרייה v41, ממשק בעברית, חלון בגודל 1536x864. מסך ההגדרות פתוח על הלשונית.

לפני ("כתב"):
![לפני](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v6-real/before_settings_text_tab.png)

אחרי ("טקסט"):
![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v6-real/after_settings_text_tab.png)

## בדיקות
- חדשה: `settings_screen_language_test.dart`: בעברית הלשונית נקראת "טקסט" ולא "כתב". על upstream/dev היא נכשלת.
- `settings_screen_test.dart` ובדיקת הביצועים `design_system_hot_paths_perf_test.dart` חיפשו את הלשונית לפי השם "כתב". שתיהן עודכנו ל"טקסט".
- `flutter test -j 1 test/settings test/tour test/perf/design_system_hot_paths_perf_test.dart`:
  - ענף: 1456 עברו, 2 דולגו, 2 נכשלו.
  - upstream/dev עם הבדיקה החדשה: 1456 עברו, 2 דולגו, 3 נכשלו (הבדיקה החדשה, ועוד אותם שני כשלונות).
  - שני הכשלונות המשותפים לא קשורים לשינוי: `personal_books_import_service_test` (תיקייה בלי הרשאת כתיבה) ו-`orphan_library_service_test` (כשל בסריקת ענף). שניהם בודקים הרשאות קבצים, ובסביבת הבדיקה ההרצה היא כ-root.
- אין ב-upstream/dev שימוש חדש בשם "כתב" ללשונית מעבר למה שהענף מעדכן.
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים בקבצי ה-Dart שנגעתי בהם. `tool/ui_lint_cli.dart`: 86 הפרות, כמו בבסיס.
- `git merge-tree` מול upstream/dev נקי. אין התנגשות חדשה מול ראשי PR שלא מוזגו (מ-#6700 ואילך).

<!-- SUITE -->
