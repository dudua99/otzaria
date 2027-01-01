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

progress 2027-01-01T13:37:07Z:
- env ready (apt, WPE 2.48.7 + bookworm sonames, library v44 sha ok at ~/.local/share/otzaria/books)
- running: flutter build linux --profile -t integration_test/mem77_test.dart (= wip/fix-perf30-mem mem30_test.dart unchanged)
next: flutter drive --profile -d linux --driver=test_driver/integration_test.dart --target=integration_test/mem77_test.dart --dart-define=MEM_OUT=/tmp/w/mem --dart-define=CYCLES=12 --dart-define=WAIT_MIN=2 under Xvfb; push logs to wip/fix-speed77

progress 2027-01-01T13:56:59Z:
wip: wip/fix-speed77 5fd565f44 (probe + run.sh)
- run on 0b92e019e: launch heap 174.2, 18 tabs 302.8, closed-all-but-one 195.5, after 2 min 200.8; cycles 1-5 heap 200.7 203.7 216.1 194.8 198.1 (flat); RSS native grows as in perf30-mem
next: finish 12 cycles, read CYCLEGROW, push logs to wip

done: prbody/speed77-fix cb178eb09 (2027-01-01T14:02:59Z) SCOUT DONE no change
