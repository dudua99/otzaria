claim: 2026-12-27T14:52:43Z worker 00-W4
task: load-hidden3 perf (QUEUE row): rebuild load-hidden + load-hidden2/load-font on top of PR #8320 branch, measure, tests
instructions: WORKER.md + FIX.md + notes/round24.md + notes/load27.md + prbody/load-font-fix
next: setup
wip: wip/fix-load-hidden3 b65417696
done so far:
- 5 commits of perf/reader-font-buildwhen-load-hidden2 (b2087eb08 c73895501 ffc5b8b59 80e32f292 62b8b87cc) cherry-picked on #8320 head 636ab8ad8. Conflict only in didChangeDependencies TickerMode listener: merged into #8320's _tickerModeNotifier + one _onTickerModeChanged (font first, then #8320 focus)
next: flutter 3.50.1 at /root/flutter; analyze; tests of reader + hidden tabs (branch vs 636ab8ad8); real-app measure with hidden_tabs_probe (wip/fix-load-font load-font-data)
heartbeat: 2026-12-27T14:53:50Z
