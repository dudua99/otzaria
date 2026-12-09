# #6711 — PDF נפתח בעמוד שאחרי הדף המבוקש: שוחזר באפליקציה האמיתית, וכבר תוקן ב-dev (#6746)

לא נדרש PR. ההמלצה היא לסגור את #6711 עם ההסבר שלמטה.

## מה נבדק
בדקתי באפליקציה האמיתית (Linux build על Xvfb, ספרייה v41, ו-PDF הבבלי האמיתי `talmud_bavli_latest.tar.zst` מ-otzaria-library) את פתיחת "ברכות" בדף ג. בכל נקודות הכניסה, עם תצוגת ספר ובלעדיה (`keyPdfBookViewByDefault`). הבדיקה רצה בשתי גרסאות:
- **גרסת המדווח** 0.9.98.3, קומיט 463030539 (Flutter 3.47.7), עם "פתיחת בבלי כ-PDF" (`key-talmud-bavli-open-format=pdf`).
- **upstream/dev** 7c1e54762 (Flutter 3.50.1).

ב-PDF של ברכות יש עמוד אחד לכל עמוד גמרא, בלי שער: עמוד 1 = ב., עמוד 2 = ב:, עמוד 3 = ג., עמוד 4 = ג:.
בטקסט (DB v41, ספר 103) "דף ג." מתחיל בשורה 36 ו"דף ג:" מתחיל בשורה 52, כלומר יש 16 שורות בעמוד.

## הממצא
בגרסת המדווח, `PageMap.textToPdf` עיגל את האינטרפולציה לעמוד הקרוב (`round`). לכן כל שורה בחציו השני של עמוד ג. (שורות 44–51) נפתחה ב-PDF בעמוד 4, כלומר ב-ג:.
- **תצוגת ספר:** מוצגת הכפולה ג: | ד., ו-ג. כלל לא נראה.
- **תצוגה רגילה:** נפתח עמוד 4. זה כנראה "העמוד השני" שהמדווח תיאר.

זה קורה בכל מסלול שממיר שורת טקסט לעמוד PDF: מעבר מטקסט ל-PDF, תוצאות איתור או חיפוש וקישורים לשורה כשהבבלי מוגדר להיפתח ב-PDF, וקישורי מפרשים בחלונית ה-PDF. לכן הבעיה הופיעה "הרבה פעמים" ולא תמיד: רק כשהשורה הייתה בחציו השני של העמוד.

ב-dev התיקון של #6746 (c520c3584, issue #6728, מוזג ב-6.12) מחליף את העיגול ב-floor, ועכשיו כל השורות 36–51 ממופות לעמוד 3. אין נקודת כניסה ב-dev שנוחתת על ג:.

### המיפוי בפועל (textToPdfPage של האפליקציה, PDF ו-DB אמיתיים)
```
0.9.98.3: 14→2 15→2 16→2 17→2 18→2 19→2 20→2 21→2 22→2 23→2 24→2 25→2 26→3 27→3 28→3 29→3 30→3 31→3 32→3 33→3 34→3 35→3 36→3 37→3 38→3 39→3 40→3 41→3 42→3 43→3 44→4 45→4 46→4 47→4 48→4 49→4 50→4 51→4 52→4 53→4 54→4 55→4 56→4
dev:      14→1 15→1 16→2 17→2 18→2 19→2 20→2 21→2 22→2 23→2 24→2 25→2 26→2 27→2 28→2 29→2 30→2 31→2 32→2 33→2 34→2 35→2 36→3 37→3 38→3 39→3 40→3 41→3 42→3 43→3 44→3 45→3 46→3 47→3 48→3 49→3 50→3 51→3 52→4 53→4 54→4 55→4 56→4
```

### תוצאות לפי נקודת כניסה
| נקודת כניסה | 0.9.98.3, תצוגת ספר | 0.9.98.3, רגילה | dev, תצוגת ספר | dev, רגילה |
|---|---|---|---|---|
| פתיחה ישירה בעמוד 3 (היסטוריה/קישור/סימנייה) | כפולה ב:\|ג. | ג. | כפולה ב:\|ג. | ג. |
| תוכן העניינים של ה-PDF, "דף ג." | כפולה ב:\|ג. | ג. | כפולה ב:\|ג. | ג. |
| טקסט→PDF, שורה 36/40 | כפולה ב:\|ג. | ג. | כפולה ב:\|ג. | ג. |
| **טקסט→PDF, שורה 44/47/51** | **כפולה ג:\|ד. (ג. לא מוצג)** | **ג:** | כפולה ב:\|ג. | ג. |
| איתור "ברכות ג." | (ממופה מהשורה, ראו למעלה) | | נפתח בטקסט (אין ב-dev המרה אוטומטית ל-PDF) | |

