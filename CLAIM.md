claim: fix-re8304
time: 2026-12-27T01:55:06Z
worker: 00-W7 (one-shot)
what: 4th round of #8037 (scrollbar thumb), per QUEUE row re8304
instructions: FIX.md + notes/re8304.md + QUEUE row re8304
wip: wip/fix-re8304 (not yet)
done so far: claimed
next: setup flutter, fetch closed PR #8304 head, reproduce the 3 review problems as failing tests

heartbeat: 2026-12-27T02:02:30Z
done so far:
- read pr-8304 (closed) code + review; package positioned_sliver_list 0.2.5 (= Otzaria/positioned_sliver_list 21eac68) has NO public signal for a landed jumpToIndex: it lands via scrollOffsetCorrection, same as estimate corrections.
- design: library exposes a counter of layouts that landed a requested target; scrollbar: scroll deltas move thumb at ScrollUpdateNotification, metrics notification only checks the counter (no per-child work); unreported pixel change without landing = correction -> keep thumb top.
next: library patch + tests in ~/psl, app patch + failing tests with a LOCAL dependency_override (never committed); verdict NOT READY / NEEDS LIBRARY MERGE

heartbeat: 2026-12-27T02:18:51Z
wip: wip/fix-re8304 d511e4480
done so far:
- library patch ListController.targetLayouts in ~/psl (lost with container; patch will go to prbody); 4 lib tests pass
- app: test file 87 cases: branch 87/0; pr-8304 code 85/2 (+T1 fails too after fix of the test => 3 review tests fail); dev 71/16
- local test run needs .dart_tool/package_config.json pointed at the patched package (never committed) + libgtk-3-dev
next: related suites branch vs dev, analyze/format/ui_lint, merge-tree, final branch + prbody (NOT READY / NEEDS LIBRARY MERGE)

heartbeat: 2026-12-27T02:30:29Z
done so far: final branch fix/scrollbar-thumb-stable-on-estimate-8037-v4 @ 1ff99924b pushed (test commit + fix commit)
running: related suites (244 test files) branch vs base, -j 1 (~25 min). re-run: flutter test --no-pub -j 1 <files importing the widget or its users>
next: write prbody/re8304-fix (NOT READY, NEEDS LIBRARY MERGE) with the library patch file
heartbeat: 2026-12-27T02:45:32Z (loop)
heartbeat: 2026-12-27T03:00:35Z (loop)
done: prbody/re8304-fix 39853fe44 (NOT READY, NEEDS LIBRARY MERGE psl/target-layouts-re8304 de174a405; app branch fix/scrollbar-thumb-stable-on-estimate-8037-v4 @ 1ff99924b) 2026-12-27T03:15:03Z
heartbeat: 2026-12-27T03:15:37Z (loop)
