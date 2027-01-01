claim: fix-speed84
time: 2027-01-01T18:36:32Z
worker: 00-C
what: speed84 (notes/jan01.md): calendar and other tools, opening and moving; rules of speed81 (only work that goes away, no new state)
instructions: notes/jan01.md speed84/speed81/speed43 + notes/round29.md perf29 rules
heartbeat: 2027-01-01T18:40:08Z
done so far:
- calendar probe (test/tools/calendar/widgets/speed84_probe_test.dart, not for PR) on dev 8bd2d6a12: select day = 1,849 rebuilt elements: times panel 1,102, top bar 367, events panel 234, day cells 37. Next month 4,073 (cells 2,191 needed).
- closed side pane (and the hidden IndexedStack tab) still rebuilds ~1,183 elements per day move: kept in tree on purpose (AdaptiveSidePane, state kept); avoiding it needs cached widget = new state -> not allowed (11:10Z rule).
next: tikkun korim / shamor zachor moving; then TABLE.tsv + prbody/speed84-fix.
done: prbody/speed84-fix 1c39a90aadd365f5540ba7db60d15ae3c3a5afae (NO CHANGE, table)
