READY
QA בלתי תלוי של speed56 (לא מאותה ריצה שכתבה את התיקון).
ענף: perf/pdf-0101 @ b938d0472, על upstream/dev 1c6c0fe91. הוספתי קומיט אחד: b938d0472 (DafBookLayout.cover, לפי notes/jan01.md — dev עדיין לא מקמפל את daf_selection_actions_test).
כותרת PR: ביצועים: זום ב-PDF בונה מחדש רק את האחוזים בסרגל הזום ולא את כל הסרגל
אין issue (עבודת ביצועים של הבעלים) — אין Fixes/Refs.
כשל על הבסיס: pdf_zoom_bar_rebuild_test נכשל על dev ‏1c6c0fe91 (שורה 176, barBuilds != 0), עובר בענף.
בדיקות test/pdf_book + test/tabs (-j 2, root): ענף +2366 ~0 -0; dev +2365 ~0 -0. daf_selection_actions_test בענף: +37.
analyze / format / ui_lint --check: נקיים.
merge-tree מול dev: נקי. מול PRs ‏8200+ ו-3036/6220/7528 שנוגעים ב-pdf_book_screen/pdf_zoom_bar: 7528 8307 8391 8509 8676 8678 8690 מתמזגים נקי; 3036 6220 8306 8337 8620 מתנגשים גם מול dev, באותם קבצים בדיוק — אין התנגשות חדשה.
בדיקת "משהו נעשה גרוע יותר":
- מראה: DefaultTextStyle.merge(style, textAlign) + Text בלי סגנון = אותו TextStyle ממוזג ואותו יישור כמו Text(style, textAlign) ב-dev.
- הסרת zoom מ-buildWhen: הבונה החיצוני בודק גם pdfViewerController.isReady. שני המקורות של showZoomBar=true (_applyZoom בבלוק ו-_onPdfViewerControllerUpdate) כבר דורשים isReady, כך שאין מצב שבו הסרגל היה מתגלה רק בזכות שינוי זום. מצב שאינו Loaded עדיין בונה מחדש (buildWhen מחזיר true) ומסתיר את הסרגל.
- אין מאזינים אחרים ל-PdfZoomBar (משתמש יחיד: pdf_book_screen).
- 8.x (תמונת מצב/רצפים/חלון שני/אזהרה/מצב שנסגר): לא רלוונטי — שינוי בנייה בלבד, בלי state, DB או הגדרה.
לא בדקתי באפליקציה אמיתית את הממצא של הכותב (הסרגל מופיע בגלילה הראשונה אחרי פתיחה, גם ב-dev) — לא נגרם מהענף.
ויזואלי: לא נדרש צילום (אין שינוי נראה). אם רוצים: זום מהסרגל / Ctrl+גלגלת / קיצור, לוודא שהאחוזים מתעדכנים והסרגל נעלם אחרי 2 שניות.
