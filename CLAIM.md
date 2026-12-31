claim: close7883f fix by worker 00-B, 2026-12-31T11:13:06Z
instructions: FIX.md + notes/dec31.md section close7883f + prbody/close7883e-qa
branch: fix/close-disabled-plugin-tabs-7883-v5 @ 0f8cc07af
next: guard in PluginSystemDatabase._connection with a deterministic test
heartbeat: 2026-12-31T11:39:12Z
wip: wip/fix-close7883f d0c441596
done so far:
- root causes: (1) stale open in _connection after resetForTests (guard + deterministic test 6e9878fac/2b033e922); (2) test used the real CalendarAlertsOwner, its reconcile opened the plugin db after tearDown (d0c441596)
- 30 loaded runs with both: 0 failures (before: 6/30)
next: acceptance 30 runs again, test/plugins -j 1 branch vs base, analyze/format, result
heartbeat: 2026-12-31T11:53:59Z running test/plugins -j 1 on branch (/home/user/otzaria) and base 0f8cc07af (../base7883); acceptance 60/60 runs clean
done: prbody/close7883f-fix 4db8e4fe0 (branch fix/close-disabled-plugin-tabs-7883-v5 @ d0c441596) 2026-12-31T12:00:28Z
