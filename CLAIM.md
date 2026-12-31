claim fix-speed31e
start: 2026-12-31T14:19:08Z
worker: 00-D
instructions: WORKER.md + notes/dec31.md speed31 + speed31e + notes/round29.md perf29 rules (+ round24.md, btn.md 7-12)
plan: calendar/tools/plugins screens: open, first frame, work while hidden; branch perf/tools-3112
wip: wip/fix-speed31e (test commit)
done so far:
- candidate: ToolTabScreen context.watch<SettingsBloc> -> select(hiddenBuiltInToolIds, isOfflineMode); measurement tab 1248 -> 1 elements rebuilt per unrelated settings change
next: calendar count probe, related tests, TABLE.tsv
heartbeat: 2026-12-31T14:35:40Z
done: prbody/speed31e-fix b291fc833 (2026-12-31T15:10:27Z); branch perf/tools-3112 @ 037965104
