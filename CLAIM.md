claim: fix-pad8413
worker: U10
start: 2026-12-29T21:56:41Z
instructions: FIX.md + notes/new29d.md section pad8413
heartbeat: 2026-12-29T22:00:24Z
branch: fix/pdf-touchpad-scroll-8413 (local, from upstream/dev bcaafd11b)
done so far:
- suspects: app 9a71d359d+5439acd26 (13.12, #6985 sparse fling), pdfrx pin 3.2.0 fork -> 3.6.0 (11.12) -> 3.8.1 fork b6f5330 (22.12)
next: replay pan-zoom streams through recognizer+fling at 10.12 / 25.12 / dev
heartbeat: 2026-12-29T22:08:57Z
done so far:
- replay (recognizer+axis lock+fling) at 10.12 2e78cbd90 / 25.12 f742cba60 / dev bcaafd11b: 25.12 == dev; sparse 1-2 update strokes now fling (12px nudge -> +80px), 10.12 no fling. pdfrx scroll path (_onWheelDelta, physics delegate) unchanged 3.2->3.8.1.
- suspect 2: next PanZoomStart during fling -> onInterrupt -> physics stop() drops the eased remainder of the stroke's own last pan update (sparse update = 60-128px)
next: measure with the real pdfrx physics, then failing test + fix
done: prbody/pad8413-fix c27a02a (NOT READY: maintainer decision #6985 sparse fling + reporter info; wip/fix-pad8413 ef1ac7783)