בתצוגת ספר הכפולה של ג. היא ב: מימין ו-ג. משמאל, כמו בגמרא מודפסת, ומונה העמודים מציג 2/125, כלומר את העמוד הימני. כך זה גם בגרסת המדווח וגם ב-dev, וזה לא התסמין שדווח (לא "העמוד שאחרי").

## הערות על dev
- "פורמט פתיחת תלמוד בבלי" הוסר (77ed323ee, `talmudBavliOpensInPdf() => false`). איתור, חיפוש וקישורים פותחים טקסט, ו-PDF נפתח רק בבחירה מפורשת ("פתיחה כ-PDF", מעבר טקסט→PDF או תוכן העניינים).
- ההפצה של ה-PDF-ים המצורפים הופסקה (76d7a24cd, 7.12), אבל משתמש שכבר מותקנים אצלו הקבצים ממשיך לראות אותם, ולכן הבדיקה עדיין רלוונטית.

## צילומים מהאפליקציה (Linux build על Xvfb, ספרייה v41, 1536x864)
גרסת המדווח, טקסט→PDF משורה 47 (בחציו השני של ג.):
![reporter book view](https://github.com/dudua99/otzaria/raw/qa-shots/6711x-real/reporter_bookView_text2pdf_line47.png)
![reporter regular](https://github.com/dudua99/otzaria/raw/qa-shots/6711x-real/reporter_regular_text2pdf_line47.png)
dev, אותה פעולה:
![dev book view](https://github.com/dudua99/otzaria/raw/qa-shots/6711x-real/dev_bookView_text2pdf_line47.png)
![dev regular](https://github.com/dudua99/otzaria/raw/qa-shots/6711x-real/dev_regular_text2pdf_line47.png)
עוד צילומים בענף `qa-shots/6711x-real`: פתיחה ישירה בעמוד 3 בשתי הגרסאות, ותוכן העניינים בתצוגת ספר ב-dev.

## יומן המדידה
```
--- 0.9.98.3 (463030539)
bookView direct-openBook(page 3=ג.) RESULT tab.pageNumber=2(ב:) controller.pageNumber=2(ב:) layout=PdfLayoutMode.bookView view=0,872 1282x674 visible=[p2(ב:) vis=79% side=R top=872; p3(ג.) vis=79% side=L top=872] pageDisplay=[2/125] tabs=1
bookView outline-tap(דף ג.) RESULT tab.pageNumber=2(ב:) controller.pageNumber=2(ב:) layout=PdfLayoutMode.bookView view=0,872 1019x674 visible=[p2(ב:) vis=46% side=R top=872; p3(ג.) vis=79% side=C top=872] pageDisplay=[2/125] tabs=1
bookView text→PDF(line 36, textToPdfPage=3) RESULT tab.pageNumber=2(ב:) controller.pageNumber=2(ב:) layout=PdfLayoutMode.bookView view=0,872 1282x674 visible=[p2(ב:) vis=79% side=R top=872; p3(ג.) vis=79% side=L top=872] pageDisplay=[2/125] tabs=2
bookView text→PDF(line 40, textToPdfPage=3) RESULT tab.pageNumber=2(ב:) controller.pageNumber=2(ב:) layout=PdfLayoutMode.bookView view=0,872 1282x674 visible=[p2(ב:) vis=79% side=R top=872; p3(ג.) vis=79% side=L top=872] pageDisplay=[2/125] tabs=2
bookView text→PDF(line 44, textToPdfPage=4) RESULT tab.pageNumber=4(ג:) controller.pageNumber=4(ג:) layout=PdfLayoutMode.bookView view=-2,1745 1282x674 visible=[p4(ג:) vis=79% side=R top=1745; p5(ד.) vis=79% side=L top=1745] pageDisplay=[4/125] tabs=2
bookView text→PDF(line 47, textToPdfPage=4) RESULT tab.pageNumber=4(ג:) controller.pageNumber=4(ג:) layout=PdfLayoutMode.bookView view=-2,1745 1282x674 visible=[p4(ג:) vis=79% side=R top=1745; p5(ד.) vis=79% side=L top=1745] pageDisplay=[4/125] tabs=2
bookView text→PDF(line 51, textToPdfPage=4) RESULT tab.pageNumber=4(ג:) controller.pageNumber=4(ג:) layout=PdfLayoutMode.bookView view=-2,1745 1282x674 visible=[p4(ג:) vis=79% side=R top=1745; p5(ד.) vis=79% side=L top=1745] pageDisplay=[4/125] tabs=2
bookView find(ברכות ג.)+Enter RESULT currentTab=Null title=null (not a PDF tab)
regular direct-openBook(page 3=ג.) RESULT tab.pageNumber=3(ג.) controller.pageNumber=3(ג.) layout=PdfLayoutMode.regularView view=0,1729 657x345 visible=[p3(ג.) vis=39% side=C top=1737] pageDisplay=[3/125] tabs=1
regular outline-tap(דף ג.) RESULT tab.pageNumber=3(ג.) controller.pageNumber=3(ג.) layout=PdfLayoutMode.regularView view=0,1737 657x435 visible=[p3(ג.) vis=51% side=C top=1737] pageDisplay=[3/125] tabs=1
regular text→PDF(line 36, textToPdfPage=3) RESULT tab.pageNumber=3(ג.) controller.pageNumber=3(ג.) layout=PdfLayoutMode.regularView view=0,1729 657x345 visible=[p3(ג.) vis=39% side=C top=1737] pageDisplay=[3/125] tabs=2
regular text→PDF(line 40, textToPdfPage=3) RESULT tab.pageNumber=3(ג.) controller.pageNumber=3(ג.) layout=PdfLayoutMode.regularView view=0,1729 657x345 visible=[p3(ג.) vis=39% side=C top=1737] pageDisplay=[3/125] tabs=2
regular text→PDF(line 44, textToPdfPage=4) RESULT tab.pageNumber=4(ג:) controller.pageNumber=4(ג:) layout=PdfLayoutMode.regularView view=0,2591 657x345 visible=[p4(ג:) vis=39% side=C top=2599] pageDisplay=[4/125] tabs=2
regular text→PDF(line 47, textToPdfPage=4) RESULT tab.pageNumber=4(ג:) controller.pageNumber=4(ג:) layout=PdfLayoutMode.regularView view=0,2591 657x345 visible=[p4(ג:) vis=39% side=C top=2599] pageDisplay=[4/125] tabs=2
regular text→PDF(line 51, textToPdfPage=4) RESULT tab.pageNumber=4(ג:) controller.pageNumber=4(ג:) layout=PdfLayoutMode.regularView view=0,2591 657x345 visible=[p4(ג:) vis=39% side=C top=2599] pageDisplay=[4/125] tabs=2
regular find(ברכות ג.)+Enter RESULT currentTab=Null title=null (not a PDF tab)
--- dev 7c1e54762
bookView direct-openBook(page 3=ג.) RESULT tab.pageNumber=2(ב:) controller.pageNumber=2(ב:) layout=PdfLayoutMode.bookView view=0,872 1283x682 visible=[p2(ב:) vis=80% side=R top=872; p3(ג.) vis=80% side=L top=872] pageDisplay=[2/125] tabs=1
bookView outline-tap(דף ג.) RESULT tab.pageNumber=1(ב.) controller.pageNumber=1(ב.) layout=PdfLayoutMode.bookView view=0,0 1017x682 visible=[p1(ב.) vis=80% side=C top=0] pageDisplay=[1/125] tabs=1
bookView text→PDF(line 36, textToPdfPage=3) RESULT tab.pageNumber=2(ב:) controller.pageNumber=2(ב:) layout=PdfLayoutMode.bookView view=0,872 1283x682 visible=[p2(ב:) vis=80% side=R top=872; p3(ג.) vis=80% side=L top=872] pageDisplay=[2/125] tabs=2
bookView text→PDF(line 40, textToPdfPage=3) RESULT tab.pageNumber=2(ב:) controller.pageNumber=2(ב:) layout=PdfLayoutMode.bookView view=0,872 1283x682 visible=[p2(ב:) vis=80% side=R top=872; p3(ג.) vis=80% side=L top=872] pageDisplay=[2/125] tabs=2
bookView text→PDF(line 44, textToPdfPage=3) RESULT tab.pageNumber=2(ב:) controller.pageNumber=2(ב:) layout=PdfLayoutMode.bookView view=0,872 1283x682 visible=[p2(ב:) vis=80% side=R top=872; p3(ג.) vis=80% side=L top=872] pageDisplay=[2/125] tabs=2
bookView text→PDF(line 47, textToPdfPage=3) RESULT tab.pageNumber=2(ב:) controller.pageNumber=2(ב:) layout=PdfLayoutMode.bookView view=0,872 1283x682 visible=[p2(ב:) vis=80% side=R top=872; p3(ג.) vis=80% side=L top=872] pageDisplay=[2/125] tabs=2
bookView text→PDF(line 51, textToPdfPage=3) RESULT tab.pageNumber=2(ב:) controller.pageNumber=2(ב:) layout=PdfLayoutMode.bookView view=0,872 1283x682 visible=[p2(ב:) vis=80% side=R top=872; p3(ג.) vis=80% side=L top=872] pageDisplay=[2/125] tabs=2
bookView find(ברכות ג.)+Enter RESULT currentTab=TextBookTab title=ברכות index=51 (not a PDF tab)
regular direct-openBook(page 3=ג.) RESULT tab.pageNumber=3(ג.) controller.pageNumber=3(ג.) layout=PdfLayoutMode.regularView view=1,1737 655x348 visible=[p3(ג.) vis=41% side=C top=1737] pageDisplay=[3/125] tabs=1
regular outline-tap(דף ג.) RESULT tab.pageNumber=3(ג.) controller.pageNumber=3(ג.) layout=PdfLayoutMode.regularView view=68,1737 521x350 visible=[p3(ג.) vis=34% side=C top=1737] pageDisplay=[3/125] tabs=1
regular text→PDF(line 36, textToPdfPage=3) RESULT tab.pageNumber=3(ג.) controller.pageNumber=3(ג.) layout=PdfLayoutMode.regularView view=1,1737 655x348 visible=[p3(ג.) vis=41% side=C top=1737] pageDisplay=[3/125] tabs=2
regular text→PDF(line 40, textToPdfPage=3) RESULT tab.pageNumber=3(ג.) controller.pageNumber=3(ג.) layout=PdfLayoutMode.regularView view=1,1737 655x348 visible=[p3(ג.) vis=41% side=C top=1737] pageDisplay=[3/125] tabs=2
regular text→PDF(line 44, textToPdfPage=3) RESULT tab.pageNumber=3(ג.) controller.pageNumber=3(ג.) layout=PdfLayoutMode.regularView view=1,1737 655x348 visible=[p3(ג.) vis=41% side=C top=1737] pageDisplay=[3/125] tabs=2
regular text→PDF(line 47, textToPdfPage=3) RESULT tab.pageNumber=3(ג.) controller.pageNumber=3(ג.) layout=PdfLayoutMode.regularView view=1,1737 655x348 visible=[p3(ג.) vis=41% side=C top=1737] pageDisplay=[3/125] tabs=2
regular text→PDF(line 51, textToPdfPage=3) RESULT tab.pageNumber=3(ג.) controller.pageNumber=3(ג.) layout=PdfLayoutMode.regularView view=1,1737 655x348 visible=[p3(ג.) vis=41% side=C top=1737] pageDisplay=[3/125] tabs=2
regular find(ברכות ג.)+Enter RESULT currentTab=Null title=null (not a PDF tab)
--- dev, תוכן עניינים בתצוגת ספר (הרצה חוזרת עם המתנה להתייצבות; בהרצה הראשונה הלחיצה נבלעה לפני שהצופה התייצב)
bookView outline before-tap RESULT tab.pageNumber=1(ב.) controller.pageNumber=1(ב.) layout=PdfLayoutMode.bookView view=0,0 1017x682 visible=[p1(ב.) vis=80% side=C top=0] pageDisplay=[1/125] tabs=1
bookView outline-tap(דף ג.) RESULT tab.pageNumber=2(ב:) controller.pageNumber=2(ב:) layout=PdfLayoutMode.bookView view=0,872 1017x682 visible=[p2(ב:) vis=46% side=R top=872; p3(ג.) vis=80% side=C top=872] pageDisplay=[2/125] tabs=1
bookView outline-tap(דף ד.) RESULT tab.pageNumber=4(ג:) controller.pageNumber=4(ג:) layout=PdfLayoutMode.bookView view=0,1745 1017x682 visible=[p4(ג:) vis=47% side=R top=1745; p5(ד.) vis=79% side=C top=1745] pageDisplay=[4/125] tabs=1
bookView outline-tap(דף ג.) RESULT tab.pageNumber=2(ב:) controller.pageNumber=2(ב:) layout=PdfLayoutMode.bookView view=0,872 1017x682 visible=[p2(ב:) vis=46% side=R top=872; p3(ג.) vis=80% side=C top=872] pageDisplay=[2/125] tabs=1
```
"currentTab=Null" באיתור: הדיאלוג לא פתח טאב בהרצה האוטומטית (Enter דרך testTextInput). זה לא משפיע על המסקנה, כי האיתור ממפה שורה בדיוק כמו בטבלה.

Refs #6711, #6728, #6746
<!-- SUITE -->
