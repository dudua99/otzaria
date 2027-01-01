claim: 2027-01-01T09:23:08Z worker 00-B
item: speed68 perf — idle work with ten open tabs and a second window
instructions: FIX.md + notes/jan01.md section speed68 + notes/round29.md perf29 rules
wip: wip/fix-speed68 (none yet)
next: read notes, measure idle frames/timers on dev
heartbeat: 2027-01-01T09:26:09Z
done so far:
- read prbody speed45/idle32/perf29-idle (all: nothing to remove at rest; measured 15 tabs one window, and two windows with one book each, never 10 tabs + 2nd window)
- static grep of Timer.periodic/Stream.periodic on dev 32216a1b2: no per-tab or per-window periodic timer found (cross_window_tab_drag only during a drag)
- env setup (/work/setup.sh: flutter 3.50.1, WPE, lib v44) running; scripts from wip/fix-speed45 (measure/)
next: profile build of dev (plain + Zone counters), scenario: window1 = 10 tabs (books with commentators, daf, PDF, search, calendar), window2 = 2 books; launch 90 s, idle 600 s, hidden 180 s, one core
heartbeat: 2027-01-01T09:32:18Z
- wip: wip/fix-speed68 56c3de8 (scripts, NOTES.md)
- dev profile bundle built (/work/dev); running: plain-ten (launch 90, idle 600, hidden 180, core 3) + instrumented build
next: instr-ten run with Zone counters; compare with idle32 two-windows and perf29-idle 15 tabs
heartbeat: 2027-01-01T09:43:11Z
- both windows open in the run (titles "בראשית (10)", "במדבר (2)"); running: plain-ten on :99 core 3, instr-ten (Zone counters) on :98 core 2; results to /work/res, will be pushed to wip
next: read idle/hidden phases + counters, decide what (if anything) nobody needs
heartbeat: 2027-01-01T09:56:06Z
- plain-ten (dev 32216a1b2, 10 tabs + 2nd window): idle 600 s = 1.38 s CPU (0.23%), raster 1.07, UI 0.25; hidden 180 s = 0.05 s; same as perf29-idle (1.44 s)
- strace 90 s idle: no file write (only event-loop pipe/eventfd)
- running: instr-ten on :99 core 3 (ends ~10:10Z)
next: counters -> TABLE.tsv, BODY/VERDICT
wip: wip/fix-speed68 b8a3886
done: prbody/speed68-fix 6bd1442 (no change: idle with 10 tabs + 2nd window has nothing to remove)
