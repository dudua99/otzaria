claim: fix-p24-persist
time: 2026-12-24T05:27:45Z
worker: 99-U9
instructions: WORKER.md + notes/round24.md + notes/p24-persist.md
wip: none yet
next: scout saving tabs/workspaces/history, measure
progress 2026-12-24T05:29:17Z: scout. Candidate A: window blur/minimize (ReadingScreen lifecycle inactive/hidden/paused) -> FlushHistory + SaveTabs each time; history mutate (UserStateListStore.mutate) rewrites identical JSON and notifies the other windows (HistoryBloc LoadHistory). Plan: skip unchanged write in _mutateLocked + no peer notify. Candidate B: WindowSessionStore.save identical tabs row (upsert WHERE changed).
next: count test (2 windows, 200 history, FlushHistory x2) in test/history/
