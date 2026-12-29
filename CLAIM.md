claim: fix-perf29-new
started: 2026-12-29T14:02:41Z
worker: U9 (99-U9)
instructions: WORKER.md + notes/round29.md (perf29 rules, perf29-new) + notes/round24.md + notes/btn.md 7-12
plan: review every lib-touching first-parent merge on upstream/dev since 27.12, find work that runs for nothing, count tests + fix
wip: wip/fix-perf29-new (not yet)
next: setup flutter, list PRs
heartbeat: 2026-12-29T14:07:10Z
done so far:
- flutter 3.50.1 at /root/sdk/flutter, pub get OK on upstream/dev 26b643ca2
- 42 first-parent merges since 27.12 listed; reviewing lib diffs (side panels 5acf9a271, #8282, #8364, find-ref PRs)
next: pick candidates, write count tests
heartbeat: 2026-12-29T14:27:01Z
wip: perf/new-2912b da0cf8330 (CLEAN branch; perf/new-2912 + wip/fix-perf29-new are an older unformatted copy, ignore)
done so far:
- win1 library panel arrow rebuilds 48->2 rows (test+fix)
- win2 library panel arrow re-sorts whole tree: 25,820 order reads per 2 keys -> 0 (test+fix)
next: search scope menu author query on cursor move (search_scope_menu.dart _onQueryChanged), find_ref_visibility allowsCandidate early return, chronology per open
heartbeat: 2026-12-29T14:42:25Z
wip: perf/new-2912b 2a1c4a17e (3 wins, 6 commits)
done so far:
- win3 library results: first letter after results rebuilt all result rows (46) via identity compare of selectedMatchFilters -> 0
- branch tests: test/library+side_panels+responsive 948 pass; test/navigation+search+focus 2630 pass, 5 skip, 3 fail (root-permission tests? check base)
next: base test run in ../base (running), ui_lint, merge-tree vs open PRs, BODY/TABLE
