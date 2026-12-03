NOT READY
סיבה: כבר תוקן ב-upstream/dev (לפחות בלשוניות תוספים) — אחרי הגרסה של המדווח.
- התסמין ("Ctrl+Tab אחרי Ctrl+Shift+Tab הולך אחורה פעם אחת") = Shift מיושן שנשאר רשום ב-Flutter אחרי ששוחרר בתוך ה-WebView, ואז הגשר של התוסף (PluginHostShortcuts.dispatch) מזריק Ctrl+Tab בזמן ש-isShiftPressed=true ← NavigateToPreviousTab.
- תוקן ב-2e1ae1177 "תיקון #3500: שחרור מקשי צירוף מיושנים בגשר התוספים" (נכנס ל-dev ב-2.12.2026). הערת הקוד שם אף אומרת במפורש "עלול ... להפוך Ctrl+Tab לאחור".
- המדווח על 0.9.98 (+99803); אף תג 0.9.98 (801/807/809) לא מכיל את 2e1ae1177 — לכן palmoni5 לא שחזר "בגרסה עדכנית".
אימות אמיתי (Flutter 3.50.1, upstream/dev 0cce7d14b):
- בדיקות #3500 ב-test/shortcuts/keyboard_shortcuts_test.dart: על dev 21/21 עוברות.
- עם plugin_host_shortcuts.dart מלפני 2e1ae1177: כולן נכשלות; בפרט "fixed:ctrl+tab אחרי Shift Left": Expected 2, Actual 0 — כלומר Ctrl+Tab מלשונית 1 הלך אחורה ל-0, בדיוק התסמין בדיווח.
PDF: לשונית PDF (pdfrx) אינה WebView — כל המקשים עוברים דרך ה-embedder של Flutter, ש-ב-Windows מסנכרן את מצב ה-modifiers בכל אירוע. לא מצאתי מסלול קוד שבו Shift נשאר מיושן ב-PDF, ואין דרך לשחזר מקלדת Windows אמיתית כאן. לא מנחשים (כלל 1.12).
המלצה: לבקש מהמדווח לבדוק בגרסת dev/הגרסה הבאה (שכוללת את #3500), ואם ב-PDF זה עדיין קורה — רצף מקשים מדויק (מאיזו לשונית לאיזו, האם הפוקוס בתוך ה-PDF/בחיפוש של ה-PDF, איזה Shift/Ctrl — שמאלי/ימני).
אם ישוחזר ב-PDF על dev — להחזיר לתור עם הרצף.
לא נדחף ענף תיקון; ענף עבודה מקומי בלבד.
