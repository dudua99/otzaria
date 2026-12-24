claim: fix-p24-screens
worker: 99-U1 (session 06:56Z)
started: 2026-12-24T06:56:55Z
instructions: WORKER.md + notes/round24.md + notes/p24-screens.md
wip: none yet
next: read notes, scout
heartbeat 2026-12-24T07:00:57Z: scouting (calendar cubit already caches events per day; settings search caches normalized texts; tools launcher not mounted when closed; workspaces grid is lazy). next: workspace switch path (workspace_bloc/repository), personal notes/history data loading
heartbeat 2026-12-24T07:15:46Z: baseline harness numbers (test/perf/design_system_hot_paths_perf_test.dart): settings_open 1429 builds, settings_switch_4_tabs 5332 (settings_screen.dart is in perf-avoid #8046). Running local calendar probe (open / next month x4 / next day x4) — local uncommitted test/zz_local/calendar_probe_test.dart. env: needs apt libgtk-3-dev for super_native_extensions native build.
progress 2026-12-24T07:31:19Z: CANDIDATE calendar month grid. Local probe (test/zz_local, uncommitted; CalendarWidget 1400x900 real CalendarCubit with fakes, debugOnRebuildDirtyWidget): open 5423 builds (cells 3705 = 42 cells built 3x), next month x4 15568, next day x4 10014 (cells 3092: all 42 cells rebuild on every day select). Plan: CalendarMainPanel own BlocBuilder (buildWhen skips emissions that change only selection/dailyTimes/current* within same grid key), instance kept in calendar_screen State; per-cell BlocSelector for isSelected. next: failing count test + implement on perf/screens-p24-screens.
done: prbody/p24-screens-fix 87c70d0 (READY; branch perf/calendar-select-p24-screens @ 5eea0cedf)
