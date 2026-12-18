claim fix-7789 by worker 00-B
started: 2026-12-18T10:23:59Z
instructions: FIX.md + notes/7789.md (cloud-notes)
wip: wip/fix-7789 (none yet)
done so far: (nothing yet)
next: read notes/7789.md; set up flutter + library; measure open time 0.9.98.3 vs dev
heartbeat: 2026-12-18T10:28:28Z
done so far:
- book "דור המלקטים על יורה דעה" IS in official library v41 (book.id 8042, totalLines 118905)
- flutter 3.50.1 at ~/sdk/flutter (dev), 3.47.7 at ~/sdk/f3477/flutter (tag 0.9.98.3+809)
next: VM harness (flutter test) measuring TextBookBloc/repository open of book 8042 on tag vs dev, fresh and after 30 opens
heartbeat: 2026-12-18T10:34:16Z — running VM harness test/perf7789/open_7789_test.dart (source in prbody later) on dev worktree
heartbeat: 2026-12-18T10:37:09Z — dev harness done (range<60ms, full 0.7-1.0s, no growth after 30 opens); running tag
done: prbody/7789-fix 6cd7479c3de032e64342586e98d2bd47d04e0b8c (2026-12-18T10:39:54Z) — VERDICT NOT READY / NEEDS REPORT; no regression or leak in data path (tag vs dev identical)
