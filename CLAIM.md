claim fix-re8535
time: 2026-12-30T15:54:22Z
worker: 99-U7
instructions: WORKER.md + FIX.md + notes/pal30.md section re8535
---
2026-12-30T15:58:48Z progress
wip: wip/fix-re8535 096308fea
done so far: branch fix/alt-toc-lazy-semantics-5994b = upstream/dev 1276864e5 + cherry-pick of 4f3cf8fca..1ab625a9a (clean) + new test test/text_book/view/alt_toc_sidebar_far_heading_test.dart (697 roots, 0/3/40/200 children, deep target 692/181).
next: run that test on this head (must fail), then replace the list in tree mode by ScrollablePositionedList with a row per root (index jump, as the search mode of this panel already does), drop _jumpTowardEntry; then keyboard focus by model (part A).
