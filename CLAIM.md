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
