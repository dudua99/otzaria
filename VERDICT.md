READY
speed81 QA: התיקון נכון ובטוח, אבל המספר העיקרי של ה-BODY המקורי אינו נכון באפליקציה.
ממצא: במעבר כרטיסייה אמיתי (TabsBloc משנה currentTabIndex ו-TickerMode נגזר ממנו, כמו ב-ReadingScreen) PdfBookScreen נבנה 4 פעמים ו-3,952 ווידג'טים גם בבסיס וגם בענף. הסיבה: ה-BlocListener של _isShown (pdf_book_screen.dart:4621) קורא ל-setState, כי הבנייה קוראת את _isPdfVisible. הבדיקה של המחבר הדליקה וכיבתה TickerMode בלי TabsBloc, ולכן ראתה 3,912 -> 44. במסך ה-PDF נחסכת רק ריצה של didChangeDependencies בכל מעבר.
החיסכון האמיתי: כרטיסיית מפרשי ה-PDF עם חלונית ניווט פתוחה, 2,738 -> 50 ווידג'טים בשני מעברים הלוך-חזור (כ-670 לכל מעבר). אין לה listener אחר, ו-_BackgroundTabMediaQuery מחזיר אותו MediaQuery, כך שאין בנייה מסיבה אחרת.
commit QA (בלי שינוי לוגיקה): 8b0c46fbe — ההערה בקוד ושם הבדיקה ב-pdf_tab_switch_rebuild_test תוקנו למה שנבדק באמת. BODY.md נכתב מחדש עם המספרים הנכונים.
ענף perf/tabswitch-0101 @ 8b0c46fbe379a93ecb9b8e5b199dbf7141f11f67.
כותרת PR מוצעת: ביצועים: מעבר כרטיסייה אינו בונה מחדש את כרטיסיית מפרשי ה-PDF (נושא ה-commit של התיקון מדבר על מסך ה-PDF; אם הכותרת חייבת להיות נושא ה-commit, squash עם הכותרת המוצעת).
אין issue (שורת מהירות), אין Fixes/Refs.
נכשל על הבסיס: 3 הבדיקות החדשות נכשלו על 0b92e019e (4 בניות), עוברות בענף.
בדיקות: test/pdf_book + test/tabs + attached_external_links: ענף 2,445/0 נכשלו, בסיס 2,442/0 נכשלו.
dart analyze lib/pdf_book test/pdf_book נקי, dart format נקי, ui_lint יצא ב-0.
התנגשויות: merge-tree מול upstream/dev נקי. מול PR פתוחים שנוגעים בקבצים (8307 8337 8391 8509 8678 8690 8726): אין התנגשות חדשה. #8306 (28.12, כבר מתנגש עם dev ב-48 קבצים) מקבל קובץ מתנגש נוסף: pdf_commentators_tab_screen.dart.
רשימת PR פתוחים: api.github.com חסום כאן; נלקחו refs/pull/N/head מ-8300 ומעלה שעודכנו ב-10 הימים האחרונים.
התנהגות: המיקוד נבדק באותם רגעים ובאותם תנאים; didChangeDependencies של מסך ה-PDF לא רץ עוד במעבר, ומה שהוא עשה (WorkspaceScope.of listen, סימניות) מתעדכן ממילא מה-stream ומ-WorkspaceScope. אין שינוי שנראה למשתמש, אין הגדרה חדשה.
הצעה להמשך (לא בענף הזה): בניית PdfBookScreen בכל מעבר נובעת מ-setState ב-listener של _isShown; רק מה שקורא _isPdfVisible בבנייה צריך אותה.
אין צורך בבדיקה ויזואלית.
