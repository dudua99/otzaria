claim: fix-re8304
time: 2026-12-27T01:55:06Z
worker: 00-W7 (one-shot)
what: 4th round of #8037 (scrollbar thumb), per QUEUE row re8304
instructions: FIX.md + notes/re8304.md + QUEUE row re8304
wip: wip/fix-re8304 (not yet)
done so far: claimed
next: setup flutter, fetch closed PR #8304 head, reproduce the 3 review problems as failing tests

heartbeat: 2026-12-27T02:02:30Z
done so far:
- read pr-8304 (closed) code + review; package positioned_sliver_list 0.2.5 (= Otzaria/positioned_sliver_list 21eac68) has NO public signal for a landed jumpToIndex: it lands via scrollOffsetCorrection, same as estimate corrections.
- design: library exposes a counter of layouts that landed a requested target; scrollbar: scroll deltas move thumb at ScrollUpdateNotification, metrics notification only checks the counter (no per-child work); unreported pixel change without landing = correction -> keep thumb top.
next: library patch + tests in ~/psl, app patch + failing tests with a LOCAL dependency_override (never committed); verdict NOT READY / NEEDS LIBRARY MERGE
