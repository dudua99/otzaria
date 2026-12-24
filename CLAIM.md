claim: fix-btn-tabs2
time: 2026-12-24T12:47:26Z
worker: 99-U10
instructions: WORKER.md + FIX.md + notes/round24.md + notes/btn.md section 0 + notes/btn-tabs2.md (or section in notes/btn-areas.md)
wip: none yet (wip/fix-btn-tabs2)
next: read notes, set up flutter
takeover-of: claim-old/fix-btn-tabs2-2412 (99-U7, interrupted 12:45Z); continuing from notes/btn-tabs2.md HANDOVER 14:45
wip: perf/tab-switch-rebuilds-btn-tabs2 5fe58aad2 (= wip/fix-btn-tabs2 165d53b40 rebased onto upstream/dev cd5783445; 5/5 tests pass)
heartbeat: 2026-12-24T12:54:30Z
done so far:
- stale-state audit by code (in progress): every value the cached tab item reads is in _tabItemInputs, read live from the bloc in callbacks, a self-listening widget (LiveTabTitleBuilder, SearchTabLeading, _hoverCloseHeld VLB), or an inherited lookup on the title bar context (-> didChangeDependencies -> _dependencyGeneration). OpenedTab has identity ==.
- env: flutter 3.50.1 ~/flutter, probe env ready, library v44 download running (tool/perf_probe/fetch_real_library.sh, log /root/logs/fetch.log)
next: tests for the remaining in-place values (live location, twin mark, language, density, text scale, tool tooltip, combined pane title); profile build base+branch; normal 5 launches + weak (probe >= 68c650bb3)
heartbeat: 2026-12-24T13:05:06Z
done so far:
- perf/tab-switch-rebuilds-btn-tabs2 940b99432: + test commit (4 new tests: language, density+text scale, live location + new twin, combined pane title + plugin tooltip in place; 9/9 pass) + removed redundant combined-pane input (CombinedTab.title already has both pane titles). Mutation check: removing each of generation/tooltip/twin/pinned/shortcut/selection from _tabItemInputs fails a test.
- profile build base (/root/base = upstream/dev cd5783445 + probe 68c650bb3 untracked) done; branch build running
next: measure normal 5 launches each side (switch tab 3/15/40, close tab 15) --count-builds, weak 3 launches each; related tests branch vs base; prbody
heartbeat: 2026-12-24T13:12:20Z measurement running: /root/scen/measure.sh (copy in work/; scenario work/tabs_test.dart copied to integration_test/action_probe/ of both worktrees; base=upstream/dev cd5783445, branch=940b99432; probe files from perf/action-probe-btn 68c650bb3 untracked); related suites work/related.sh (50 files importing the 4 touched files). Stale-state audit done: work/STALE-AUDIT.md
heartbeat: 2026-12-24T13:27:56Z
done so far:
- related suites (49 test files importing the 4 touched lib files, -j 1): branch 1,102 pass / 0 fail, base 1,092 / 0 (+10 = new tests); format/analyze clean, ui_lint exit 0 no new
- merge-tree clean vs #7417 #8104 #8156 #8157 (touch our files) and the other §9 PRs
- normal probe 2 base + 1 branch launches in work/*.tsv (summary: python3 work/summ.py base wt). RSS +20 MB per branch launch so far: watch.
next: wait measure.sh (normal 5+5 then weak 3+3), then prbody
heartbeat: 2026-12-24T13:45:06Z normal 3+3 launches done (work/*.tsv); BODY template + FILES.tsv in work/
heartbeat: 2026-12-24T13:55:39Z normal base 4 / wt 3-4 launches; note: base launches 1-2 and wt launch 1 overlapped the related-suite run (CPU contention): summ.py SKIPA=1,2 SKIPB=1 for the clean subset
heartbeat: 2026-12-24T14:07:29Z normal 5+5 done (work/normal-all.md, normal-clean.md). wins 15/40 tabs; 3 tabs: rebuilds -20%, time flat, cold sample ambiguous -> dedicated A/B 'switch tab 3' after weak. weak 3+3 running.
heartbeat: 2026-12-24T14:23:37Z weak 3+3 done (work/weak.md). running /root/scen/after.sh: A/B 'switch tab 3' 4+4 normal, then q3 (work/tabs3_test.dart: move/pin/side by side, 15 tabs) 3+3
heartbeat: 2026-12-24T14:35:06Z A/B switch tab 3 4+4 done: no regression (work/normal-ab3.md); q3 running; next: write prbody
heartbeat: 2026-12-24T14:39:21Z BODY.md + VERDICT.md drafted in work/; verified: small_screens test fails at 4bbfb5831, strip count test 15 vs 3 at ad435fbe2, the 8 guard tests pass on dev. q3 running; next: Q3.md then push prbody/btn-tabs2-fix
done: prbody/btn-tabs2-fix 6d6b29a (READY; branch perf/tab-switch-rebuilds-btn-tabs2 940b99432) 2026-12-24T15:10:21Z
