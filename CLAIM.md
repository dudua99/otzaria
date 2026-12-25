claim: fix-re8119
worker: 00-W2
time: 2026-12-25T07:46:04Z
instructions: FIX.md + notes/re8119.md (redo closed PR #8119, issue #8037)
wip: wip/fix-re8119 (not yet)
done so far:
- read notes, old diff, package API (positioned_sliver_list 0.2.5)
- plan: measure real movement as pixels - (estimateOffsetToReveal(refIdx,0)+refOff) of the reference item recorded at the previous update; estimate corrections above the ref shift both -> 0 movement. keep thumb TOP (not ratio) when no movement; reset on ScrollPosition change.
next: port old tests + write tests for Y-PLONI's 3 problems (top kept when thumb height changes, list swap same controller, track click + +1000 correction same frame)
