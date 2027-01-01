claim: fix-full7881
worker: 00-A
what: full7881 bug per notes/jan01.md section full7881 (issue #7881 distortion after leaving full screen)
instructions: WORKER.md + FIX.md + notes/jan01.md full7881
wip: wip/fix-full7881 1cb8ff0 (probe: plain Flutter template app + window_manager fork variants, workflow .github/workflows/tmp_f7881.yml)
done so far:
- read prbody/rerepro0101-fix + tmp/rr7881-out-*: surface grows ~ (16,9) px per round = window minus client size
- hypothesis: engine FlutterWindowsView::OnWindowSizeChanged keeps a stale resize_target when the child goes back to the surface's size (SurfaceWillUpdate false); window_manager leave sequence resizes the child F -> F+1 -> F (ForceChildRefresh) -> whole window (is_frameless_ still true during SetWindowPos) -> client
- run 53136086927 on tmp/f7881-run1 (7 variants: dev, pre10, noforce, order, ordernoforce, dev-normaltitle, dev-anim), results -> tmp/f7881-out-53136086927-<variant>
next: read sizes.log + log.txt of each variant, decide where the fix belongs
heartbeat: 2027-01-01T12:07:03Z
