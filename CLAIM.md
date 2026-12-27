claim: 2026-12-27T14:52:43Z worker 00-W4
task: load-hidden3 perf (QUEUE row): rebuild load-hidden + load-hidden2/load-font on top of PR #8320 branch, measure, tests
instructions: WORKER.md + FIX.md + notes/round24.md + notes/load27.md + prbody/load-font-fix
wip: wip/fix-load-hidden3 b65417696
done so far:
- 5 commits of perf/reader-font-buildwhen-load-hidden2 (b2087eb08 c73895501 ffc5b8b59 80e32f292 62b8b87cc) cherry-picked on #8320 head 636ab8ad8. Conflict only in didChangeDependencies TickerMode listener: merged into #8320's _tickerModeNotifier + one _onTickerModeChanged (font first, then #8320 focus)
heartbeat: 2026-12-27T14:53:50Z
- analyze/format clean; text_book_hidden_tab_settings_test: branch 4/4 pass, base 636ab8ad8 3 fail (Expected 0 Actual 1)
- running: /root/runtests.sh over 194 related test files (importers of text_book_screen/reading_screen/reader_build_policy/per_book_display_settings + test/text_book/view + test/tabs + test/text_book/bloc), branch then base
- env: setup_linux_probe_env.sh + fetch_real_library.sh from perf/action-probe-btn; probe tools from wip/fix-load-font load-font-data
heartbeat: 2026-12-27T15:03:16Z
- merge-tree of branch vs open PRs touching text_book_screen.dart (8156 8157 8306 8307 8309 8318 8320 8335 8337 3036 7528): clean; 6220 = same 6 conflicts as vs dev
- PDFs for the probe: generated (/root/tools/mkpdf.py, 120 + 80 pages), not the earlier gemara files -> absolute numbers not comparable to load-font, only dev vs branch here
- building bundles: /root/tools/build.sh /root/bdev (636ab8ad8) and /root/bh3 (branch) -> build/linux/x64/profile/bundle
heartbeat: 2026-12-27T15:06:13Z
- tests branch: 2595 passed / 0 failed (194 files, log on wip/fix-load-hidden3 load-hidden3-data/tests_branch.log); base 636ab8ad8 running
- bundles built: /home/user/m/bundle-dev (636ab8ad8), /home/user/m/bundle-hh (branch). sanity dev run: font-size-up builds 37,260 = same as load-font dev
next: after base tests: /home/user/m/runall.sh (5x alternating dev/hh + weak, ~25 min), then python3 /home/user/m/med.py; then prbody/load-hidden3-fix
heartbeat: 2026-12-27T15:19:07Z
heartbeat: 2026-12-27T15:34:10Z (loop)
heartbeat: 2026-12-27T15:49:13Z (loop)
