claim 7688r
2026-12-18T11:58:06Z worker 00-D: research per FIX.md + notes/7688.md ROUND R -> prbody/7688r-fix
wip: wip/fix-7688r (none yet)
instructions: FIX.md + notes/7688.md ROUND R
done so far: claimed
next: read notes/7688.md ROUND R
2026-12-18T12:00:31Z progress:
done so far:
- history: before da3a6580f (19.03, y-ploni) runner showed SW_MAXIMIZE; da3a6580f -> SW_SHOW, first run = 1280x720 at (10,10) scaled (top visible, bottom/right overflow); 89dfcd89c (9.6) -> setSize(1280,720)+center() => top negative when work area < 720/1280 logical (e.g. 1920x1080@150% work 1280x672 -> top -24).
- DPI: single monitor consistent (screen_retriever rcWork/monitorDPI, window_manager SetBounds * window DPR); mixed-DPI = pre-existing window_manager center() assumption.
- native runner cannot know first-run (saved bounds live in Dart Settings) -> Dart is the right place; setSize happens while hidden (main.dart applyRestoredBounds before show) -> no visible jump.
- twin: applyRestoredBounds off-screen branch setSize(saved)+center() has same defect, not covered by #7764.
next: install flutter 3.50.1 (/home/user/flutter), on branch fix/first-run-window-fits-work-area-7688 add twin test (fails at PR head 36882f4c5) + generalize clamp to both center() calls; run related tests branch vs base; write prbody/7688r-fix.
2026-12-18T12:12:53Z: wip: wip/fix-7688r 20552d4db (also pushed to fix/first-run-window-fits-work-area-7688). twin test a168aae93 fails at PR head 36882f4c5 (1600x900 vs 1092x582), passes after 20552d4db.
next: related suites -j 1 on branch / PR head / base, then prbody/7688r-fix.
2026-12-18T12:21:22Z done: prbody/7688r-fix 33da132 (branch fix/first-run-window-fits-work-area-7688 @ 20552d4db)
