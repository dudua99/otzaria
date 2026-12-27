claim: fix-8171f
time: 2026-12-27T05:29:33Z
worker: 00-W1
what: queue item 8171f (feature #8171 commentator preview loads by scrolling)
instructions: FIX.md + notes/ms27.md section 8171f + WORKER.md
wip: wip/fix-8171f 2c4147745 (failing tests: links + notes preview scroll-to-end loads next step)
done so far:
- 05:44Z worktree /tmp/w/f branch feat/commentator-preview-load-on-scroll-8171 on upstream/dev d9be5e5e5; tests fail on dev (3 instead of 8)
- impl (local, uncommitted): _ShowMoreButton listens to enclosing ScrollPosition; extentAfter < viewport -> +5 once per frame; button kept for keyboard/screen reader; notes copy test loop adapted (ensureVisible now auto-loads)
next: run test/book_common/view, commit fix, related suite branch vs base, prbody
- 05:50Z fix committed+pushed to wip/fix-8171f: 2c4147745 (tests) 82f2eadbb (fix). preview test files: branch 24/24, base(5d32e38bf) 22/2 (the 2 new). analyze/format/ui_lint clean, merge-tree clean, PR #8114 no conflict
- related suites running (155 files from test importing commentator_links_preview/commentators_menu/importers): /tmp/w/fsuite.sh f and fb in parallel
next: counts -> push branch feat/commentator-preview-load-on-scroll-8171, prbody/8171f-fix (draft BODY in container /tmp/w/pb2)
heartbeat: 2026-12-27T06:01:50Z (loop, related suites running: bash /tmp/w/fsuite.sh f|fb, 155 files)
heartbeat: 2026-12-27T06:16:52Z (loop, related suites running: bash /tmp/w/fsuite.sh f|fb, 155 files)
done: prbody/8171f-fix 41a901d (2026-12-27T06:20:21Z) READY; branch feat/commentator-preview-load-on-scroll-8171 @ 82f2eadbb
