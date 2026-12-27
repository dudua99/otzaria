SCOUT DONE
אין תיקון SQL באפליקציה ששווה PR. את המציאה היחידה צריך לתקן בבניית הספרייה (SeforimLibrary), והיא עולה 112 MB: לבעלים להחליט.
- הרשימה: LOADS.tsv, 393 משפטים. 73 מהם שאילתות בשם בקובצי lib/migration/database/sql/*.sq, ו-320 משפטי SQL בתוך קוד ה-Dart של lib/.
  - כל משפט שאפשר להריץ על סכמת v44 עבר EXPLAIN QUERY PLAN, על seforim.db v44 שנפתח לקריאה בלבד ועם האינדקסים של הגרסה.
  - 174 נמצאו "fine: indexed".
  - 6 עם סריקה נמדדו: כולם קריאה חד-פעמית של טבלה שלמה בכוונה, עד 30 ms, או שהם במסד הספרים האישיים.
  - 92 שייכים למסדים אחרים (מצב משתמש, הערות, תוספים, ספריות מצורפות), ולא רצים על v44.
  - כ-60 הם SQL דינמי. החשובים שבהם נבנו מחדש ידנית ונמדדו (ראו למטה).
- מה שכבר נבדק ותוקן בעבר ולא נמדד שוב: p24-sql (שאילתות ה-.sq בשם; משפטים לכל פעולה, בלי כפילויות), השאילתות ה-"Official" לטווח שורות (CROSS JOIN, מתחילות מ-line), breadcrumb, line_ref, AltToc. הקישורים הנכנסים של בראשית שייכים ל-load-links (00-D), ולא נגעתי בהם.
מועמדים, עם מספרים (sqlite3 של Python על v44; זמן warm = חציון של 5 הרצות; cold = אחרי פינוי ה-page cache בעזרת fadvise DONTNEED):
| מועמד | מדידה | החלטה |
|---|---|---|
| selectCommentatorsByBook (LinkQueries.sq:4), פעם אחת בכל פתיחת ספר טקסט, ב-DB worker | בראשית 44 ms (cold 84), שו"ע או"ח 54 (66), ברכות 16 (28), שבת 19 (33), תהלים 18 (21). קורא את כל שורות link של הספר (בראשית: 125 אלף) דרך idx_link_source_book, ועושה חיפוש rowid לכל אחת | בבניית הספרייה: CREATE INDEX idx_link_source_book_type_target ON link(sourceBookId, connectionTypeId, targetBookId) + ANALYZE. האינדקס כיסויי. 7 ספרים: 161 → 57 ms warm. 5 ספרים: 230 → 65 ms cold. תוצאות זהות (אותה שאילתה). המחיר: +112 MB ל-seforim.db (4.44 GB), +3.8 שניות בבנייה. לא מימשתי: לבעלים להחליט על הגודל |
| אותה שאילתה בלי אינדקס חדש | אף אינדקס קיים לא מכיל גם את connectionTypeId וגם את targetBookId; בכל כיוון הצירוף קורא את שורות link עצמן | נדחה: אין דרך בצד האפליקציה |
| selectCommentatorsByLineRange (לא Official) | בראשית שורות 0-60: 43 ms מול 12 בהנעה מ-line, תוצאות זהות | נדחה: ב-seforim.db הרשמי כבר רצה הגרסה ה-Official, וזו של מסדים מצורפים קטנים |
| רשימת הספרים בטעינה (book_dao.dart:113/128) עם heShortDesc ו-heDesc | 13.1 ms מול 5.1 בלי שתי העמודות; 1.82 מיליון תווים (כ-3.6 MB) | נדחה, איכות: התיאור מוצג בכרטיסי הספרייה (grid_items.dart:51-55). טעינה עצלה = תיאורים שקופצים מאוחר יותר |
| AcronymsCache, כל book_acronym (acronyms_cache.dart:195) | 30 ms, פעם אחת, ב-worker, 41,579 שורות, אינדקס כיסויי | נדרש עכשיו, בכוונה |
| מפתח AltToc של איתור מקורות (alt_toc_flat_index.dart) | טווח 1 ms, DISTINCT textId 16 ms (כיסויי), מספרי פרקים 4 ms | תקין |
| breadcrumb, רשימת AltToc לספר, תחילות פרקים, TOC לספר, כל הטקסט של ספר | 0.0-0.6 ms; משנה ברורה, כל 18,119 השורות: 7.9 ms | תקין, כולם עם אינדקס |
| backfillMissingLineRefIndexes (seforim_repository.dart:1504), סריקה של line | רק במסד הספרים האישיים, ופעם אחת לכל גרסת פורמט (דגל ב-db_meta) | תקין |
| COUNT(*) על tocText (TocTextQueries.sq:15) | 2-8 ms, רק בסטטיסטיקה | תקין |
- אין ענף ואין PR. אם הבעלים מאשר את האינדקס: patch לבנייה של SeforimLibrary (CREATE INDEX + ANALYZE אחרי יצירת האינדקסים), ובאפליקציה אין שינוי (המתכנן בוחר בו לבד; ה-plan נבדק).
- איך לשחזר: הסקריפטים ב-wip/fix-load-db, בתיקייה load-db/:
  - dart_sql.py ו-sq.py: חילוץ המשפטים וה-EQP.
  - t3.py ו-t4.py: מדידות warm ו-cold.
  - ledger.py ו-fill.py: בניית LOADS.tsv.
  - העותק עם האינדקס: cp seforim.db idx.db, ואז CREATE INDEX ו-ANALYZE על idx.db, ואז python3 t3.py idx.db.
