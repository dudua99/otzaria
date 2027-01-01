claim: 2027-01-01T21:42:45Z worker 00-C
item: speed91 perf
instructions: notes/round29.md perf29 rules + notes/jan01.md speed91 (+ round24 perf rules)
next: survey lifecycle/focus listeners
2027-01-01T21:48:25Z wip: wip/fix-speed91 6b29df7c5
done so far: survey of all didChangeAppLifecycleState/window focus listeners; only PdfBookScreen rebuilds a screen (setState on every lifecycle change: 2 full screen builds, ~1,450 widgets per alt-tab per PDF tab, also background tabs). Count test committed (fails on dev: screen=10 for 5 alt-tabs).
next: fix = remove setState from didChangeAppLifecycleState, rebuild only via AppLifecycleListener onShow/onHide; then tests vs base, prbody + TABLE.tsv
