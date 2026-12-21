## #7984 — קיצור ישיר לחיפוש בכותרות הניווט: כבר קיים ב-dev

**ממצא:** ב-upstream/dev ‏(a1ec75174) הקיצור Ctrl+Shift+L (פתיחה/סגירה של חלונית הניווט) והכפתור פותחים את החלונית כשהמיקוד כבר בשדה "איתור כותרת". זה נכון גם בספר טקסט וגם ב-PDF. מקור: d7948ffdef, PR #5125 ‏(#5115, ‏16.11.2026).

**המסלול בקוד**
- `lib/shortcuts/keyboard_shortcuts.dart`: הקיצור שולח בטקסט `ToggleLeftPane`, וב-PDF ‏`toggleNavPaneNotifier` ← `_setLeftPaneVisibility`. זו אותה פעולה של הכפתור `NavPanelToggleButton`.
- `lib/text_book/view/text_book_screen.dart`: בפתיחת החלונית `resolveLeftPaneSearchFocus` ← `_focusActiveTabSearchField` ממקד את שדה הלשונית הפעילה. זה קורה במסך רחב בלבד: במסך צר אין מיקוד, במכוון, כדי לא לפתוח מקלדת.
- הקלדה מסננת. ↓/↑ מדפדפים בתוצאות. Enter פותח את הכותרת המסומנת (`toc_navigator_screen.dart`, ‏`onSubmitted` ← `_openHighlightedEntry`), והמיקוד חוזר לשדה. Esc ראשון מנקה את השדה, ו-Esc נוסף סוגר רק חלונית צפה (`NavPanelSearch.handleFieldKey`).

**בדיקות קיימות על dev** (`flutter test -j 1`, ‏93/93 עוברות):
- `test/text_book/view/text_book_left_pane_focus_width_test.dart`: "מסך רחב: שדה הכותרת מקבל פוקוס בכל פתיחה של החלונית".
- `test/pdf_book/pdf_restored_search_pane_test.dart`: "ניווט PDF קבוע ומיקוד בטוח". אחרי לחיצה על הכפתור, ברוחב 1600 שדה המתאר ממוקד.
- `test/text_book/view/toc_navigator_screen_test.dart`: חץ למטה/למעלה מדפדף, והמיקוד נשאר בשדה.
- `test/widgets/nav_panel_search_test.dart`, `test/text_book/view/text_book_nav_panel_preserved_test.dart`.

## להחלטת המתחזקים
- בחלונית מעוגנת, Esc מנקה את השדה אבל לא מחזיר את המיקוד לטקסט הספר. המדווח ביקש "לצאת עם esc". זה שינוי קטן אם רוצים אותו. לא מומש כאן.
