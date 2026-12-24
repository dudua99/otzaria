READY
ענף: refactor/unused-assets-r24-assets @ 87032fbbd (3 קומיטים מעל upstream/dev 4d8293300). הקומיטים: בדיקה שנכשלת על dev, ‏Database.sq, זהויות round2.
כותרת PR: ניקוי: קבצים שנארזים באפליקציה בלי משתמש (Database.sq וזהויות המודל round2)
הערכה: ניקוי קטן. ‏16,727 בתים גולמיים (כ-3.5 KB דחוס), ‏−402 שורות ב-lib/, ו-14→13 קריאות נכס ב-QueryLoader.initialize. כדאי בעיקר כי Database.sq הוא העתק סכמה שגוי, שחסרות בו 23 טבלאות ואינדקסים. אם זה קטן מדי ל-PR, אפשר לוותר עליו.
סריקה (הרשימה ב-BODY.md, "מה נבדק ונשאר"): ה-pubspec אורז 90 קבצים שלנו, 9.68 MB. לכל קובץ יש משתמש, חוץ מ:
- Database.sq: אין בו אף שאילתה בשם בכל עשר הגרסאות שלו. אף קוד מעולם לא קרא loadQueries('Database.sq') (נבדק ב-git log --all -S). נוצר ב-3e2e0ab1d. תקדימים: #2149 (LineRefQueries.sq) ו-#3317.
- assets/semantic/meivin-round2{,-windows}-onnx/model.json: הקורא האחרון ב-lib הוסר ב-138dc9a12 (ypl, 31.10). שלוש בדיקות משתמשות בהם, ולכן הם עברו ל-test/semantic_search/fixtures ולא נמחקו.
לא נמצאו קבצים כפולים לפי sha256. בצד ה-native (פריימי splash, אייקונים, ‏ico) לכל קובץ יש משתמש. ספריות native, ‏onnxruntime ו-vcredist מגיעות מתלויות, ולכן הן מחוץ ליחידה. לא נבנה מתקין, והגודל הדחוס הוא הערכה (gzip/xz).
רק בריפו, לא נארזים: linux/assets/otzaria.png (‏10 KB) אף קוד לא הזכיר מאז 5ad379e98, ולא נגעתי בו. ‏images/ משמש את README.
תמונות גדולות מהתצוגה (לדיווח בלבד): icon.png ‏1024² ‏1.1 MB; ‏notnim_gav.png ‏2480×3508; חמישה לוגואים של 150–350 KB שמוצגים ב-50×50.
להחלטת המתחזקים: palmoni5 עדכן את Database.sq לאחרונה ב-4651efe00 (21.7). ייתכן שמישהו משתמש בו כתיעוד סכמה, אבל אין על כך החלטה כתובה, ומאז הוא לא עודכן.
בדיקות: הבדיקות החדשות נכשלות על dev (['Database.sq'], שני קובצי round2) ועוברות בענף. בתיקיות test/migration, ‏semantic_search ו-data_providers ובעוד שני קבצים: בענף 1906/4/4, על dev 1904/4/4. אותם 4 כשלים, שנובעים מהרצה כ-root.
flutter analyze על כל הפרויקט נקי. dart format נקי. ui_lint: אפס חדשות. pubspec.lock לא השתנה, וב-pubspec.yaml רק רשימת הנכסים השתנתה (−2 שורות).
קונפליקטים: אף אחד מ-47 ה-PR הפתוחים לא נוגע ב-pubspec.yaml, ב-query_loader.dart, ב-sql/ או ב-assets/semantic.
אין שינוי ויזואלי.
שחזור: רשימת הקבצים: לכל שורה ב-flutter/assets של pubspec, find <dir> -maxdepth 1 -type f (או הקובץ עצמו), ועוד נכסי fonts. לכל קובץ: git grep -lF <basename> -- . ':!pubspec.yaml'. אחר כך flutter test test/migration/database/query_loader_files_test.dart test/semantic_search/semantic_identity_assets_test.dart על dev ועל הענף.
