READY
QA עצמאי של prbody/7661-fix. לא דחפתי קומיטים, הענף נשאר כמו שהוא.
ענף: fix/pdf-extract-status-flicker-7661 @ 7f5a0080713af1a326470dca0f03481bcecc41d2. שני קומיטים מעל upstream/dev e0293da15 (בדיקה, ואחריה תיקון). זה גם ראש dev הנוכחי.
כותרת ה-PR: תיקון issue #7661 — חיווי האינדוקס נשאר יציב לאורך כל ריצת החילוץ
Closes #7661. הבאג פתוח, ואין PR פתוח אחר שמטפל בו (חיפוש is:pr 7661 ריק).
הבדיקה החדשה נכשלת על dev. העתקתי אותה ל-worktree של upstream/dev, והיא נכשלה עם "אין להסיר את החיווי בין קובץ לקובץ". בענף היא עוברת.
סיבת השורש אומתה בקוד:
- extractPdfPagesGuarded שולח onProgress(null) ב-finally אחרי כל PDF, ו-_onPdfProgress מאפס אז את pdfTotalPages.
- _writeEmptyBookMarker לא קורא ל-onActualIndexingStarted, ולכן isCreatingIndex נשאר false ב-PDF סרוק.
- התנאי pdfTotalPages != null נוסף ב-ae429fc9c (‏2.12). זה נמצא עם git log -S.
- WorkStatusCubit.upsert של פריט חדש מאפס את isDismissed, ולכן החלונית קפצה שוב.
התיקון: פרמטר isShown. פריט שכבר מוצג נשאר עד שהמצב כבר אינו IndexingInProgress. זה תיקון שורש קטן, בלי טיימרים ובלי הגדרה חדשה. shouldShowIndexingWorkStatus נקראת רק מהמאזין ומבדיקת ה-bloc, ושתיהן עודכנו.
בדיקות test/navigation + test/indexing + test/work_status (‏-j 1, ‏Flutter 3.50.1):
- ענף: ‎+1320 ‎-1
- בסיס עם הבדיקה החדשה: ‎+1319 ‎-2
- בבסיס נכשלות הבדיקה החדשה, וגם navigation_repository_test "מסד שאינו קריא". הכישלון השני קיים מקודם, כי הבדיקות רצות כ-root, והוא זהה בענף.
analyze ו-format נקיים על 4 הקבצים. פלט ui_lint זהה לבסיס, ו-baseline.json לא השתנה.
התנגשויות: merge-tree מול dev נקי. מול 58 ה-PR הפתוחים אין התנגשות חדשה.
שינוי נלווה שמתועד ב-BODY: פריט שהוצג בשלב הבדיקה נשאר בין סוף הבדיקה לכתיבה הראשונה, עם "התקדמות: 0/N". זה מקובל, כי זה אותו סוג הבהוב.
לבדיקה בעין: לא חובה, התיקון הוא בהתנהגות. אם רוצים לראות אותו: מאנדקסים תיקייה עם כמה PDF סרוקים וסוגרים את החלונית. אחרי התיקון היא לא נפתחת שוב בכל קובץ.
