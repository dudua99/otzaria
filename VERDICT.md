READY
ענף: perf/facet-rerun-load-newsearch @ c0be91f58 (על upstream/dev 2eb9b4caa), שני קומיטים: בדיקה שנכשלת ← תיקון.
כותרת PR: ביצועים: חיפוש חוזר עם אותן ספירות אינו בונה שוב את עץ הסינון
‼ התנגשות: PR פתוח #8342 (yom-chadash, פיצול search_bloc.dart לקובצי part) נוגע באותן שורות. ענף חלופי מוכן על ראש #8342 (21ab3b9e9): perf/facet-rerun-on-8342 @ 714fc7e87, אותו שינוי, עם השורה של _publishBookCounts ב-search_bloc_facets.dart. אם #8342 ימוזג קודם, לפתוח מהענף החלופי.
מה: שינוי מיון / חזרה לשורש העץ מריצים שוב אותה שאילתה, והספירות לפי ספר זהות. עד עכשיו הן נצברו שוב לעץ על ה-UI isolate, נשלח ReplaceFacetCounts והעץ נבנה שוב. עכשיו: אותה חתימה + mapEquals של הספירות לפי ספר = ה-state נשאר. ספירות שהשתנו (אינדוקס) נבנות כרגיל. ‎+13 שורות נטו ב-lib.
מספרים (v44 + אינדקס מלא שנבנה בקוד האפליקציה, SearchBloc אמיתי, ספירה מדויקת):
- שינוי מיון: אירועים 3→2, states 7→6, בניות עץ 4→3, צבירות 1→0, קריאות מנוע 4→4.
- צבירה שנחסכה: 6.3-15.4 מ"ש בליבה רגילה, 19.8-32.2 מ"ש בליבה חלשה (2,698-7,151 ענפים).
טבלת העומסים (LOADS) של טאב החיפוש עם המנוע החדש, לכל פעולה:
- פתיחת טאב: 0 קריאות למנוע. הקלדה: 0 קריאות (רק saveLastTyping, ידוע, L4 של load-search).
- שליחה: 1 זרם (searchStreamWithCounts) + 1 searchSnapshot + 1 primeHighlightPattern. אין כפילות.
- גלילה/טען עוד: 1 עמוד + 2 searchSnapshot (אימות לפני ואחרי, נדרש מאז סקירת #8196).
- סינון/מיון: cancel + 1 זרם. הכפילות היחידה: הצבירה ← תוקנה.
- פתיחת תוצאה: resolveBookForIndexedPath 0-1 מ"ש (מפה במטמון). סגירה: cancel אחד, אין מאזין שנשאר.
- הבא, מתחת לסף: מפת filePath→ספר לכל טאב, 7.0 מ"ש רגיל / 15.6 חלש (L3 של load-search). primeHighlightPattern רץ בכל חיפוש גם בלי פתיחת תוצאה: במנוע, fire-and-forget, לא נמדד.
מה לא נמדד: build פרופיל של האפליקציה האמיתית תחת Xvfb (המדידה ב-flutter test JIT על הספרייה והאינדקס האמיתיים), ובניות של רשימת התוצאות עצמה.
בדיקות: הבדיקה החדשה ב-dev ‎+1 -2, בענף ‎+3. ‏96 קבצים קשורים: ענף ‎+2,239 ~1 -1, ‏dev ‎+2,236 ~1 -1 (אותו כשל root-only ב-plugin_bridge_adapter_test). analyze/format/ui_lint נקיים. אין התנגשות חדשה מול 65 PR פתוחים, חוץ מ-#8342.
הענף החלופי על #8342: analyze ו-format נקיים; הבדיקות לא הורצו עליו (מצב auto חסם את ההרצה ב-worktree). לפני PR ממנו: flutter test test/search/search_facet_counts_rerun_test.dart test/search/search_bloc_facet_counts_test.dart test/search/search_snapshot_test.dart.
אין שינוי UI ואין צורך בצילומים. אין pubspec, אין הגדרה חדשה.
שחזור: probe ב-wip/fix-load-newsearch (test/nsprobe: real_library.dart מ-eng99, counting_ops.dart, scenario_test.dart, agg_test.dart). ENG99_ROOT=/root/eng99lib, ‏LD_LIBRARY_PATH עם libzstandard_linux_plugin.so (ראו eng99). חלש: taskset -c 0 עם שתי לולאות עסוקות.
