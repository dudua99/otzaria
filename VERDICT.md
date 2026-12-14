READY
QA בלתי תלוי לענף test/audit-library-bloc-ta9-6, ראש e65be899d (ללא קומיטים חדשים מה-QA).
כותרת PR: בדיקות library/bloc/library_navigation_keeps_search_test.dart: חיזוק בדיקה חלשה (1)
- הבדיקה הישנה בנתה copyWith בעצמה ובדקה אותו — לא הריצה את המטפלים (אומת בקריאה).
- מוטציות חוזרו: ב-_onNavigateUp searchQuery: null → '' — הישנה עוברת (2/2), החדשה נכשלת (NavigateUp). אותה מוטציה ב-_onNavigateToCategory — הישנה עוברת, החדשה נכשלת (NavigateToCategory). נוספה ל-BODY.
- המקבילה library_refresh_keeps_search_test.dart:113 קיימת ובודקת NavigateToCategory בלבד — נכון.
- test/library/bloc: בסיס (upstream/dev 46dd7454f) 118/0, ענף 119/0. כיסוי library_bloc.dart זהה (430 שורות).
- analyze/format נקיים; test/ בלבד; הקובץ לא ברשימת PR פתוחים; אין תגיות issue שהוסרו; merge-tree נקי; MemorySettingsCache הוא helper קיים.
