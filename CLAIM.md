claim: fix-load-hidden2 by worker 00-C at 2026-12-27T09:07:41Z
item: load-hidden2 perf (QUEUE row 2): inner BlocBuilder<SettingsBloc> without buildWhen in background tabs + library page rebuilt on font change; best 1-2
instructions: WORKER.md + FIX.md + notes/load27.md + notes/round24.md + notes/btn.md section 0
base: perf/hidden-tab-font-load-hidden @ c73895501 (QA READY prbody/load-hidden-qa)
wip: wip/fix-load-hidden2 (none yet)
next: list readers of settings inside the inner BlocBuilders (text_book_screen + combined/library page)
heartbeat: 2026-12-27T09:11:54Z
wip: wip/fix-load-hidden2 1648086
running: debug probe HT_DIRTY=1 on br to attribute dirty roots of font-size-up
next: pick 1-2 builders, audit readers, test that counts, measure
