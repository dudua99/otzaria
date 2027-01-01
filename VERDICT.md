READY
חזרה ל-pdfrx מ-pub.dev: ההצמדה Otzaria/pdfrx @ b6f53307 היא קומיט אחד מעל 5ac52cd8 (שנמצא ב-3.9.0), והקומיט הזה זהה שורה בשורה ל-#939 שמוזג (0cfe4095) ושוחרר ב-3.9.0. אין קומיט של ההצמדה שחסר.
ענף: fix/pdfrx-390 @ a55ccaeae876fe7d8d11a7720b59e9d1d4008740 (מעל dev b4e720777, שני קומיטים).
כותרת PR: חזרה ל-pdfrx מ-pub.dev (3.9) במקום ה-fork המוצמד
שינויים: pubspec.yaml (הסרת ה-override, pdfrx ^3.9.0, pdfrx_engine ^0.11.0); pubspec.lock רק pdfrx 3.9.1 + pdfrx_engine 0.11.1 (ה-quoting של window_manager נשמר כמו ב-dev); שתי בדיקות PDF הותאמו. אין שינוי ב-lib.
אין כאן issue ולכן אין Fixes; המקור: TODO ב-pubspec.yaml (prbody/todo0101-fix).
בדיקות (227 קבצים: כל מה שמייבא pdfrx + test/pdf_book + test/printing, -j 1):
- dev: 2759/0. הענף לפני התאמה: 2757/2. הענף: 2759/0.
- שתי הבדיקות שנכשלו הניחו התנהגות של 3.8.1: עמוד הפתיחה ב-microtask (3.8.2 #935 קובע אותו באותה פריסה) ו-stack path של pdf_viewer.dart (פוצל ל-internals/). הדרישה של כל בדיקה נשמרה.
flutter analyze על כל הפרויקט: נקי. dart format: נקי.
merge-tree מול 64 PR פתוחים: אין התנגשות חדשה.
להחלטה (ב-BODY): Otzaria/pdfrx#26 (שלנו, #8332) מבוסס על b6f53307 ולא מוחל על 3.9 (pdf_viewer.dart פוצל). אם רוצים אותו ב-fork, צריך להעביר אותו ל-internals/pdf_viewer_text_selection.dart על pdfrx-v3.9.1 ולהצמיד שוב, או לשלוח ל-upstream. זו הסיבה היחידה שמצאתי להישאר על ה-fork.
סביבה: super_native_extensions צריך rustup 1.99.0 ו-libgtk-3-dev כדי לבנות native assets לבדיקות.
אין שינוי חזותי; בלי צילומים. לבדיקה ידנית אפשר לפתוח ספר PDF, להחליף מסמך (רענון) ולקפוץ לעמוד.
