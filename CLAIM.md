claim: fix-lindestroy
time: 2027-01-01T16:53:20Z
worker: 00-A
what: lindestroy cleanup, notes/jan01.md section lindestroy + FIX.md
instructions: WORKER.md + FIX.md + notes/jan01.md section lindestroy
done so far:
- #8578 (Flutter 3.50.4) does not touch lib/core/windowing/multiview/multiview_flag.dart (git diff --name-only)
- branch fix/linux-window-destroy-0101 from upstream/dev b4e720777 (local)
next: Flutter 3.50.1 + Linux build env (SHOTS.md), check flutter 71876e623 in 3.50.1, remove deferral, profile build, 50x open/close extra windows with PDF + plugin
heartbeat: 2027-01-01T16:54:12Z
wip: wip/fix-lindestroy 5cd4619a7 (commit1 41c191683 tests, commit2 lib removal; branch from upstream/dev b4e720777)
done so far:
- flutter 71876e6231d (fix of flutter#192873) IS an ancestor of Flutter 3.50.1 (ae9b586f34a)
- removed _defersDestroy/onRetire/isRetiring/_destroyAfterFrames + ViewWindowNative.hide (only user); analyze + format clean
- local probe (not committed): test_driver/lindestroy_probe.dart + _test.dart (copy in /tmp/probe; 50 cycles, window with PDF tab + plugin tab, modes: settle/first-frame/mid-render close)
next: flutter build linux --profile -t test_driver/lindestroy_probe.dart, touch bundle/portable.marker, flutter drive --profile on Xvfb, 50 cycles; then unit tests branch vs base, merge-tree vs open PRs, prbody
running: profile build (log /tmp/build.log) 2027-01-01T17:03:21Z
heartbeat: 2027-01-01T17:18:24Z (loop)
findings 2027-01-01T17:21:24Z:
- unit tests related (27 files): base 513 pass; branch 510 pass (= minus the 3 removed deferral tests)
- merge-tree vs 64 open PRs: no new conflict; #8707 touches view_window_native/opener but merges clean, no PR adds a caller of the removed symbols
- real app probe on Xvfb+llvmpipe (OpenGL, Impeller; software renderer impossible: Impeller FATAL): branch crashed at cycle 1 (plugin tab, close at first frame); DEV ALSO crashes at cycle 3 (plugin tab: 'Unable to find texture' x10, then 'g_mutex_clear() called on uninitialised or locked mutex'). Every window logs 'unable to make OpenGL context current'. => env cannot certify 50x with plugin.
next: PDF-only variant (PROBE_PLUGIN=0) 50x on both builds (rebuilding /tmp/build2.log, /tmp/build2_base.log), then several plugin runs each for crash statistics
heartbeat: 2027-01-01T17:33:27Z (loop)
done: prbody/lindestroy-fix d0ea7ad (NOT READY: deferral still needed on 3.50.1; branch crashes 4/4 at first-frame close, dev 50/50 x2; separate dev crash with plugin tab) 2027-01-01T17:33:28Z
