READY
speed91 (שורת מהירות, אין issue, אין Fixes/Refs). ענף perf/lifecycle-0101 @ d8729fed7, על upstream/dev d568bacbf.
כותרת PR: ביצועים: מעבר לתוכנה אחרת וחזרה אינו בונה מחדש את מסך ה-PDF
השינוי: setState הוסר מ-PdfBookScreen.didChangeAppLifecycleState. AppLifecycleListener בונה מחדש רק ב-onHide/onShow (מזעור ושחזור), שם בלבד משתנה _isPdfVisible. אין state שמושווה ואין השוואה שכתבנו: Flutter מזהה את המעבר. נוסף שדה listener אחד עם dispose. אם המתחזקים רואים בו state חדש, אין חלופה בלי השוואה, ולכן אין גרסה קטנה יותר.
מדידה: 5 מעברים לתוכנה אחרת וחזרה. כרטיסייה מוצגת: dev 10 בניות מסך ו-7,280 ווידג'טים, ענף 0 ו-0. ברקע: dev ‏10 ו-7,110, ענף 0 ו-100 (פוקוס של Flutter). כ-1,450 ווידג'טים לכל מסך PDF פתוח בכל מעבר.
3 קומיטים: בדיקת ספירה שנכשלת על dev; תיקון סדר המעברים ב-2 בדיקות של pdf_input_gestures_test (קפצו resumed→hidden ישירות, המנוע לא עושה את זה, ו-AppLifecycleListener עושה assert); השינוי. כל קומיט עובר analyze, והבדיקות המתוקנות עוברות גם על dev.
test/pdf_book: dev עם הבדיקה החדשה 1,341/2 נכשלו (הבדיקות החדשות). ענף 1,340/3 נכשלו לפני תיקון הבדיקות (שלוש הבדיקות של הקפיצה), אחרי התיקון gestures 27/27 ו-focus 3/3.
analyze/format נקיים, ui_lint 0, baseline ללא שינוי.
קונפליקטים: merge-tree מול 68 PRs פתוחים, אין קונפליקט חדש. 8737 8726 7528 נוגעים בקובץ בלי התנגשות. עם speed87 ‏(perf/pdfshown-0101) המיזוג נקי, ושתי הבדיקות עוברות יחד.
לא שונה (להחלטת המתחזקים): ReadingScreen שומר היסטוריה וכרטיסיות בכל inactive, כלומר בכל מעבר לתוכנה אחרת (fd9b73c3b). פירוט ב-BODY וב-TABLE.tsv.
אין שינוי ויזואלי.
