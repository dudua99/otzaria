# How to reproduce the numbers
1. Two worktrees: base = upstream/dev cd5783445, after = perf/tab-switch-rebuilds-btn-tabs2 940b99432. In each:
   `git checkout origin/perf/action-probe-btn -- tool/perf_probe integration_test && git reset` (68c650bb3), then copy tabs_test.dart (and tabs3_test.dart)
   into integration_test/action_probe/.
2. Once: `tool/perf_probe/setup_linux_probe_env.sh` (after `apt-get update`), `python3 tool/ci/prepare_native_build_dependencies.py --platform linux --arch x64 --mode profile`,
   `tool/perf_probe/fetch_real_library.sh` (v44, no index needed).
3. measure.sh (normal 5+5 alternating, then weak 3+3), after.sh (A/B 'switch tab 3' 4+4, then tabs3 actions; stopped after 2+2).
4. Medians: `python3 summ.py raw/base-normal.tsv raw/wt-normal.tsv` (PER=20 rows per launch; SKIPA=1,2 SKIPB=1 = without the launches that overlapped
   the related-suite run), weak `PER=10`, ab3 `PER=5`, q3 `PER=15`.
5. Count tests: `flutter test test/navigation/title_bar_tab_switch_rebuild_test.dart test/navigation/small_screens/small_screens_chrome_navigation_test.dart`
   (on 4bbfb5831 the small-screens test fails; on ad435fbe2 the strip test gives 15 instead of 3).
