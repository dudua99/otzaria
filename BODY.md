## test/tools/dictionary/

## מה השתנה
קובץ אחד: test/tools/dictionary/dictionary_lookup_repository_test.dart — 4 בדיקות של findAramaicMatches עם תקרה אוחדו לתוך בדיקות findAramaicMatchGroups שכבר בודקות את אותן תקרות; נוספו שתי בדיקות התאמה מדויקת כדי שאף זוג קלט/תוצאה לא יאבד. נקראו במלואם 6 קבצים (186 בדיקות) ב-test/tools/: calendar_cubit_test, calendar_google_sync_test, google_weekly_days_sync_test, zmanim_time_format_test, tool_tab_reload_stability_test — כולן נשארו. לא שונה קוד ב-lib/.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | 796e22e73 | test/tools/dictionary/dictionary_lookup_repository_test.dart:764–807, הקבוצה 'findAramaicMatches (maxContainingMatches)': 'ללא תקרה מחזיר את כל הצירופים', 'התאמה מדויקת תמיד נשארת, והצירופים מוגבלים לקצרים ביותר', 'תקרה גבוהה מהמספר הקיים אינה משנה את התוצאה', 'תקרת אפס משאירה רק התאמה מדויקת' | `DictionaryLookupRepository.findAramaicMatches` — plugin_bridge_adapter.dart:8874 ותפריט המילון; היא בדיוק exact + containing של `findAramaicMatchGroups` (dictionary_lookup_repository.dart:705-710) | אותו מילון ואותן תקרות (null/2/10/0) נבדקים בקבוצה 'findAramaicMatchGroups', והחיבור exact + containing נבדק לכל תקרה ב-'findAramaicMatches הוא החיבור של הקבוצות' | הקבוצה 'findAramaicMatchGroups' באותו קובץ: 'מפריד התאמה מדויקת מצירופים', 'עם תקרה הצירופים לפי רלוונטיות', 'findAramaicMatches הוא החיבור של הקבוצות' | אוחדו: הבדיקות הוסרו, ולבדיקת התקרה נוספו ההתאמה המדויקת בתקרה 10 ו-2. מוטציות: התעלמות מהתקרה (:747) — נכשלות 'עם תקרה…' ועוד 3; השמטת ההתאמה המדויקת כשיש תקרה (:765) — נכשלת 'עם תקרה…' ו-6 בדיקות תפריט; החיבור בלי exact (:710) — נכשלת 'החיבור של הקבוצות' ועוד 3 |

## בדיקות
- test/tools/dictionary, בסיס upstream/dev f742cba60 מול הענף: עברו 132 / 0 / 0 → עברו 128 / 0 / 0; ההפרש הוא 4 הבדיקות שאוחדו.
- כיסוי (`--coverage test/tools/dictionary`): 2839 שורות מכוסות בבסיס = 2839 בענף, 0 שורות שאבדו.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקי.
- רק test/ השתנה; בבדיקות שאוחדו לא היה תג issue.

- בדיקה בלתי תלויה: לכל ארבעה זוגות הקלט/תוצאה שהוסרו (בלי תקרה → 5 ערכים, תקרה 2 → ליה + 2 הקצרים, תקרה 10 → 5, תקרה 0 → רק ליה) יש בענף בדיקה שמכסה אותם: התאמה מדויקת וצירופים בכל תקרה ב-'עם תקרה הצירופים לפי רלוונטיות', והחיבור exact + containing לכל תקרה (null/0/2/10) ב-'findAramaicMatches הוא החיבור של הקבוצות'.
- שלוש המוטציות חוזרו ב-worktree נפרד (הקוד שוחזר אחרי כל אחת): התעלמות מהתקרה — נכשלות 'עם תקרה…', 'שומר סדר מקור…', 2 בדיקות תפריט ובדיקת המילון האמיתי; הוספת ההתאמה המדויקת רק בלי תקרה — נכשלות 'עם תקרה…' ועוד 9 (תפריט, מילון אמיתי, פתיחה מהתפריט); findAramaicMatches בלי ההתאמות המדויקות — נכשלות 'החיבור של הקבוצות' ועוד 9.
- הספירות והכיסוי שוחזרו: 132/0/0 → 128/0/0; 2839 = 2839 שורות מכוסות.

<!-- SUITE -->
