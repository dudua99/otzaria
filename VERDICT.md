READY
SEFORIMLIBRARY-LOCAL-CHECK: RetiredIndexesTest was NOT run in the cloud (the root Gradle build needs the Android Gradle plugin from dl.google.com, blocked here). Apply PATCH-SeforimLibrary.diff on Otzaria/SeforimLibrary `otzaria` @ b342c712f4ab and run `./gradlew :generator-common:jvmTest --tests '*RetiredIndexesTest*'` (expected: both cases pass; the first one fails on b342c712 once only the test commit is applied).

# size-db — seforim.db (Otzaria/SeforimLibrary) — worker 99-U9, 24.12

## Result
- One change that needs no decision, ready as a PR in **Otzaria/SeforimLibrary** (not in otzaria): `PATCH-SeforimLibrary.diff` (2 commits on `otzaria` @ b342c712f4ab1c0e37f3524894c9fbe8d7bcf023: the test, then the change). PR title: `perf(db): הסרת שלושה אינדקסים כפולים של tocText/tocEntry (‎-55MB)`; body: BODY.md.
  - retires `idx_toc_text`, `idx_toctext_text_length`, `idx_toc_text_id` the way idx_link_type / idx_line_heref / idx_link_source_line were retired (Database.sq + RetiredIndexesTest → the next patch runs DROP INDEX IF EXISTS).
  - full v44: disk 4,441,571,328 → 4,386,324,480 (**-55.2MB**, VACUUM as in the build); download 2,168,657,753 → 2,155,033,644 (**-13.6MB**); DROP on a user copy 171 ms; no schema change.
  - same speed: EXPLAIN plans equal for every tocText / tocEntry.textId query shape (plans_toc_before/after.txt; only `ORDER BY text` moves to the identical UNIQUE autoindex); timings on 1 core equal (timing_toc.txt).
  - no reader names these indexes (otzaria dev, SeforimLibrary, Zayit, KleiKodesh); the app opens seforim.db read-only, so its DDL for user_books.db does not bring them back.
- Three schema-8 ideas with numbers (-131MB WITHOUT ROWID, -129MB heRef prefix, -53MB bare frames): one short Hebrew question in QUESTION.md.
- Everything else: IDEAS.md (14 ideas, each with disk / download / speed / patches / repo / one-time price / risk / decision).

## Key facts found
- The download is dominated by line text: line_content = 1,693MB on disk and 1,490MB of the 2,169MB download (69%). Each line is already a level-19 zstd frame with a 2MB dictionary (re-encoding at 19 gives byte-identical totals), so neither a higher outer level nor `--long=27` helps much (-20.5MB, 0.9%, for +120MB unpack RAM on a weak device → rejected).
- Page overhead is per cell (627MB), unused space only 52MB → page size changes give nothing.
- The 14 small indexes listed in the notes are 0.7MB together → not worth a change.
- Release indexes on link are exactly the 6 expected ones (read-only open, as notes/round24.md requires).

## Files
README.md (every command), IDEAS.md, QUESTION.md, BODY.md, PATCH-SeforimLibrary.diff, dbstat-v44.txt (size of every table/index), perobj.tsv (download share of every b-tree > 3MB: raw bytes and zstd -19 bytes), plans_toc_before.txt / plans_toc_after.txt, timing_toc.txt, scripts/.
