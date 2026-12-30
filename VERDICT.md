NOT READY
SCOUT DONE (c): אין דליפה. זה זיכרון ש-glibc שומר בזירות אחרי free (סף mmap דינמי). אין commit, אין ענף תיקון.
נמדד על upstream/dev bcaafd11b, בניית profile ללינוקס, Xvfb, ספרייה v44, ‏10 מחזורים של שני PDF (mem30_test VARIANT=pdf).
pdfium לבדו (בלי ממשק, 30 מחזורים, עם dispose) שטוח. בביקורת בלי dispose: ‏+1.5MB לכל מסמך פתוח.
ב-Dart הכול שטוח בכל מחזור: ‏_Image 15, ‏_PdfDocumentPdfium 2, ‏_PdfPageImageCache 2, ‏_PdfViewerState 2.
heaptrack: הקצאות malloc חיות 384 עד 415MB לאורך כל המחזורים, בלי מגמה.
smaps: מה שגדל הוא הזירות של glibc (זירות חוטים 162 -> 345MB, ‏[heap] ‏106 -> 327MB). השאר שטוח.
הוכחה על אותה בנייה: ברירת מחדל (4 ריצות) ‎+18 עד +28MB למחזור, ועלייה ראשונה ‎+135 עד +216MB.
עם MALLOC_MMAP_THRESHOLD_=1048576 (שתי ריצות): ‎-0.9 עד +0.5MB למחזור, עלייה ראשונה ‎+47 עד +70MB, ובעלייה עצמה פחות ב-120MB.
עם MALLOC_ARENA_MAX=2: שטוח אחרי המחזור הראשון.
לינוקס/glibc בלבד. Windows לא נמדד (אין מכונה). ב-Xvfb הטקסטורות של Mesa llvmpipe יושבות בזיכרון התהליך.
להחלטת המתחזקים: mallopt(M_MMAP_THRESHOLD, 1MB) בעלייה, רק בלינוקס, דרך ffi (כ-10 שורות, בלי הגדרה). המחיר: mmap לכל הקצאה מעל 1MB, וההשפעה על מהירות הציור לא נמדדה. נוגע ב-Startup Path של AGENTS.md. אפשרות אחרת: malloc_trim, אבל המקום שלו נמצא ב-PR הפתוח #3036.
ממצא צדדי קטן: ReadingScreenState._paneBeforeModal מחזיק לשונית PDF שנסגרה (רק אובייקטים של Dart, לשונית אחת לכל היותר).
אין חפיפה עם #8457 / #8439. שחזור: wip/fix-pdfmem30 @ a2de029c0.
