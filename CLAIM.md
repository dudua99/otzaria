claim: fix-p24-startup
time: 2026-12-24T04:49:42Z
worker: 99-U10
instructions: WORKER.md + notes/round24.md + notes/p24-startup.md
progress 2026-12-24T04:55:07Z: wip: wip/fix-p24-startup (not yet). Candidate 1: NavigationBloc ctor calls tabsRepository.loadTabs() (decode whole session JSON + OpenedTab.fromJson for every tab, never disposed) only for isNotEmpty; TabsBloc LoadTabs then does it again -> session restored twice per window start. next: count test + fix (window_scope_providers/navigation_bloc/tabs_bloc), measure with 15 tabs.
progress 2026-12-24T05:06:11Z: wip: wip/fix-p24-startup 20c1726b7 (failing test test/app_scope/window_start_session_reads_test.dart: loadOpened 2 vs 1). Fix written locally (NavigationBloc(hasSavedTabs:), TabsBloc.loadSavedTabs + LoadTabs([restored])); analyze clean; running affected suites. next: commit fix, timing numbers, scout other candidates, prbody.
done: prbody/p24-startup-fix a7d9b8d (2026-12-24T05:12:22Z) READY, branch perf/window-session-once-p24-startup 7b32c45d2
correction: prbody head is c948ac6
