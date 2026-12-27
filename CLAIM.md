claim: fix-load-pageshape
time: 2026-12-27T14:52:52Z
worker: 00-F
plan: measure page-shape view loads (open, page turn, commentary change, font change, back to regular, 2 tabs one hidden); fix best 1-2 over threshold
instructions: FIX.md + notes/round24.md + notes/load27.md + QUEUE row load-pageshape
wip: wip/fix-load-pageshape (not yet)
next: read notes/load27.md, btn-* VERDICTs of page-shape area
heartbeat: 2026-12-27T14:57:50Z
done so far:
- read load27.md, round24.md, prbody/btn-comm2-fix (column change E1-E3, D), 8176/re8253b/re8253c (opening = covered, do NOT redo)
- env: flutter 3.50.1 /opt/flutter, v44 db at /root/.local/share/otzaria/books/seforim.db (indexes ok), action probe harness from origin/perf/action-probe-btn copied untracked
- scope left for this unit: page turn/scroll sync of panes, font change, back to regular view, two page-shape tabs one hidden, reads for commentaries not shown
next: setup_linux_probe_env.sh running, then build profile probe with page-shape scenario
heartbeat: 2026-12-27T14:59:27Z
- env ready (setup_linux_probe_env.sh OK, v44 in ~/.cache/otzaria-real-library). scenario integration_test/action_probe/pageshape_test.dart (local) + local DbReadWorker.request counter (zzProbeCount, never commit)
- running: first profile build of the probe (~20 min): tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/pageshape_test.dart --cpu normal --data real --runs 1 --warm 2 --count-builds --out /root/ap/n1.tsv
next: read results, pick candidates (pane BlocBuilder<SettingsBloc> on font change, bloc listener per pane on scroll, hidden tab)
heartbeat: 2026-12-27T15:14:37Z (loop)
progress 2026-12-27T15:21:35Z:
- normal run /root/ap/n2.tsv: builds per action: ps scroll 2450, ps font 4724, ps to side 8168, ps back to columns 12596 (+25 worker reads), ps2 scroll 2431, ps2 font 4792 (hidden 2nd page-shape tab adds ~0-70 builds)
- finding L1: every links-window refresh in page shape with default config (no stored config, nothing replaced) runs DefaultCommentators._fetchDefaults (3 SQL via worker: findBook + default_commentator + default_targum) BEFORE the cache key check, text_book_bloc.dart:2190 (_resolvePageShapeTargetBookTitlesForLinks); 3-4x per 500px scroll; SQL <1 ms each -> cheap
- finding F: main font change rebuilds the whole page incl. commentary panes (page builder shouldRebuildIgnoringSelection, page_shape_screen.dart:1998)
next: weak run /root/ap/w1.tsv running; then per-viewer line build counter to split main vs commentary
heartbeat: 2026-12-27T15:29:39Z (loop)
heartbeat: 2026-12-27T15:44:41Z (loop)
progress 2026-12-27T15:53:37Z:
- MAIN FINDING (P1): switching an open book side->columns ("ps back to columns") reads the main links window TWICE: bloc load at +68 ms (view switch) and a forced RefreshLinksForCurrentWindow('page-shape configuration loaded') at +822 ms with identical targets (default config); the panes' book lookups queue behind it in the read worker (_ranges slot) -> commentary text ready ~1.9 s instead of ~0.9 s (normal). Fix = drop force:true in TextBookBloc._onRefreshLinksForCurrentWindow (only sender = page_shape_screen; every reason changes targets -> signature check reloads). Test 'רענון מאולץ ממתין אינו נבלם במטמון לאחר כשל' (links_load_coalescing_test) relies on the redundant 2nd call -> adapt to failFirst variant.
- normal content median 1394 -> 1236 ms; weak w1 4203 (8 samples) vs after run1 ~2.8 s / run2 ~9 s (main links read itself 1-4.5 s on weak, page cache under 4G cgroup) -> more weak runs running (/root/ap/w2b.tsv)
- P2 (next, not done): screen _loadDefaults (cfg) duplicates the bloc's defaults query and waits behind the main links read (cfg start->resolved 540 ms normal, 4.1 s weak)
next: failing test, commits on perf/page-shape-single-links-load-pageshape, before/after weak runs
heartbeat: 2026-12-27T15:59:43Z (loop)
progress 2026-12-27T16:06:05Z:
- wip: wip/fix-load-pageshape 094aaa45b (folder load-pageshape/: pageshape_test.dart scenario for integration_test/action_probe (needs origin/perf/action-probe-btn harness), instrumentation.patch (local counters, never commit), TSVs, log extracts)
- branch perf/page-shape-single-links-load-pageshape @ 38a789ddb: ad7e92605 test (fails on dev: 2 calls), 38a789ddb fix (drop force:true), lib -4 lines
- weak after (w2b, 3 launches x4): median 2908 ms vs before w1 4203; one launch in w2 was 8-9 s (main links read 4.5 s itself)
next: weak BEFORE with more launches (rebuild without the bloc change), related test suites branch vs base, merge-tree vs open PRs, prbody
heartbeat: 2026-12-27T16:14:45Z (loop)
heartbeat: 2026-12-27T16:29:47Z (loop)
progress 2026-12-27T16:42:13Z:
- FINAL branch perf/page-shape-config-links-load-pageshape @ edcb6d546 (d8d3ff788 test, edcb6d546 fix: RefreshLinksForCurrentWindow.force (default true); only 'page-shape configuration loaded' sends force:false). Older perf/page-shape-single-links-load-pageshape (drop force everywhere) is ABANDONED: breaks heading_section_selection_test.
- BODY/VERDICT/LOADS drafts in container /root/out (will push prbody/load-pageshape-fix)
- running: flutter test test/text_book -j 2 on branch (/root/base) and dev (/root/dev0); then probe of the final branch normal+weak 'ps back to columns'
next: fill test counts + branch numbers, push prbody/load-pageshape-fix, done line
heartbeat: 2026-12-27T16:44:49Z (loop)
heartbeat: 2026-12-27T16:59:51Z (loop)
done: prbody/load-pageshape-fix 01ec3f0 (branch perf/page-shape-config-links-load-pageshape @ edcb6d546) 2026-12-27T17:09:40Z
