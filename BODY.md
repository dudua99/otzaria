## מה השתנה

הסרת בדיקה כפולה אחת בבדיקות בדיקת הביצועים של PDF במק. קובץ: test/tool/perf_probe/installed_plugin_pdf_macos_test.dart.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | ראו היסטוריית הענף | installed_plugin_pdf_macos_test.dart:76, 'hashes bundled files while Apple images may live in shared cache' | tool/perf_probe/src/installed_pdf_macos_contract.dart (בודק חוזה לכלי מדידה) | בודקת בעיקר את נתוני הבדיקה עצמם ואז את אותה קבלה של התמונות התקינות | installed_plugin_pdf_macos_test.dart:68, 'accepts loaded framework owners and hashes without Windows DLLs' | הוסרה. מוטציה: הקוד הנבדק דורש קובץ נוסף ברשימת הקבצים — שתי הבדיקות הנשארות נכשלות |

## קוד מת (לא שונה ב-PR הזה)

לא נמצא.

## בדיקות

- ספירת בדיקות בקובץ: בסיס 22 → ענף 21 (מוריד אחת).
- `dart analyze` על הקובץ: ללא בעיות. `dart format`: נקי.
- ההבדל מול הבסיס נוגע רק בקובץ אחד תחת test/.
- לא הורצה כל הסוויטה.

<!-- SUITE -->
