claim: fix-p24-startup
time: 2026-12-24T04:49:42Z
worker: 99-U10
instructions: WORKER.md + notes/round24.md + notes/p24-startup.md
progress 2026-12-24T04:55:07Z: wip: wip/fix-p24-startup (not yet). Candidate 1: NavigationBloc ctor calls tabsRepository.loadTabs() (decode whole session JSON + OpenedTab.fromJson for every tab, never disposed) only for isNotEmpty; TabsBloc LoadTabs then does it again -> session restored twice per window start. next: count test + fix (window_scope_providers/navigation_bloc/tabs_bloc), measure with 15 tabs.
