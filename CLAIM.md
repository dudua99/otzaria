claim: 2027-01-01T08:17:32Z fix-speed64 by worker 00-F
item: speed64 perf per notes/jan01.md (swiping between tabs by touch, left open by speed58). Branch perf/swipe-0101
next: read notes/jan01.md speed64 + rules, speed58 result
progress 2027-01-01T08:28:55Z: base = PR #8678 head 35ffe1b87 (local branch perf/swipe-0101). Candidate from speed58: lib/tabs/reading_screen.dart _BackgroundTabMediaQuery AnimatedBuilder on the PageController rebuilds wrappers of EVERY kept-alive tab on every swipe frame (touch + desktop trackpad swipe).
plan: listener that calls setState only when a frozen tab comes within one page (same output), count test in test/tabs/reading_screen_background_resize_test.dart
running: probe test (counts per swipe frame, 3/10/40 tabs)
next: failing count test, fix, related tests test/tabs vs base, TABLE.tsv
