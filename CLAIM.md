claim: 2026-12-22T14:42:36Z worker 99-U7
key: fix-7883z
what: #7883 close plugin tabs on disable (FIX.md + notes/DIG22.md + notes/in/7883.md)
wip: wip/fix-7883z (none yet)
next: setup flutter, read notes
wip: wip/fix-7883z 937272abf
instructions: FIX.md + notes/DIG22.md + notes/in/7883.md (Y-PLONI 'כן')
done so far:
- test 35eba8b90 + fix (orphanedPluginToolTabsForState filters savedEnabled) on wip
next: run test fail-on-base, suites, analyze/format/ui_lint, merge-tree, shots
heartbeat: 2026-12-22T15:02:10Z
done so far:
- fix commits on wip/fix-7883z; new test fails on dev (10/1), passes on branch (11/0); format/analyze/ui_lint clean; merge-tree vs 44 open PRs: no new conflict
- running: related suites (89 files) branch vs base; real-app shots harness /home/user/shots (design-gallery plugin pinned tab, disable)
next: collect suite counts, shots after, push qa-shots/7883z-real + prbody/7883z-fix
done: prbody/7883z-fix 92881e387 (branch fix/close-disabled-plugin-tabs-7883 @ 937272abf, shots qa-shots/7883z-real)
