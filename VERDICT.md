6805 READY | 6604 READY | 7240 READY | 7556 READY | 7556B MEASURED
lib16b (6805v2 + 6604g + 7240 + 7556 אפשרות א, ומדידת אפשרות ב) — הכנה בלבד. לא נפתח PR, לא נפתח issue, ולא נדחף כלום ל-Otzaria/*.

## קלטים
- שחרור v43-20261212161059 (build_provenance.json): קוד SeforimLibrary beabce5f, SeforimMagicIndexer a5a0245b, ספריא 2026-12-11_03-13-48688316753-1, otzaria-library library-links-48692331114-1-640ae774b3d8, ForDB 50e77d9b…3524, acronymizer 20261208. כל ה-sha256 נבדקו (`build/dl.sh`).
- v1 = beabce5f. v2 = v1 + 6805 (3 קומיטים) + 6604 (2) + 7556 א (2) + acronymizer.db עם 7240. v3 = v1 + fix-7556-general (אפשרות ב). v2 ו-v3 הוזרעו ב-buildstate הסופי של v1 (6a4850b1…).
- עקיפות סביבה מקומיות, זהות בכל הבניות ולא חלק מהתיקונים: `build/local_workarounds.diff` (בלי יעדי Android, stub ל-@Stable, מראה Maven Central), JDK Oracle 25.0.1, `-PinMemoryDb=false --max-workers=2`.
- v1 זהה ל-v43 שפורסם: 8,394 ספרים, 8,052,626 שורות. (הקישורים 4,470,284 מול 7,109,195: את ה-relink ב-GPU לא מריצים מקומית; זהה בכל הבניות.)

## משכים (4 ליבות / 15GB)
v1 217 דק', v2 189 דק', v3 173 דק'; compressLineContent ‏~19 דק' לכל DB; producePatchAndVerify ‏8 דק'.

## v1 → v2 (ארבעת התיקונים)
- producePatchAndVerify: ✅ "Patch apply verified: target hash matches new" (960900f6…). patch.db 2.17MB → 683KB zstd.
- השוואת SQL מלאה, כל טבלה וכל עמודה (`delta/cmp-v1-v2.log`, `delta/attrib-v1-v2.tsv`). כל שורה שויכה:
  - 6805: ספר 3900 בית יוסף — line 119 (charCount), line_content 119 (רק ה-'%' התועה, 261), version_line 119 (charCount, התוכן נשאר NULL), book contentHash.
  - 6604: link_range +15,566, link_coverage +22,507 על 38 זוגות גמרא→חברותא; 0 שינויים ב-link. המספרים לכל ספר זהים למדידת 6604g.
  - 7240: book_acronym +2 (ספר 301: קר"ש, רמב"ם קר"ש), book_alias_rule +1 (בפאץ': הטבלה נשלחת שלמה ב-3 migrations).
  - 7556 א: ספר 5738 תשובות רש"י — line 339, line_content 339 (רק "(אות) " בתחילת שורה), line_divine_name שורה אחת עם מפתח חדש (היסט 4), book contentHash.
  - sqlite_stat1/stat4: סטטיסטיקות ANALYZE בלבד. שום דבר אחר לא השתנה, ואף מזהה שורה לא זז.

## v1 → v3 (אפשרות ב, מדידה בלבד)
- producePatchAndVerify: ✅ verified (345aede0…). patch 25.4MB → 19.3MB zstd.
- 51 ספרים (ה-48 + דינא דגרמי, פסקי חלה, תשובות הרמב"ם מהדורת בלאו), 37,229 שורות: 37,007 "(אות) " בתחילת שורה + 222 ה-"(א) " של #6106 ברדב"ז ח"ה. version_line 4,660, line_note 827 (רק charPos), line_divine_name 522 שמפתחם זז + 3 "יה" חדשים בשומר ישראל. מזהי שורות, lineIndex ו-heRef לא זזים. אין שינוי שאינו מוסבר. פירוט: PROGRESS.md, `optionB/`, OPTION_B_SECTION.md.

## פאצ'ים (git format-patch מול ה-head הנוכחי)
- 6805/ (3), 6604/ (2), 7556/ (2): מוחלים נקי עם git am על Otzaria/SeforimLibrary `otzaria` 1ccca151 (נבדק שוב 16.12 15:4xZ).
- 7240/ (2, עם Signed-off-by): מוחלים נקי על Otzaria/SeforimAcronymizer `master` b81d29a. **המזהים מוספרו מחדש מעל #140**: Acronyms 61690–61691, BookAcronyms 64971–64972 (הגרסה הקודמת התנגשה עם #140). האיחוד עם #140 נבנה ללא התנגשות מזהים; מי שימוזג שני צריך rebase טריוויאלי של שורות סמוכות.

## בדיקות יחידה (מהריצה הקודמת, הקוד לא השתנה)
- עץ v2 (beabce5f + 6805 + 6604 + 7556א): sefariasqlite 1272/0, otzariasqlite 202/0. על 1ccca151: 6805 1273/0, 6604 286/0 (Sandwich 6/6, Curated 4/4, WordCoverage 7/7), 7556 1269/0. קומיטי הבדיקה לבד נכשלים כמצופה.
- 7240: alias_rules --check ok, ownership 53/0, validate-db.sh passed, round-trip זהה.

## הערות
- 6604: אחרי השחרור נוסף ב-`otzaria` מעבר יישור לפי כיסוי מילים; מעבר הכריך רץ אחריו, ולכן על ה-head המספרים יכולים להיות מעט שונים (נאמר ב-PR_BODY).
- 7556: ה-PR הוא אפשרות א; אפשרות ב מוצגת ב"להחלטת המתחזקים". הערה למסמך הקודם: הכלל של אפשרות ב תופס גם `Seif` עם שם עברי ריק ושם אנגלי "Paragraph" (ממופה ל"פסקה"), ולכן 51 ספרים ולא 48.
- 7402 לא נכלל (בוטל).
