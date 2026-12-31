claim qa-speed31d
worker: 00-A
time: 2026-12-31T19:29:27Z
what: independent QA per QA.md of prbody/speed31d-fix, branch perf/tabs-3112 @ 024412873
instructions: QA.md + notes/dec31.md speed31/speed31d + notes/round29.md perf29 rules + notes/btn.md section 0
wip: (none yet)
next: read diff, look for one case that got worse for the user (TickerMode dependents)
heartbeat: 2026-12-31T19:31:43Z
done so far: diff read; 4 callback sites = same state dev already has before the first callback (no dependency) -> fine; ToolTabScreen notifier: only one GlobalKey use (reading_screen TabContentBoundary under ObjectKey TickerMode) -> no reparent path found
finding: ToolTabScreen.build calls _requestUpdateCheck -> PluginUpdatesCubit.ensureChecked (TTL 6h / retry 30m, "on opening a plugin tab"). On dev every re-show rebuilt -> re-check when coming back to a plugin tab (TickerMode in build since 1119322bf 2.8, update check eafb426d8 23.8). On branch: no re-check on re-show -> a long-open plugin tab never retries after a failed check / never refreshes after 6h
next: test that fails on branch (re-show after retryTtl calls ensureChecked again), fix by keeping the visibility listener after activation for plugin re-check only (no rebuild), related tests, prbody
