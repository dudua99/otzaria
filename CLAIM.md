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
