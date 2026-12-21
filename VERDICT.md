NOT READY
ALREADY FIXED: d7948ffdef PR #5125 (palmoni5, "ניווט: שדה חיפוש קבוע ומיקוד בפתיחה (#5115)", מוזג 16.11, merge 5cbe43918e) — על upstream/dev a1ec75174 הקיצור Ctrl+Shift+L (וגם הכפתור) פותח את חלונית הניווט עם המיקוד בשדה "איתור כותרת", בספר טקסט וב-PDF.
הוכחה בקוד: keyboard_shortcuts.dart — בטקסט ToggleLeftPane, ב-PDF toggleNavPaneNotifier → _setLeftPaneVisibility, אותה פונקציה של כפתור NavPanelToggleButton. בפתיחה text_book_screen._buildLeftPaneContent → resolveLeftPaneSearchFocus → _focusActiveTabSearchField (מסך רחב בלבד; במסך צר במכוון אין מיקוד, כדי לא לפתוח מקלדת).
הוכחה בבדיקות (על upstream/dev, ‏-j 1, ‏93/93 עוברות): text_book_left_pane_focus_width_test ("מסך רחב: שדה הכותרת מקבל פוקוס בכל פתיחה של החלונית"), pdf_restored_search_pane_test ("ניווט PDF קבוע ומיקוד בטוח": בלחיצה על הכפתור ב-1600 השדה של OutlineView ממוקד), toc_navigator_screen_test (חץ למטה/למעלה מדפדף בתוצאות והמיקוד נשאר בשדה), nav_panel_search_test, text_book_nav_panel_preserved_test.
שאר הבקשה: הקלדה מסננת כותרות; חיצים מדפדפים; Enter פותח את הכותרת המסומנת (toc_navigator_screen.dart onSubmitted → _openHighlightedEntry) והמיקוד חוזר לשדה; Esc ראשון מנקה את השדה, ו-Esc נוסף סוגר רק חלונית צפה (NavPanelSearch.handleFieldKey).
פער קטן (להחלטת המתחזקים, לא מומש): בחלונית מעוגנת Esc לא מחזיר את המיקוד לטקסט הספר. המדווח ביקש "לצאת עם esc".
המדווח על 0.9.98+99803; palmoni5 (21.12 18:38Z): בגרסה הבאה המיקוד כבר בשדה — תואם לממצא.
לא נדרש קוד, אין ענף. אין הגדרה חדשה.
