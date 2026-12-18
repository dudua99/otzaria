claim fix-7777 — worker 00-C
2026-12-18T10:03:59Z claimed: research 7777 per notes/7777.md (measure 0.9.98.3 vs upstream/dev on long-line book; bisect+fix only if regression proven) -> prbody/7777-fix
instructions: WORKER.md + FIX.md + notes/7777.md + notes/linuxshots/SHOTS.md
wip: wip/fix-7777 (not yet)
done so far: claimed
next: Linux build env per SHOTS.md, measurement harness
2026-12-18T10:06:28Z progress:
done so far: env setup running (apt, WPE SDK + lunar libs + libjpeg62, Flutter 3.50.1 at /opt/flutter, Flutter 3.47.7 at /opt/f347 for tag 0.9.98.3+809 = f6921637a, library v41 download). Harness: local integration test perf_7777_test.dart (opens משכנות יעקב / שבת with and without globalResult searchText, FrameTiming stats for open+scroll) — same file builds on tag and dev; will be saved in prbody.
facts: reporter build 37b9a7e8e4ee; tag 0.9.98.3+809 pubspec version is also 0.9.98+99803; tag needs Flutter 3.47.7, readableDbSchemaVersion 7 (dev 8) -> v41 schema7 used for both.
next: flutter drive --profile -d linux on tag and on upstream/dev, compare; bisect only if dev clearly slower
heartbeat: 2026-12-18T10:28:21Z (loop)
heartbeat: 2026-12-18T10:43:26Z (loop)
2026-12-18T10:51:33Z progress:
done so far: env ready (/home/user/work: Xvfb :99, WPE, lib v41 + index v41). dev 1ac6201a7 profile runs OK (flutter drive --profile -d linux, driver test_driver/perf_driver.dart = integrationDriver()). Harness fixed: scrolling via tab.lines.offsetController.animateScroll (wheel events did not move the reader), no forced pumps. Observation to verify on old: dev produces ~10 frames/s while idle in the reader (raster ~100ms each, software GL).
running: old tag build+measure (Flutter 3.47.7) -> /home/user/work/out/old1.log
next: compare old1 vs dev (rerun dev reps 3 after old), check idle-frame source; bisect only if regression is clear
heartbeat: 2026-12-18T10:58:31Z (loop)
heartbeat: 2026-12-18T11:13:36Z (loop)
2026-12-18T11:25:54Z progress:
wip: wip/fix-7777 6a5da56 (harness perf_7777_test.dart + driver + scripts + logs)
done so far: Linux profile, Impeller/llvmpipe, lib v41, 1280x800. median of 3: old 0.9.98.3 (F3.47.7) raster/frame ~83ms scroll 7.6s; pre=bb9980872 (2.12, F3.47.9) ~75ms 7.0s; dev 1ac6201a7 (F3.50.1) ~101ms 9.1s; open load/paint +~50ms on dev. Stock-engine para probe: 40k-char highlighted paragraph ~27ms (no style blow-up). Leads for report: engine verdict (official build ships palmoni5/flutter skia-style patch #5906), reader font (Mekorot 1.4.1 slow GPOS, fixed 1.4.2 #6984 9.12 after reporter commit 37b9a7e8e 8.12).
running: cb75f8faa (first commit after 3.50.1 bump) measure -> out/bump.log; Mekorot 1.4.1 vs 1.4.2 para probe next
next: write prbody/7777-fix (expected NOT READY + NEEDS REPORT unless bump split shows app regression)
heartbeat: 2026-12-18T11:28:39Z (loop)
2026-12-18T11:36:14Z done: prbody/7777-fix 2e3a616aa345aaf88d5750fe54472353c160f71b (NOT READY + NEEDS REPORT: Mekorot 1.4.1 font / engine verdict; no app-code regression found)
