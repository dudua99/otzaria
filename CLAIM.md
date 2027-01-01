claim: fix-speed59 by worker 00-B at 2027-01-01T06:23:09Z
instructions: WORKER.md + notes/jan01.md sections speed58/speed59/speed60 + speed43-45 rules
plan: speed59 perf (personal notes panel and reader side panels): read older TABLE.tsv, counting test failing on dev, remove real work only
next: read older TABLE.tsv (speed52, speed53, perf29, perf30), measure
heartbeat: 2027-01-01T06:34:44Z
wip: wip/fix-speed59 (test commit e09dca46c; fix uncommitted locally -> pushing soon)
done so far:
- candidate: lib/personal_notes/widgets/personal_notes_sidebar.dart ValueListenableBuilder of visible lines wraps header + whole list; with "show only visible" OFF every reader scroll rebuilds header + all note cards (9 steps: 9 header, 189 NoteTile rebuilds on dev, 0/0 with fix)
- test: test/personal_notes/widgets/personal_notes_sidebar_scroll_rebuild_test.dart (fails on dev)
- fix: valueListenable = state.showOnlyVisible ? _visibleLineIndices : static const-empty notifier
next: timing 2000 notes (test/zz_local), related tests branch vs dev, analyze, merge-tree, prbody
heartbeat: 2027-01-01T06:42:50Z
wip: wip/fix-speed59 13d5fc944
done so far:
- widened fix: _visibleNotesRevision bumps only when visible lines change the filtered notes (or emptiness); builder reads _visibleLineIndices.value. Tests: 3 pass on branch, 2 fail on dev (9 header rebuilds each)
- timing (debug test, 2000 notes, 30 visible lines): filter ON same notes ~37 ms/step on dev; filter ON moving ~110 ms/step
next: timing log /tmp/w/timing.log (test/zz_local/notes_scroll_timing_test.dart, not committed), related tests branch vs dev, merge-tree, clean branch perf/sidepanels-0101 (test commit + fix commit), prbody with TABLE.tsv
done: prbody/speed59-fix 248a3ec (branch perf/sidepanels-0101 @ a1f4b5149) 2027-01-01T07:05:12Z
