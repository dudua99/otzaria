NOT READY
SCOUT DONE: נמצאה עבודה מיותרת אחת גדולה בדפדוף בצורת הדף כשחלונית המפרשים פתוחה, אבל ה-PR הפתוח #8606 של Y-PLONI כבר מסיר אותה בשורות האלה בדיוק. לכן אין שינוי קוד, ואין ענף perf/dafpage-0101.
בסיס: 19862762c7 (ראש #8678, perf/round-0101), כמו שכתוב ב-notes/jan01.md.
מדידה: בדיקת ווידג'ט מקומית שסופרת כל בנייה מחדש של רכיב (debugOnRebuildDirtyWidget) ב-3 דפדופים (ב. ל-ב:, ל-ג., ל-ג:). TalmudDafBookView אמיתי עם לשונית, מסד דף של 4 עמודים. הכלי: wip/fix-speed71 @ 998e6f9, probe/speed71_probe_test.dart (להעתיק ל-test/zz_local/).
- חלונית סגורה: 747 בניות ב-3 דפדופים.
- חלונית פתוחה (לפי עמוד): 2,656 בניות. TalmudDafBookView, TalmudDafView, הסרגל והחלונית כולה נבנים מחדש בכל דפדוף.
- ניסוי מקומי בלי השורה talmud_daf_strategy.dart:545 ‏(`if (_paneOpen && !_segmentScope) _refreshCommentary();`): ‏819. כלומר 1,837 מתוך 1,909 הבניות הנוספות (96%) באות מהשורה הזו.
הסיבה: ‏_visiblePages קורא בסוף כל דפדוף ל-_refreshCommentary, שעושה setState על כל המסך רק כדי שרשימת המפרשים תקבל את שורות העמוד החדש. ‏_commentaryLinks, שה-setState מאפס, משמש רק במצב "לפי קטע".
למה לא תיקנתי: #8606 (Y-PLONI, עודכן 01.01 04:23) מעביר את שורות העמוד ל-DafCommentaryScope ‏(ChangeNotifier, showPageLines), ורק DafCommentaryContent מאזין לו ב-ListenableBuilder, וגם זה רק כשהחלונית פתוחה. זה בדיוק התיקון, והוא כותב מחדש את _visiblePages ואת בניית החלונית. כל שינוי שלי באותן שורות יתנגש איתו.
את הקוד של #8606 לא הרצתי: מצב auto חסם את הרצת הבדיקה על ראש ה-PR. המסקנה מבוססת על קריאת הקוד שלו (daf_commentary_scope.dart, daf_commentary_content.dart:42-43, talmud_daf_strategy.dart:422-425 ב-PR).
מה שנשאר בכל דפדוף (כ-270 בניות): בעיקר כפתורי הסרגל ו-TalmudDafPager ב-talmud_daf_view.dart, כמו שמצא speed55. הקובץ נמצא בשינוי ב-#8584 #8682 #8694 #8620 #8649, ולכן לא נגעתי בו.
רשימת המפרשים: הקישורים שמורים במטמון לפי רשימת השורות (commentary_list_base.dart:526-538). אין טעינה כפולה לאותו עמוד.
להחלטה: אחרי המיזוג של #8606 כדאי להריץ את הכלי שוב על dev, ואז לבדוק את הסרגל של talmud_daf_view.dart כשה-PRs עליו ימוזגו.
אין ענף קוד, אין הגדרה חדשה, אין שינוי חזותי. לפי הכלל של 09:20Z, שורה שנגמרת בלי ענף קוד לא צריכה qa.
