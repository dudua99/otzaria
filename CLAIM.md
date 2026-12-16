claim 7577s — worker 00-B
2026-12-16T20:23:27Z claimed: real-app shots of the whole calendar events panel (notes/7577s.md) -> qa-shots/7558-panel + prbody/7577s-shots
instructions: notes/7577s.md + notes/linuxshots/SHOTS.md
next: set up Linux build env (Flutter, deps, library v41), adapt the 7558 shots test
2026-12-16T20:29:50Z progress: env ready (Flutter 3.50.1, WPE SDK + lunar libs, library v41). BEFORE = PR base 6693398b7, AFTER = ccdf63b6b. Test: shots_7577s_test.dart (local; will be in REPORT). Running first Linux build+run (long, ~20-40 min): flutter test integration_test/shots_7577s_test.dart -d linux with GDK_SCALE=2.
next: run AFTER, crop pane rect+24px from rect_*.txt, side-by-side labelled, outline shot; push qa-shots/7558-panel + prbody/7577s-shots
heartbeat: 2026-12-16T20:44:53Z (loop)
2026-12-16T20:48:09Z done: prbody/7577s-shots 1cbd2a8e141ee0a506f177d57431744afc1641f0 (shots qa-shots/7558-panel bc839e4b131fe9b1c5b2ca214e23a1693e2695c0)
