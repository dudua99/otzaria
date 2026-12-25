READY
QA בלתי תלוי של perf/pdf-panels-rebuild-btn-pdfui @ cbbc5cc2e (לא נדחפו קומיטים, לא נדרש תיקון). worker 00-F.
כותרת PR: PDF: בחירת טקסט בפאנל המפרשים ומעבר לשונית בחלונית הימנית לא בונים מחדש את כל המסך
Refs #1692 (עבודת ביצועים, אין issue שנסגר).

איכות (notes/btn.md סעיף 0). חיפשתי מקרה שבו המשתמש מקבל משהו גרוע יותר, ולא מצאתי:
- _savedSelectedText: כל הקריאות עוברות דרך _currentSelectedText, והן בתוך closures בלבד: תפריט הקשר :1231, העתקה :1129/:1244, קיצור דיווח (onKeyEvent) :1325, גרירת טקסט (SelectedTextDragRegion קורא ב-pointer-down, selected_text_drag.dart:390), ו-getSavedSelectedText :2080. אין קריאה בזמן build. _prepareFullSelection מאפס את הערך רק כשה-scope משתנה, בלי תלות בבנייה.
- _currentRightPaneTabIndex: נקרא במאזין Ctrl+Shift+C :837/:842, ב-_buildPdfContextMenuEntries :1214/:1216 (menuBuilder של AppContextMenuRegion, נקרא בפתיחת התפריט), ובהוספת הערה :6517. אין קריאה ב-build. ‏_rightPaneInitialTabIndex לא השתנה, ולכן גם ה-TabController לא נבנה מחדש.
- רצפים מהירים, חלון שני, מצב שהשתנה בזמן סגירה: לא רלוונטיים. נמחק רק setState, ואין נתונים או קריאות חדשות.

בדיקות:
- שתי הבדיקות החדשות נכשלות בבסיס (Actual <2>, Actual <7>) ועוברות בענף.
- 148 קבצים (test/pdf_book וכל מי שמייבא את pdf_book_screen או את pdf_commentary_panel), עם flutter test -j 1: ענף 1,635/0, בסיס 6bd20bed1 1,633/2 (שתי הבדיקות החדשות בלבד).
- analyze ו-format נקיים. ui_lint: 0 הפרות חדשות. tool ו-docs לא השתנו.

התנגשויות: merge-tree מול upstream/dev 5d1510840 נקי. PRs פתוחים שנוגעים בקבצים: אצל #7528, #8072 ו-#8156 אין התנגשות. ב-#3036 (קובץ אחד, tool_query.dart) וב-#6220 (6 קבצים, 3 hunks ב-pdf_book_screen) ההתנגשויות זהות מול dev ומול dev+הענף, ואין חדשה.
בדיקה חזותית: לא נדרשת, אין שינוי במראה.
