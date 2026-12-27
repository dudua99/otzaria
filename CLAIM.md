claim fix-load-links2
time: 2026-12-27T06:20:57Z
worker: 00-F
what: load-links2 perf (QUEUE row), read prbody/load-links-fix VERDICT + LOADS.tsv + notes/load27.md
instructions: QUEUE row load-links2 + notes/load27.md + notes/round24.md + FIX.md
heartbeat: 2026-12-27T06:24:27Z
done so far: probe env set up (perf/action-probe-btn setup script), v44 + index in ~/.cache/otzaria-real-library. Local instrumentation (never committed) in database_library_provider._getLinkRowsForBookRange logs every linksRange read with caller stack to /tmp/w/linkslog.txt; scenario integration_test/action_probe/ll2_test.dart opens Genesis via bookOpenCoordinatorOf(fromLibrary:true).
running: source /opt/otzaria-probe-env.sh; python3 tool/ci/prepare_native_build_dependencies.py --platform linux --arch x64 --mode profile; tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/ll2_test.dart --cpu normal --runs 1 --warm 1 --out /tmp/w/ap/n1.tsv
next: read linkslog: who reads 0-215 twice -> part (a)
heartbeat: 2026-12-27T06:44:35Z
done so far:
- (a) PROVEN in real app (Linux profile, v44, instrumentation log): opening Genesis -> _onUpdateVisibleIndecies (text_book_bloc.dart:2033) loads links 0-213 with targets=[] (878-954 ms) while opening commentators still load; then _onUpdateCommentators loads 0-211 with 3 targets (546-589 ms). Root: 00a36e8fd (#1130) guarded only _onLoadContent.
- branch perf/links-opening-single-read-load-links2 @ 254347e27 (test c397941c9 fails on dev [[], [c]]; fix: skip visible-index load while _openingCommentatorsReady pending)
running: real-app after run (/tmp/w/run3.log), related tests test/text_book + test/tzurat_hadaf branch (../ll2wt) and base (../base)
next: compare reads before/after, restored start not yet checked, part (b) analysis, BODY/VERDICT
heartbeat: 2026-12-27T07:17:56Z
done so far: branch perf/links-opening-single-read-load-links2 @ eeeb3d7e9 (3rd commit adapts 2 #6610 tests: their early load now comes from ToggleLeftPane). Before (dev, 5 launches): every fresh Genesis opening 2 reads (sum 1346-1790 ms, commentaries 1582-2268 ms after anchors); restored tab with saved commentator 1 read. After (3 launches) 1 read.
running: after 5 launches (/tmp/w/run5.log), suites test/text_book+tzurat_hadaf on ll2wt/base
next: summarize, (b) stays 'next' with numbers (Genesis 0-211: 15,464 unanchored references rows, 0 anchored), BODY/VERDICT
heartbeat: 2026-12-27T07:41:52Z
done so far: normal 5+5 launches done: fresh opening before 2 reads (sum median 1563 ms, commentaries done median 2145 ms after anchors) -> after 1 read (514 ms, 807 ms). logs in /tmp/w/wipdata (to be pushed in prbody). suites: base 4836/0/9 (+1 expected fail of new test), branch@254347e27 4835/2/9 -> the 2 #6610 tests adapted in eeeb3d7e9 (12/12 pass, also on dev). flutter analyze clean; format clean; ui_lint 0; merge-tree vs 46 open PRs: no new conflict.
running: weak 3+3 (/tmp/w/run6.log, run7.log)
final branch: perf/links-opening-single-read-load-links2 @ eeeb3d7e9 (perf/links-opening-once-load-links2 = accidental duplicate, same tree, could not delete)
next: BODY/VERDICT -> prbody/load-links2-fix
done: prbody/load-links2-fix ddb609fed (2026-12-27T08:02:04Z) READY (a) branch perf/links-opening-single-read-load-links2 @ eeeb3d7e9; (b) not done, next
