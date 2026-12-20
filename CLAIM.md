claim: fix-7831
claimed: 2026-12-20T11:44Z by worker 99-U7
instructions: FIX.md + notes/7831-input.md
wip: wip/fix-7831 (none yet)
done so far:
- 43->44 delta (SeforimLibrary tag v44-20261218123905, patch-v43-v44.db.zst) inspected: upsert_book 2463 = new title 'חידושי...' totalLines 660; NO line/delete rows for book 2463 -> delta is fine.
- Report shows recentBookOpens title = OLD title 'חדושי' -> book reopened from a saved reference (tab/history) with the pre-rename title; DB text lookup is by title+category -> 0 lines.
- App has a static verified rename table lib/data/official_book_title_renames.dart (v39->v40 only, #2766, 2f7023d63); v43->v44 renames missing.
next: download v43 full DB, compute verified id-matched renames 43->44, extend table + test.
heartbeat: 2026-12-20T11:44:49Z
