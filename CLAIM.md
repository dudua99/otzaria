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
