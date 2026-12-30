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
