claim: fix-btn-click300e
started: 2026-12-24T21:59:36Z
worker: U10
what: btn-click300e per notes/btn-click300e.md (step 1 reason of lost double clicks, step 2 look-only first click, step 3 proof)
instructions: WORKER.md + notes/round24.md + notes/btn.md s0 + notes/btn-click300e.md
wip: wip/fix-btn-click300e (none yet)
progress 2026-12-24T22:05:17Z:
- env ready (probe setup, flutter 3.50.1 /opt/flutter, library v44 no index in ~/.cache/otzaria-real-library)
- plan: keep dev's recognizers (DoubleTap + InkWell tap = preview after the window, as today); add only an immediate selected LOOK at click-1 pointer-up (no own timer). Base = upstream/dev 6bd20bed1; 300d rebased locally as reference only.
- step 1 instrumentation: xdo300_test.dart scenario logs every pointer down/up dispatch (Timeline us) + event timeStamp + frames >30 ms -> /tmp/xdo/events.log (copied to xdo-<tag>.events)
- running: dev profile build (bash /root/w/xdo/build.sh /root/w/dev)
next: implement look-only change on perf/first-tap-look-btn-click300e, build, xdo runs weak dev/branch interleaved, classify losses (a/b/c)
progress 2026-12-24T22:12:18Z:
- dev build OK (/root/w/dev = upstream/dev 6bd20bed1 + probe files + instrumented xdo300_test.dart); smoke 6 clicks weak: 5/6, lost gap 60 = class b (down2 dispatched 14 ms after down1 though timestamps say 60: burst delivery -> DoubleTap's kDoubleTapMinTime is checked on dispatch time)
- building b300 (= 300d rebased on 6bd20bed1, d37f0abb7) with the same scenario
next: weak 100 clicks dev / b300 interleaved, classify with classify.py (to be pushed to wip/fix-btn-click300e click300e/)
progress 2026-12-24T22:24:03Z:
- branch perf/first-tap-look-btn-click300e @ f074f9ded pushed (2 commits on dev 6bd20bed1): dev recognizers unchanged; mouse primary click-up on a book grid card (not on link/info/menu, < slop, < long-press) sets _pressedBook -> the two cards repaint at once (_PressedLook filters rebuilds); preview still from InkWell tap after the window; reset on previewBook change / double tap. lib +98 net (to trim).
- tests: 4 new (group btn-click300e in library_search_result_links_test.dart): branch 4/4; dev 2 fail (look at once x2) / 2 pass (touch/Ctrl, drag/info)
- running: build of wt, then 3-way weak chain dev / branch / b300 (300d), 100 clicks each: /root/w/xdo/chain3.sh
next: classify losses per side (classify.py), normal profile, related suites, prbody
progress 2026-12-24T22:31:29Z:
- branch now @ 7b189ff5e (3rd commit: shorter _PressedLook, untouched line after linkPointer -> merge-tree with #8046 6a110a34d clean); lib net +87; test file 35/35 on it
- chain3 running (measured build = f074f9ded, same logic)
progress 2026-12-24T22:38:07Z:
- dev-weak1: 89/100 (b=6, ?=5; clicks 36-43 contaminated by my own test run 22:29:03-43, will add a clean dev launch at the end)
- finding: class b on dev = burst delivery (down2 dispatched 1-14 ms after up1 while timestamps say 60-157 ms) -> DoubleTap's 40 ms min-time countdown (a zoned Timer) has not fired -> new series. '?' = events in time; the scenario cannot tell 'not recognized' from 'tab opened after the 1.5 s check' -> next scenario should log the tab-open time (TabsBloc stream)
- branch related suite (59 files): 1240 pass / 1 skip / 0 fail; base suite to re-run after the chain (killed to keep the CPU quiet)
- click1_test.dart (real single mouse click: look_ms / preview_ms) ready in wip click300e/; run after chain: SCEN=integration_test/action_probe/click1_test.dart build.sh <wt>; run1.sh <wt> <tag> weak 20
progress 2026-12-24T23:02:09Z:
- weak round 1: dev 89/100 (contaminated), branch 95/100 (b1 c1 ?3), 300d 100/100. chain3 continues: br2, b300-2, dev2; then dev3 (clean), click1 single-click runs, normal pair, base suite
progress 2026-12-24T23:39:54Z:
- weak 2 launches/side done (wip click300e/SUMMARY-weak.txt): dev 184/200 b=6 ?=10; branch 192/200 b=1 (gap 262) c=2 ?=5; 300d 195/200 b=1 ?=4
- running: normal pair br-normal1, dev-normal1 (after.sh); then click1 single-click builds in /root/w/base (dev) + /root/w/wt2 (branch 7b189ff5e) with SCEN=integration_test/action_probe/click1_test.dart, base suite
next (for a takeover): 2 more weak launches per side (rule: 4), click1 weak+normal, prbody
done: prbody/btn-click300e-fix 112b7d0f9 (2026-12-25T00:31:15Z) — NOT READY / DROP: preview later than dev (normal median 376 vs 354 ms); branch perf/first-tap-look-btn-click300e @ 7b189ff5e kept, no PR
