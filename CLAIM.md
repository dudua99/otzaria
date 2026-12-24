claim: fix-btn-click300b
time: 2026-12-24T11:29:09Z
worker: 99-U10
what: btn-click300b perf (preview at once on a click in the three search result lists)
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/btn-click300b.md + notes/btn-click300.md + prbody/btn-click300-fix
wip: wip/fix-btn-click300b (none yet)
next: read notes, branch from perf/first-click-now-btn-click300
interrupted: 2026-12-24T11:29:40Z not started — only ~45 min left in this run, and the base branch perf/first-click-now-btn-click300 is still under QA (claim/qa-btn-click300, "2 required corrections"); the note says build on its QA head. Free to take over now.
done so far (useful for the next worker):
- baseline measured by btn-search (prbody/btn-search-fix, row S10): click on a result with the pane open -> previewTarget set: 536 ms warm / 565 cold on normal, first frame 137 ms (Linux profile, v44 + index).
- probe scenario: wip/fix-btn-search scenarios/search_test.dart action 'search open result' (expect = tab.previewTarget != null). For this item add: 'click another result with the pane open' (setup: search + click result 1 + wait; act: click result 2; expect previewTarget matches result 2) and 'open by double click'.
- runner gotcha: untracked scenario files are not in the runner's build stamp -> rm build/linux/x64/profile/action_probe.stamp before each run.
- design note: the card's InkWell is not rebuilt when previewTarget changes (only ResultCardFrame in a ValueListenableBuilder), so a build-time choice between FirstTapNow and InkWell(onDoubleTap) would be stale; decide in the tap handler (immediate when pane open on another result, else an own 300 ms timer that reproduces today's wait).
next: wait for prbody/btn-click300-qa, branch perf/first-click-now-search-btn-click300b from its head, then notes/btn-click300b.md
