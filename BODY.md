## מה השתנה

בדיקות כלי מדידת הביצועים (perf_probe): הסרת בדיקה כפולה אחת ואיחוד שתי בדיקות חוזרות לאחת. קבצים: test/tool/perf_probe/installed_plugin_pdf_macos_test.dart, test/tool/perf_probe/android_startup_fixture_test.dart.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | ראו היסטוריית הענף | installed_plugin_pdf_macos_test.dart:76, 'hashes bundled files while Apple images may live in shared cache' | tool/perf_probe/src/installed_pdf_macos_contract.dart (חוזה לכלי מדידה) | בודקת בעיקר את נתוני הבדיקה עצמם ואז את אותה קבלה של התמונות התקינות | installed_plugin_pdf_macos_test.dart:68, 'accepts loaded framework owners and hashes without Windows DLLs' | הוסרה. מוטציה: הקוד הנבדק דורש קובץ נוסף ברשימת הקבצים — שתי הבדיקות הנשארות נכשלות |
| 2 | ראו היסטוריית הענף | android_startup_fixture_test.dart, 'startup does not create a missing user-state database' | integration_test/support/android_startup_fixture.dart (AndroidStartupFixture) | אותו תרחיש כמו הבדיקה הראשונה בקובץ (פתיחה ראשונה ואז חוזרת, אין קובץ user_state.db), רק על נתיב אחד | android_startup_fixture_test.dart, 'measured opens do not create a missing user state database' (הבדיקה הראשונה, שהורחבה) | אוחדה: הבדיקה הראשונה בודקת עכשיו את שני הנתיבים גם אחרי פתיחה חוזרת. מוטציה: יצירת user_state.db בפתיחה חוזרת — הבדיקה המאוחדת נכשלת |

## קוד מת (לא שונה ב-PR הזה)

לא נמצא.

## בדיקות

- ספירת בדיקות בקבצים שנגעו: macos 22 → 21, android_startup_fixture 15 → 14.
- `dart analyze` על הקבצים: ללא בעיות. `dart format --set-exit-if-changed`: נקי.
- ההבדל מול הבסיס נוגע רק בשני קבצים תחת test/.
- לא הורצה כל הסוויטה.

<!-- SUITE -->
