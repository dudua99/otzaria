claim: fix-load-tools
started: 2026-12-27T06:11Z by worker 00-D
heartbeat: 2026-12-27T06:19:23Z
instructions: notes/load27.md (units, load-tools) + notes/round24.md + notes/btn.md + FIX.md
wip: wip/fix-load-tools 607ec27af (= perf/laaz-at-need-load-tools)
done so far:
- launch ledger of load-launch (wip/fix-load-launch LOADS.tsv) read; its untraced 'whole book text 3,916 rows' = DictionaryLookupRepository.ensureLoaded -> ensureLaazLoaded (main.dart:1436)
- laaz entries: only reader _loadLaazLinksInternal (awaits it itself); cost per launch normal: worker read 35 ms + parse 130 ms (JIT) + 3,838 entries kept
- fix: b59d3115c test (2 fail on dev), 607ec27af drop laaz from launch warm-up + entries||links in parallel at need; test/tools/dictionary 135/135
- tz DB init 37 ms sync on main isolate before reveal (main.dart:768 -> _initializeTimeZonesOnly): many tz.getLocation users in calendar -> next (risky)
- acronyms 280 ms / +44 MB RSS, aramaic 202 ms / +27 MB at launch: needed by the first right click (shows nothing until loaded) -> keep
next: weak numbers, related tests base/branch, merge-tree, LOADS.tsv, prbody/load-tools-fix
done: prbody/load-tools-fix 5b12f63 (READY, perf/laaz-at-need-load-tools @ 607ec27af) 2026-12-27T06:31:34Z
