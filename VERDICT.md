EXISTS
דרך מקלדת קיימת כבר ב-dev (96f094866), בלי קוד חדש ובלי מקש חדש: Tab ×2 ואז Enter (או רווח).
אחרי חיפוש, המיקוד בתוכן כרטיסיית החיפוש (search_tab_content, _focusTabContent ב-tantivy_full_text_search.dart). Tab ראשון = "הצג ניווט", Tab שני = שורת מילות החיפוש בסרגל העליון (OtzariaSearchDisplayBar, tooltip "ערוך חיפוש", onTap: onEditSearch; search_results_layout.dart:431). Enter או רווח עליה פותחים את דיאלוג העריכה (SearchDialog(editTab)), אותה פעולה כמו הכפתור "ערוך חיפוש".
המשך Tab מגיע גם לכפתור "ערוך חיפוש" שבמצב הריק: Tab ×6 ברוחב 1400 (Tab ×5 ברוחב 700), ושם Enter ו-רווח פותחים את אותו דיאלוג.
שורת השאילתה קיימת בכל מצב (גם כשיש תוצאות), כך ש-Tab Tab Enter תמיד פותח עריכה.
הוכחה: בדיקת widget על TantivyFullTextSearch המלא (אותו harness כמו tantivy_full_text_search_top_bar_test.dart), ב-LTR וב-RTL, ברוחב 1400 וברוחב 700. כל 4 הריצות עברו. הבדיקה ב-wip/fix-7974 @ 1d1c30d45 (test '7974 מחקר'), והלוג ב-BODY.md.
לא קיים: Ctrl+F (קיצור "חיפוש בספר הפתוח") במסך החיפוש לא עושה כלום (נבדק). Ctrl+Shift+F ("חיפוש חדש") פותח דיאלוג חדש עם ההקלדה האחרונה (loadLastTyping). השליחה שלו פותחת כרטיסייה חדשה (AddTab) ולא מעדכנת את הכרטיסייה בלי התוצאות.
הסתייגות (לא נבדק באפליקציה האמיתית): הבדיקה מרנדרת את מסך החיפוש לבד. בחלון המלא (פס כרטיסיות וסרגל ניווט) מדיניות ReadingOrder עלולה לשנות את מספר הלחיצות על Tab עד השורה. REAL-APP-CHECK: חיפוש בלי תוצאות → Tab, Tab → לבדוק שהמסגרת על שורת מילות החיפוש → Enter → נפתח "ערוך חיפוש". אם נדרשות יותר לחיצות, לרשום כמה.
אם המתחזקים מחליטים ש-Tab Tab Enter לא מספיק (palmoni5: "אולי קיצור ייעודי, אם לא קיים"): להחלטת הבעלים (OWNER DECISION: new shortcut key). אין מימוש בענף.
 (א) קיצור ייעודי "ערוך חיפוש" בלי מקש ברירת מחדל, כמו #6911: ShortcutValidator.defaultShortcuts + handler ב-TantivyFullTextSearch שקורא ל-_openEditDialog.
 (ב) בלי מקש חדש: Ctrl+F (currentWindowSearchKey) בכרטיסיית חיפוש יפתח את _openEditDialog. כרגע הוא לא עושה שם כלום. ההוספה תהיה CallbackShortcuts(currentWindowSearchActivator(context) → _openEditDialog) סביב ה-Focus של tantivy_full_text_search.dart:268. אותו דפוס כמו personal_notes_screen.dart:411.
 (ג) לא לטפל, ולענות למדווח עם Tab Tab Enter (REPLY.md).
Enter לבדו לא נבדק כפתרון, כי palmoni5 כתב "אנטר איננו נכון".
אין PR ואין הערות ב-GitHub.
