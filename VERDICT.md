READY
QA בלתי תלוי ל-ta13-10 (notes/testaudit.md סעיף 4). לא נדחפו קומיטים — הענף נשאר כפי שהוא.
ענף: test/audit-indexing-ta13-10 , head 0d4090cb6
כותרת PR: בדיקות indexing: הסרת בדיקה כפולה אחת
- שורת REMOVE היחידה: הבדיקה שהוסרה ("automatic policy considers CPU, RAM...") מכוסה במלואה ע"י :5 "decision reasons preserve thresholds..." — אותו מסלול (reason/useEconomy), עם גבולות מדויקים ובדיקת הסיבה; כל אחד מ-6 המקרים שלה נופל בענף שנבדק שם.
- מוטציות (5, כולן מפילות את test/indexing הנותר): cpuCount<=3; mobile כבוי; totalRamMb<4096; availableRamMb<512; normal=>true.
- "מי משתמש היום": אומת — indexing_repository.dart:222 (useEconomy), indexing_run_diagnostics.dart:25 (reason).
- רק test/ שונה; הקובץ לא ב-testaudit-openprs.txt ואף PR פתוח (102 נבדקו) לא נוגע בו; אין תגיות issue בבדיקה שהוסרה.
- test/indexing: בסיס 540/0, ענף 539/0 (flutter 3.50.1) — זהה לטענה.
- dart analyze + dart format נקיים.
- merge-tree מול upstream/dev הנוכחי (41 קומיטים קדימה) נקי; אין קונפליקט חדש מול 102 PR פתוחים (#6316 מתנגש כבר עם dev ב-text_book_screen.dart, ללא שינוי).
- אין שינוי חזותי; אין צורך בבדיקה מקומית.
