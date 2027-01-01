claim: fix-full7881
worker: 00-A
what: full7881 bug per notes/jan01.md section full7881 (issue #7881 distortion after leaving full screen)
instructions: WORKER.md + FIX.md + notes/jan01.md full7881
wip: wip/fix-full7881 b794f4f (probe app + workflow)
done so far:
- read prbody/rerepro0101-fix + tmp/rr7881-out-*: surface grows ~ (16,9) px per round = window minus client size
- hypothesis: engine FlutterWindowsView::OnWindowSizeChanged keeps a stale resize_target when the child goes back to the surface's size (SurfaceWillUpdate false); window_manager leave sequence resizes the child F -> F+1 -> F (ForceChildRefresh) -> whole window (is_frameless_ still true during SetWindowPos) -> client
- run 53136086927 on tmp/f7881-run1 (7 variants: dev, pre10, noforce, order, ordernoforce, dev-normaltitle, dev-anim), results -> tmp/f7881-out-53136086927-<variant>
- run 53136446541 (plain template, fast frames): NO distortion in all 7 variants; child sizes on leave 1025x768 -> 1024x768 -> 1000x700 -> 984x691; runner GPU = Microsoft Hyper-V Video (no GPU)
- matching upstream issue: flutter/flutter#194679 (open, stale resize target fulfilled by a late frame)
- run 53137481320 on tmp/f7881-run3: frames wider than 1010 px made slow (HEAVY=600/3000), quick leave 100 ms; variants dev/pre10/noforce/ordernoforce
- run 53137481320 (template, slow wide frames 600/3000 blurred circles, quick leave 100 ms): NO distortion in dev/pre10/noforce/ordernoforce
- run 53138062486: renderer = ANGLE on WARP (d3d10warp.dll loaded; GPU Microsoft Hyper-V Video). template as a real app (release, debug, debug+heavy): NO distortion. template under `flutter test` (the rerepro0101 test as is): distortion 12 px per round, IDENTICAL numbers for dev, noforce and ordernoforce -> the rerepro0101 reproduction is an artefact of the flutter test binding, not of window_manager / engine surface
- run 53138634518 on tmp/f7881-run5 (= upstream/dev b06af8482 + lib/main_probe.dart): the same probe with the Otzaria runner and plugins, release, plain and heavy
next: none (done)
old-next: read sizes.log + log.txt of each variant, decide where the fix belongs
heartbeat: 2027-01-01T12:30:27Z
done: prbody/full7881-fix fb9636c (NOT READY: not reproduced in a real app; rerepro0101 distortion comes from flutter test)
