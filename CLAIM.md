claim: 2027-01-01T08:17:32Z fix-speed64 by worker 00-F
item: speed64 perf per notes/jan01.md (swiping between tabs by touch, left open by speed58). Branch perf/swipe-0101
next: read notes/jan01.md speed64 + rules, speed58 result
progress 2027-01-01T08:28:55Z: base = PR #8678 head 35ffe1b87 (local branch perf/swipe-0101). Candidate from speed58: lib/tabs/reading_screen.dart _BackgroundTabMediaQuery AnimatedBuilder on the PageController rebuilds wrappers of EVERY kept-alive tab on every swipe frame (touch + desktop trackpad swipe).
plan: listener that calls setState only when a frozen tab comes within one page (same output), count test in test/tabs/reading_screen_background_resize_test.dart
running: probe test (counts per swipe frame, 3/10/40 tabs)
next: failing count test, fix, related tests test/tabs vs base, TABLE.tsv
progress 2027-01-01T08:41:56Z: wip: wip/fix-speed64 f58cc79b5 (2 commits on 35ffe1b87)
done so far:
- count test 6c68df3dc in test/tabs/reading_screen_background_resize_test.dart ('פריימים של החלקה', touch + desktop): fails on base (rebuilds in all 20 frames), passes on branch
- fix f58cc79b5: listener, setState only when a frozen tab enters view. per swipe frame base 35.75/112.75/442.75 (3/10/40 tabs) -> 3.3; 1000 frames 40 tabs 7.02s -> 5.85s (debug widget test)
running: test/tabs + importers branch vs base (/home/user/base @ 35ffe1b87)
next: analyze, ui_lint, merge-tree vs open PRs, TABLE.tsv, branch perf/swipe-0101, prbody/speed64-fix
done: prbody/speed64-fix 8fa3de5 (READY, perf/swipe-0101 @ f58cc79b5) 2027-01-01T08:47:52Z
