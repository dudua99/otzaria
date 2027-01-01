DONE (no change)
speed58: אין ענף perf/tabswitch-0101 ואין שינוי קוד. מה שנבנה מחדש במעבר טאב הוא בעיקר עבודה מכוונת, והשאר זול ומתחת לרף.
מדידה: בדיקת ווידג'ט על ReadingScreen אמיתי (אותו harness של reading_screen_background_resize_test), N טאבי טקסט חיים ב-KeepAlive, upstream/dev 1c6c0fe91. ספירה ב-debugOnRebuildDirtyWidget לכל טאב (לפי ExcludeFocus עם ObjectKey של הטאב), ושורש כל שרשרת (אלמנט dirty שמעליו לא נבנה מחדש).
מספרים (ווידג'טים למעבר, זהים בכל מעבר):
- 3 טאבים: 3,951. ‏10 טאבים: 4,133. ‏40 טאבים: 4,913.
- הטאב שיוצא: 1,834. הטאב שנכנס: 2,028. כל טאב רקע אחר: 20. מחוץ לטאבים: 69 / 111 / 291.
שורש 1 (כ-79% ב-40 טאבים, 3,862): CombinedView (combined_book_screen.dart, שתי קריאות ל-ScrollablePositionedList) תלוי ב-TickerMode כדי לתת cacheExtentScreens = 0 לטאב ברקע (37e6429fa, 21.10: שחרור כרטיסים מהזיכרון). שינוי הערך בונה מחדש את הרשימה, וה-delegate של positioned_sliver_list (חבילת pub.dev) בונה מחדש את כל הפריטים הגלויים, ביציאה ובכניסה. זו העבודה שמשחררת את הזיכרון של טאב הרקע. כדי לשנות cacheExtent בלי לבנות את הפריטים צריך שינוי בחבילה החיצונית או מטמון ווידג'טים לפריטים — נדחה (מטמון שרק מסתיר עבודה; חבילה שאינה שלנו). אותו דפוס גם ב-simple_text_viewer.dart:3724 (צורת הדף).
שורש 2 (כ-21% ב-40 טאבים, 760 + 291): ה-BlocBuilder של reading_screen.dart בונה מחדש את עוטפי כל הטאבים (ExcludeFocus, TickerMode, TourTargetsScope, _BackgroundTabMediaQuery, ערכות נושא, OffscreenSelectionToolbarGuard): 20 ווידג'טים לכל טאב רקע, ונעצר ב-_cachedTabView. אלה ווידג'טים שקופים וזולים; ב-15 טאבים זה כ-9% מהספירה, ורווח בזמן קטן מזה. תיקון = מטמון עוטפים לפי (טאב, פעיל) — יותר שורות, מתחת לרף.
נבדק ונדחה: ReadingExtentEstimation תלוי ב-TickerMode ב-didChangeDependencies. החלפתי זמנית ל-getValuesNotifier: הספירה לא זזה (4,133 לפני ואחרי), כי CombinedView מעליו בונה אותו מחדש בכל מקרה. הוחזר.
לא נבדק: החלקת טאבים במגע (Android) — ה-AnimatedBuilder של _BackgroundTabMediaQuery מאזין ל-PageController בכל טאב, כלומר כ-12 ווידג'טים לכל טאב בכל פריים של החלקה. מועמד לבדיקה עם מכשיר/אמולטור.
לא נגעתי במה ש-#8678 ושורות speed ב-READY-WAITS משנים. אין זמני אפליקציה אמיתית (ב-btn-tabs / btn-tabs2 / perf30-weak נמדד כבר המעבר עצמו); ההחלטה לפי ספירות וחלק יחסי.
שחזור: wip/fix-speed58 @ 8167d3fc8: measure/zz_probe_speed58_test.dart.txt (להעתיק ל-test/tabs/ ולהריץ), measure/probe3.log, probe40.log, probe10_chain.txt (שרשרת מלאה של שורה מהטאב היוצא עם סימוני dirty/rebuilt).
אין PR ואין תגובות. אין קוד ולכן אין צורך ב-QA של קוד.
