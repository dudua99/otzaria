claim: fix-speed77
time: 2027-01-01T13:23:22Z
worker: 00-B
what: speed77 perf (memory that stays after tabs are closed), per notes/jan01.md speed77 + speed43-45 rules + 11:10Z, round29 perf rules, FIX.md
instructions: FIX.md + notes/jan01.md (speed77, speed43-45, 11:10Z) + notes/round29.md perf29

progress 2027-01-01T13:29:25Z:
instructions: FIX.md + notes/jan01.md (speed77, speed43-45 rules, 11:10Z) + notes/round29.md perf29
base: pr-8678 head 0b92e019e (Flutter 3.50.1)
done so far:
- read prbody/perf30-mem-fix + pdfmem30: no Dart leak on bcaafd11b; closed-tab list/history capped
- code audit of tab close since bcaafd11b: _tabViewCache pruned, _ClosedTabEntry capped 10 with dispose, jump list removes window, ReaderLocationTracker disconnects, Link._loadedLines capped 400
next: build linux profile + library v44, rerun wip/fix-perf30-mem mem30_test.dart (full, CYCLES=20) on 0b92e019e, compare class retention vs bcaafd11b
