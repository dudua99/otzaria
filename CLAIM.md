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
heartbeat: 2026-12-31T19:38:07Z
- QA commits local (not pushed yet): a2d6dfe1f test (passes on dev 7c7efc06c, fails on 024412873: 1 vs 2), 092c52337 fix (listener kept after first show, re-show of a plugin tab -> _requestUpdateCheck, no rebuild)
running: 127 related test files -j1 on /home/user/qa2 (branch+QA) and /home/user/base (dev), logs /home/user/logs/rel_*.log
next: push to perf/tabs-3112, merge-tree vs open PRs, prbody/speed31d-qa
done: prbody/speed31d-qa 9b21e8f20e0023c60a56d86a596b45b144a450fe (READY; QA commits a2d6dfe1f + 092c52337 pushed to perf/tabs-3112) 2026-12-31T20:03:30Z
