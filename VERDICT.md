NOT READY
NEEDS REPORT: בדוח e7fb8b35-b2a6-4c38-9de0-c949816c6764 לבדוק: (1) ה-commit/תאריך הבנייה של 0.9.98+99803 (המחרוזת לא השתנתה ב-dev, לכן הגרסה לא אומרת כלום), האם הוא לפני bee86f422 (17.12, #7634/#7323 — הפוקוס חוזר לתוכן אחרי שהתצוגה איבדה פוקוס); (2) האם היה פתוח טאב תוסף/WebView או חלון נוסף; (3) לוג פוקוס/מקלדת אם יש — האם אירועי מקלדת בכלל הגיעו ל-Flutter כשהקיצור "לא עבד".

לא נמצא באג בקוד, ולא שוחזר.
- Ctrl+K (key-shortcut-switch-workspace) מטופל ב-late handler הגלובלי (lib/shortcuts/keyboard_shortcuts.dart, _handleLateKeyEvent → _handleKeyEvent). אין תנאי שתלוי בפוקוס על הטקסט; ב-Flutter 3.50.1 ה-late handler רץ לכל primaryFocus שאינו null, ו-primaryFocus תמיד לפחות ה-FocusScope של KeyboardShortcuts (autofocus) או ה-rootScope.
- אין ב-lib אף handler אחר שתופס Ctrl+K או K (grep: keyK / ctrl+k מופיעים רק בברירת המחדל ובמסך ההגדרות), ו-Flutter עצמו לא ממפה Ctrl+K (DefaultTextEditingShortcuts).
- בדיקה אמיתית (widget test על upstream/dev 6e64afe72, KeyboardShortcuts + הקורא האמיתי: CombinedView רגיל וצר, SimpleTextViewer בצורת הדף, ובלי קורא): Ctrl+K עבר ל-late handler בכל מצבי הפוקוס — בתוכן הקורא, על כפתור מחוץ לטקסט, בשדה טקסט, ואחרי unfocus (הפוקוס חונה ב-scope הגלובלי) — ב-Windows, Linux ו-macOS: 60/60 עברו. הקוד: probe_snippet.dart בענף הזה.
- המסקנה: ב-Flutter הקיצור פועל בכל מצב פוקוס. התסמין "עובד רק אחרי קליק על הטקסט" מתאים למצב שבו חלון Flutter ב-Windows לא מחזיק את פוקוס המקלדת של מערכת ההפעלה (למשל אחרי WebView של תוסף — כמו ב-#7323), ואז אף קיצור לא מגיע, עד שקליק בתוכן מבקש פוקוס. זו השערה — לפי כלל NO GUESSING לא מתקנים בלי הדוח.
- WINDOWS-LOCAL-CHECK: ב-dev העדכני ב-Windows: לפתוח ספר טקסט, ללחוץ על הסרגל העליון / רשימת הטאבים / חלונית הניווט (לא על הטקסט), ללחוץ Ctrl+K; לחזור על זה גם אחרי מעבר מטאב תוסף. אם זה עובד — לסגור כמתוקן ב-#7634 (bee86f422). אם לא — לבדוק גם Ctrl+W/Ctrl+Tab באותו מצב (אם גם הם לא עובדים, המקלדת לא מגיעה ל-Flutter).
אין ענף תיקון ואין commits. לא נגעתי בקוד.
