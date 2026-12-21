# #7974 — דרך מקלדת ל"ערוך חיפוש" במצב "אין תוצאות" (מחקר, בלי שינוי קוד)

בסיס: upstream/dev 96f094866. בדיקת המחקר: wip/fix-7974 @ 1d1c30d45, בקובץ test/search/tantivy_full_text_search_top_bar_test.dart, בדיקה בשם '7974 מחקר' (4 וריאציות: 1400/700 × LTR/RTL).
פקודה: `flutter test test/search/tantivy_full_text_search_top_bar_test.dart --plain-name 7974` → 00:04 +4: All tests passed!

## ממצא
- המיקוד אחרי חיפוש: `search_tab_content`. ראו _focusTabContent ו-_requestSearchFieldFocus ב-lib/search/view/tantivy_full_text_search.dart.
- Tab 1: "הצג ניווט". Tab 2: שורת מילות החיפוש (OtzariaSearchDisplayBar עם tooltip "ערוך חיפוש" ו-onTap: widget.onEditSearch, ב-lib/search/view/search_results_layout.dart:431). זה InkWell, ולכן Enter ו-רווח מפעילים אותו (ActivateIntent).
- Enter על השורה פותח SearchDialog(editTab: tab) (_openEditDialog).
- המשך Tab: הכפתור "ערוך חיפוש" של המצב הריק (ActionButton.recommended ב-tantivy_search_results.dart:216). Tab ×6 ברוחב 1400, Tab ×5 ברוחב 700. Enter ו-רווח פותחים את הדיאלוג.
- Ctrl+F במסך החיפוש: לא פותח כלום.
- Ctrl+Shift+F: דיאלוג חיפוש חדש עם ההקלדה האחרונה. החיפוש נפתח בכרטיסייה חדשה.

## לוג הבדיקה
```
[1400.0] start focus: search_tab_content 
[1400.0] Ctrl+F opened SearchDialog: false; focus search_tab_content 
[1400.0] query bar reached after 2 Tab: FocusNode Tooltip(ערוך חיפוש)
[1400.0] Enter on query bar opened SearchDialog: true
[1400.0] focus after closing dialog: FocusNode Tooltip(ערוך חיפוש)
[1400.0] restart focus: search_tab_content 
[1400.0] tab 1: FocusNode Tooltip(הצג ניווט)
[1400.0] tab 2: FocusNode Tooltip(ערוך חיפוש)
[1400.0] tab 3: FocusNode Tooltip(הסתר תצוגה מקדימה)
[1400.0] tab 4: FocusNode Tooltip(מיון)
[1400.0] tab 5: FocusNode Tooltip(איחוד תוצאות)
[1400.0] tab 6: FocusNode ActionButton(ערוך חיפוש)
[1400.0] RESULT barAt=2 buttonAt=6
[1400.0] pressing LogicalKeyboardKey#2604c(keyId: "0x10000000d", keyLabel: "Enter", debugName: "Enter") on FocusNode ActionButton(ערוך חיפוש)
[1400.0] LogicalKeyboardKey#2604c(keyId: "0x10000000d", keyLabel: "Enter", debugName: "Enter") opened SearchDialog: true
[1400.0] pressing LogicalKeyboardKey#5aa20(keyId: "0x00000020", keyLabel: " ", debugName: "Space") on FocusNode ActionButton(ערוך חיפוש)
[1400.0] LogicalKeyboardKey#5aa20(keyId: "0x00000020", keyLabel: " ", debugName: "Space") opened SearchDialog: true
[700.0] start focus: search_tab_content 
[700.0] Ctrl+F opened SearchDialog: false; focus search_tab_content 
[700.0] query bar reached after 2 Tab: FocusNode Tooltip(ערוך חיפוש)
[700.0] Enter on query bar opened SearchDialog: true
[700.0] focus after closing dialog: FocusNode Tooltip(ערוך חיפוש)
[700.0] restart focus: search_tab_content 
[700.0] tab 1: FocusNode Tooltip(הצג ניווט)
[700.0] tab 2: FocusNode Tooltip(ערוך חיפוש)
[700.0] tab 3: FocusNode Tooltip(מיון: לפי סדר הדורות)
[700.0] tab 4: FocusNode Tooltip(איחוד תוצאות: ללא איחוד)
[700.0] tab 5: FocusNode ActionButton(ערוך חיפוש)
[700.0] RESULT barAt=2 buttonAt=5
[700.0] pressing LogicalKeyboardKey#2604c(keyId: "0x10000000d", keyLabel: "Enter", debugName: "Enter") on FocusNode ActionButton(ערוך חיפוש)
[700.0] LogicalKeyboardKey#2604c(keyId: "0x10000000d", keyLabel: "Enter", debugName: "Enter") opened SearchDialog: true
[700.0] pressing LogicalKeyboardKey#5aa20(keyId: "0x00000020", keyLabel: " ", debugName: "Space") on FocusNode ActionButton(ערוך חיפוש)
[700.0] LogicalKeyboardKey#5aa20(keyId: "0x00000020", keyLabel: " ", debugName: "Space") opened SearchDialog: true
```
(השגיאה "Could not find the correct Provider<IndexingBloc>" שהודפסה אחרי פתיחת הדיאלוג נובעת רק מה-harness, שאין בו IndexingBloc לדיאלוג. הדיאלוג נפתח בפועל.)

## אפשרויות אם צריך קיצור ייעודי (להחלטת הבעלים; לא מומש)
(א) קיצור ייעודי בלי מקש ברירת מחדל (כמו #6911).
(ב) Ctrl+F הקיים יפתח "ערוך חיפוש" בכרטיסיית חיפוש. זה CallbackShortcuts עם currentWindowSearchActivator סביב ה-Focus ב-tantivy_full_text_search.dart, באותו דפוס כמו personal_notes_screen.dart:411.
(ג) לא לטפל, ולענות למדווח (REPLY.md).
