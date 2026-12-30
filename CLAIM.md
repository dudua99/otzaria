claim fix-width8544 by worker 99-U9 (started 19:38Z)
instructions: FIX.md + notes/pal30.md new30d (width8544) + public issue #8544
wip: none yet (probe test only)
done so far:
- probe on dev a86a2b2a5: real CombinedView, 1200 lines of varied length, wheel 40/200/600 ticks, width 1000->600 animated over 15 frames, at rest and mid-scroll: top line kept (38/187/556 at rest; mid-scroll only residual smooth scroll)
next: same probe on tag 0.9.98.3+809 (needs Flutter 3.47.7); then real SplitedViewScreen pane toggle on dev; if dev fine -> ALREADY FIXED with commit
heartbeat: 2026-12-30T19:43:55Z
done: prbody/width8544-fix NOT READY (not reproduced on dev or tag; NEEDS REPORT) 2026-12-30T19:53:16Z
