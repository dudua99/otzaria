SCOUT DONE
speed83: בחירה והעתקה של טקסט בספר ארוך. אין שינוי ואין ענף. לא נמצאה עבודה שאפשר להסיר בלי להוסיף מצב חדש.
בסיס: ראש #8678 ‏0b92e019e. מדידה בבדיקת ווידג'ט על מסך הקורא המלא (ReaderRig + TextBookViewerBloc), ספר של 2,000 שורות ארוכות, חלון 1200x800, debug. עם מדידת זמן זמנית בתוך onSelectionChanged, שהוסרה (instrumentation.diff).
- גרירת בחירה: 0.7 בניות לתזוזה. 20-24 ms לתזוזה ב-debug, מתוכם 5.8-7 ms בקוד של האפליקציה. הגרירה כבר טופלה: 3f618fb3b (מטמון שורות) ו-selection_drag_rebuild_test (שכבת התפריט).
- UpdateSelectedTextForNote בכל תזוזה: 3.5 בניות למצב. זול.
- Ctrl+A: 37-83 ms אחרי הפעם הראשונה, 16-17 בניות. הקריאה הכפולה ל-onSelectionChanged באה מ-Flutter (clearSelection בתוך selectAll).
- העתקה: speed66. צורת הדף: speed69. לא נמדדו שוב.
נבדק ונדחה:
- לדחות את חישוב המיקום לסוף הגרירה: משנה את מה שחלונית הקישורים והתוספים רואים בזמן הגרירה (כלל: שום דבר שהמשתמש רואה לא משתנה).
- לדלג על בניית האירוע לתוספים כשאין תוסף פעיל: בערך 0.6 ms לתזוזה ב-debug (כ-3%). צריך שאילתה חדשה על ה-dispatcher, ומוסיף שורות. מתחת לסף.
ממצא צדדי (התנהגות, לא מהירות, לא תוקן): text_book_screen._onSelectedTextChanged קורא ל-TourCubit.recordInteraction(textSelected) בכל תזוזה של גרירה, ולכן _textSelectionCount (הטיפ "מילון בתפריט ההקשר") עולה פעם לכל תזוזה ולא פעם לכל בחירה. גרירה אחת נספרת כעשרות בחירות. אם רוצים, שורה נפרדת עם החלטה: האם לספור רק בסוף הגרירה.
שחזור: להחיל את instrumentation.diff על 0b92e019e, להעתיק את sel_measure_test.dart ל-test/zz_scratch/, ולהריץ flutter test test/zz_scratch/sel_measure_test.dart. מדפיס SEG / SEL / DRAG / EMIT / ROUND.
