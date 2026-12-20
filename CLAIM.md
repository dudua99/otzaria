claim: fix-7831
claimed: 2026-12-20T11:44Z by worker 99-U7
instructions: FIX.md + notes/7831-input.md
wip: wip/fix-7831 ba8ac979f (branch fix/renamed-book-titles-v44-7831)
done so far:
- 43->44 delta (SeforimLibrary tag v44-20261218123905, patch-v43-v44.db.zst) inspected: upsert_book 2463 = new title 'חידושי...' totalLines 660; NO line/delete rows for book 2463 -> delta is fine.
- Report shows recentBookOpens title = OLD title 'חדושי' -> book reopened from a saved reference (tab/history) with the pre-rename title; DB text lookup is by title+category -> 0 lines.
- App has a static verified rename table lib/data/official_book_title_renames.dart (v39->v40 only, #2766, 2f7023d63); v43->v44 renames missing.
- v40/v43/v44 full DBs + patches 40-41..43-44 chained: 191 id-matched renames (134 in 43-44); chain == v43 DB and == v44 DB. Table extended (commit ba8ac979f), test test/data_providers/official_book_title_renames_v44_test.dart fails on dev (2 of 3), passes on fix.
next: related tests branch vs base, analyze/format/ui_lint, merge-tree vs open PRs, prbody.
heartbeat: 2026-12-20T11:56:27Z
done: prbody/7831-fix 372f1fdad (fix branch fix/renamed-book-titles-v44-7831 @ ba8ac979f) 2026-12-20T12:02:18Z
