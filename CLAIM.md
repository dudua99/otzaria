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
heartbeat: 2026-12-27T09:23:10Z
finding: dirty roots on a font change = the outer BlocBuilder<SettingsBloc> of _buildReader (text_book_screen.dart:1035), 15 roots (14 hidden + visible) -> whole reader rebuilt
branch: perf/reader-font-buildwhen-load-hidden2 @ 80e32f292 (stacked on c73895501): test ffc5b8b59 (fails on base: Expected 0 Actual 1) + fix buildWhen skips fontSize-only changes
running: profile build of the branch; old bundle copied to /home/user/m/bundle-lh
next: 5 interleaved runs bundle-lh vs new (runall2.sh), related tests 41 files, merge-tree, prbody/load-hidden2-fix
heartbeat: 2026-12-27T09:48:41Z
measured (wip/fix-load-hidden2 r2/MEDIANS.txt): builds per font change 30,223 -> 21,758; frame 149.0/148.8 -> 118.4/114.0 ms normal; weak 154/170 -> 109/124
running: profile builds with visible-tab painted-font check (lhbase=c73895501, br=80e32f292); next: one run each, related tests 41 files both, merge-tree, prbody
done: prbody/load-hidden2-fix 0e7c27764 (READY; branch perf/reader-font-buildwhen-load-hidden2 @ 80e32f292; wip/fix-load-hidden2 86e1157) 2026-12-27T10:06:04Z 00-C
