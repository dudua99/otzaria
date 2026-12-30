claim: fix-idxsize8533
worker: U10
time: 2026-12-30T13:17:01Z
will: measure index size old engine vs SeforimSearchEngine per notes/pal30.md idxsize8533
instructions: FIX.md + notes/pal30.md idxsize8533

heartbeat: 2026-12-30T13:20:46Z
wip: wip/fix-idxsize8533 e2c350770
done so far:
- corpus built (pages3000/pages10000.jsonl from seforim.db v41 via corpus.py in wip)
- old engine example idxsize.rs building (otzaria_search_engine v7.0.1); new engine harness idxsize.dart (SeforimSearchEngine v0.3.5 demo)
- dev removes the old engine's root index (SeforimBackend.removeForeignIndex / _retireForeignIndex) - still to verify
next: run both on both corpora, table of sizes per file type

heartbeat: 2026-12-30T13:24:24Z
done so far:
- PDF pages corpus, user part: old 7.0.1 3000p=15,178,024 B, 10000p=47,294,481 B; new v0.3.5 3000p=15,472,521 B (13,850,063 before merge), 10000p=47,975,695 B (46,153,801 before merge). Ratio ~1.01-1.02.
running: full library index build with new engine (otzaria_demo build --keep-marks --text-parts on seforim.db v41) + listing of the old v41 prebuilt index archive
next: compare library index old vs new; check dev's removal of old root index files (otzaria_book_order.json/otzaria_book_numbers.json/semantic not in the regex?)
heartbeat: 2026-12-30T13:39:27Z (loop)

heartbeat: 2026-12-30T13:50:57Z
done so far:
- library index: old v41 prebuilt 2,481,928,494 B; new v0.3.5 build 1,854,260,187 B (peak 5.03 GB during build)
- FOUND: user index of v0.3.5 keeps orphan segment files (.store/.fast, not in meta.json nor .managed.json) when the index is reopened (startMerge) while the writer's merges still run: 10k pages = 98,154,004 B instead of 47,975,676. Cause: worker writer 'close' = w.close() (otzaria/lib/async_search.dart), not closeAndWait; app guard _filesSettled caps at 1 min. With closeAndWait: 0 orphans.
- app fix branch fix/index-size-8533 (book order files of old index not removed): test c37fd9f5f, fix 0fd39578d (not pushed yet)
running: build of engine master f567a929 (has 007abe70 'Closing an index waits for the merges its closed writers left') to see if master fixes the orphans
next: test master; base test counts; write prbody
heartbeat: 2026-12-30T13:54:30Z (loop)

done: prbody/idxsize8533-fix b18ebfb210 (2026-12-30T13:55:04Z)
