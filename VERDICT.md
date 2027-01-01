READY
speed87 (שורת מהירות, אין issue, אין Fixes/Refs). ענף perf/pdfshown-0101 @ e1d7bf56edcd60015b03f33e031d0bb7c92561f0, על upstream/dev 0f5df3b1c (כבר כולל את #8678).
כותרת PR: ביצועים: מעבר כרטיסייה אינו בונה מחדש את כל מסך ה-PDF
השינוי: ה-setState ב-listener של _isShown (30571f7a9, PR #3013) הוסר. PdfViewer.params.isVisible ו-ThumbnailsView.isPaneOpen קוראים _isPdfVisibleIn(context), שהוא context.select על TabsBloc בבונה שלהם בלבד. אין state חדש ואין השוואה חדשה (הלקח של speed59).
מדידה (TabsBloc אמיתי, TickerMode ו-ExcludeFocus כמו ReadingScreen, שני מעברים הלוך ושוב): חלונית סגורה dev 4 בניות ו-2,972 ווידג'טים, בענף 0 ו-249. חלונית פתוחה: 3,976 בגלל הרשמה ל-TickerMode, שאותה מתקן #8737 (speed81). מיזוג מקומי של #8737 עם הענף: 0 בניות ו-727 ווידג'טים; #8737 לבדו: 4 ו-3,976.
בדיקת נכונות: isVisible של PdfViewer false ברקע ו-true בחזרה, אחרי כל מעבר.
נבדק שאין בנייה אחרת שהייתה תלויה ב-setState: שחרור התמונות (_abortInteractivePageTurn) מעדכן את _pageTurnUi, ושכבות הדפדוף והלחצנים מאזינות לו. מטמון הכפולות אינו נקרא בבנייה. ThumbnailsView נרשם בעצמו.
בדיקות test/pdf_book + test/tabs: ענף 2,387/0 נכשלו, בסיס 2,386 ונכשלה 1 (הבדיקה החדשה).
analyze ו-format נקיים, ui_lint יצא ב-0.
התנגשויות: merge-tree מול dev נקי. PRs פתוחים שנוגעים בקובץ: 8737 8726 7528 בלי התנגשות. 8391 8337 8072 6220 3036 כבר מתנגשים עם dev, ואין התנגשות חדשה. שם קובץ הבדיקה שונה מזה של #8737 (pdf_tab_switch_rebuild_test.dart) כדי שלא תהיה התנגשות add/add.
לא בענף: didChangeAppLifecycleState קורא setState בכל שינוי מצב, גם inactive/resumed (החלפת חלון ב-Windows), אף שהנראות משתנה רק ב-hidden/paused/detached. תיקון שלו דורש השוואה נוספת, ולכן הוא לא נעשה כאן.
אין צורך בבדיקה ויזואלית.
