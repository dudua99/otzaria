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
