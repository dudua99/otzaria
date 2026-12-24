claim: fix-p24-persist
time: 2026-12-24T05:27:45Z
worker: 99-U9
instructions: WORKER.md + notes/round24.md + notes/p24-persist.md
wip: none yet
next: scout saving tabs/workspaces/history, measure
progress 2026-12-24T05:29:17Z: scout. Candidate A: window blur/minimize (ReadingScreen lifecycle inactive/hidden/paused) -> FlushHistory + SaveTabs each time; history mutate (UserStateListStore.mutate) rewrites identical JSON and notifies the other windows (HistoryBloc LoadHistory). Plan: skip unchanged write in _mutateLocked + no peer notify. Candidate B: WindowSessionStore.save identical tabs row (upsert WHERE changed).
next: count test (2 windows, 200 history, FlushHistory x2) in test/history/
progress 2026-12-24T05:34:26Z: wip/fix-p24-persist c94ca336f — 2 wins, each test+fix: (A) UserStateListStore.mutate skips identical JSON (ROLLBACK, no peer notify): FlushHistory x3 unchanged: writes 3->1, other-window emissions 6->2. (B) WindowSessionStore.save upsert WHERE changed: identical tabs row not rewritten.
next: related suites branch vs dev (test/core/user_state test/tabs test/history test/workspaces test/bookmarks), merge-tree vs open PRs, then prbody/p24-persist-fix
done: prbody/p24-persist-fix 03a82ff 2026-12-24T05:42:20Z (READY, perf/unchanged-list-write-p24-persist c94ca336f)
