## מה השתנה

פיצול של `lib/migration/database/repository/seforim_repository.dart` (‏4,237 שורות) לפי נושא. העברה בלבד: שום שורת קוד לא השתנתה, ושום שם לא שונה.

הקובץ הכיל, מלבד המחלקה `SeforimRepository`, את ההרחבה `BookAcronymRepository` (כ-1,660 שורות) ואת מבני המטמון של ה-TOC. ההרחבה הזו מכילה בפועל ארבעה נושאים של איתור מקורות. כל נושא עבר לקובץ `part` משלו באותה תיקייה, כי כולם משתמשים בשדות הפרטיים של המאגר (`_tocCache`, `_altTocIndex` ועוד):

| קובץ חדש | שורות | מה עבר לשם |
|---|---|---|
| `toc_reference_lookup.dart` | 535 | ההרחבה `BookAcronymRepository` עם מה שנשאר בה: `getTocEntriesForReference`, `getSoleTocLocation`, זיהוי עמודים ומילות מיקום |
| `commentators_for_reference.dart` | 276 | המפרשים לתוצאת איתור: `getCommentatorsForReference`, `getSiblingCommentaryLinkRowsForLine`, טווחי דיבור המתחיל |
| `toc_book_cache.dart` | 513 | בניית מטמון ה-TOC של ספר (`_buildTocCacheForBook`) והחיפוש השטוח בו |
| `alt_toc_lookup.dart` | 354 | חיפוש בכותרות-משנה (AltToc) ובניית המטמון שלהן |
| `toc_cache_entries.dart` | 214 | מבני המטמון: `_CachedTocEntry`, `AltTocBook`, `AltTocIndexEntry`, `_TocBookCache` ועוד |

`seforim_repository.dart` ירד ל-2,364 שורות.

- **ההרחבות החדשות:** `CommentatorsForReferenceRepository` ו-`AltTocLookupRepository` הן ציבוריות, כי יש בהן מתודות ציבוריות. `_TocBookCacheBuilder` פרטית, כי כל המתודות בה פרטיות. כל קורא ממשיך לקרוא `repo.getAltTocEntriesForReference(...)` וכו' כמו קודם. הן חלק מאותה ספרייה, ולכן כל ייבוא קיים של `seforim_repository.dart` רואה אותן. אף קובץ לא מייבא אותו עם `show` או `hide`.
- **מה לא פוצל:** גוף המחלקה `SeforimRepository` (כ-2,170 שורות) נשאר כמו שהוא. רוב המתודות בו ציבוריות, ו-10 מחלקות בדיקה יורשות ממנה או מממשות אותה (`extends SeforimRepository`, `Fake implements SeforimRepository`) ודורסות חלק מהן. העברה של מתודה כזו להרחבה הייתה משנה את הקריאה מדינמית לסטטית, וזה שינוי התנהגות ולא העברה.
- **מה לא נגעתי בו:** אין ייבוא חדש. קובצי `part` משתמשים בייבואים של הקובץ הראשי. אף קורא לא השתנה.

## בדיקות

<!-- SUITE -->
- `scripts/split_check.py upstream/dev HEAD`: ‏MISSING code 0, ‏ADDED code 0, שמות ברמה העליונה 17 → 17, ‏"RESULT: OK, nothing lost". השורות שנוספו הן רק `part`/`part of`, שלוש הכרזות ההרחבה עם שורת התיעוד שלהן, ושלושה סוגרים.
- ספירת הפניות ב-lib, ‏test ו-integration_test ל-22 שמות שעברו (ציבוריים ופרטיים): זהה ב-dev ובענף.
- `flutter analyze` על כל הפרויקט: נקי. `dart format`: נקי. ‏ui_lint: יציאה 0, אין הפרות חדשות.
- `flutter test` מלא ב-CI (‏Flutter Tests, חמישה shards, ‏Windows, ‏Responsive, ‏Goldens): הענף ddc7a7977 ב-run 52983272787, ו-dev ‏aa70ad07f ב-run 52972018728. כל ה-jobs ירוקים בשני הצדדים. שמות הבדיקות שעברו זהים, חוץ משתי בדיקות שנכשלו בריצה הראשונה בענף ועברו בריצה החוזרת האוטומטית של ה-CI: `plain_text_book_off_main_isolate_test.dart` ו-`pdf_personal_note_viewer_test.dart`. שתיהן לא קשורות לקובץ, ועברו גם מקומית בענף.
- בדיקות קשורות מקומית (‏201 קבצים שמייבאים את המאגר או את find_ref), ‏`-j 1`: בענף 3,699 עברו, 11 דולגו, 9 נכשלו. ב-dev ‏aa70ad07f אותו דבר בדיוק, 3,699/11/9, ואותם שמות. הכשלים: 7 בדיקות שתלויות בהרשאות (המכונה רצה כ-root), ושני קובצי עזר שאינם קובצי בדיקה.
- `dart analyze` נקי אחרי כל אחד מחמשת הקומיטים.
- האפליקציה האמיתית (Linux, ‏Xvfb, ספרייה v41) עלתה ב-dev ובענף. 7 שאילתות איתור דרך `buildFindRefRepository` החזירו את אותן תוצאות בשניהם: ‏"ברכות ב" 96, ‏"רמב"ם הלכות שבת פרק א" 1, ‏"שולחן ערוך אורח חיים סימן א" 100, ‏"בראשית פרק א פסוק א" 21, ‏"רש"י ברכות ב." 3, ‏"משנה ברורה סימן א" 100, ‏"שו"ת רעק"א סימן א" 2. לא נזרקו חריגות.
