claim: fix-speed75
worker: 00-E
time: 2027-01-01T12:19:28Z
what: speed75 perf, scrolling a long book with commentaries open. Branch perf/scrollcomm-0101.
instructions: notes/jan01.md section speed75 (+ speed43/44/45 rules, 11:10Z) + notes/round29.md perf29 rules + FIX.md
wip: wip/fix-speed75 (not yet)
done so far: -
next: read rules
2027-01-01T12:33:12Z heartbeat
base: #8678 head 0b92e019e (not merged)
done so far:
- finding of speed37: commentary_list_base _applySearchState setState on empty counts -> empty-query request on every links change rebuilds the whole panel twice per scroll step
- branch perf/scrollcomm-0101 @ c035bc16b: test 69133ea9b (expects 0 panel rebuilds; dev 10 for 5 steps) + fix c035bc16b (1 line)
- widget test numbers: 5 steps all element rebuilds 10,835 -> 9,750 (-10%); 80 steps 171,635 -> 154,275, time 11.3 -> 10.4 s (-8%, 5 runs each)
next: test fails on base check, related tests branch vs base (test/text_book + test/book_common + importers), analyze, merge-tree, prbody with TABLE.tsv
done: prbody/speed75-fix cec13ef6e (READY below 20% bar; perf/scrollcomm-0101 @ c035bc16b) 2027-01-01T12:46:21Z
