claim: 2027-01-01T22:19:28Z worker 00-B
item: speed93 (perf per notes/jan01.md section speed93 + round29 perf rules)
instructions: FIX.md + notes/jan01.md speed93 + notes/round29.md perf29 rules + notes/round24.md
next: read notes, older TABLE.tsv
2027-01-01T22:23:37Z progress: wip: wip/fix-speed93 2738c2f98 (measurement test patch + steps)
- widget test (real TantivyFullTextSearch, 20 results, facet pane): count tick with results = 586 builds (list rebuilt: footer reads totalResults); isCounting flip alone = 1115 (outer layout, needed for plugin actions _canShow); facet counts 235; done 935
- candidates need a separate builder / second comparison (11:10Z rule) -> likely NO CHANGE
- running: /tmp/w/run93.sh (integration probe in /home/user/meas2, real app v44: count ticks per real query)
next: read /tmp/w/out/s93.txt, write prbody/speed93-fix (TABLE.tsv, VERDICT no change or candidate)
done: prbody/speed93-fix 490cd5e (2027-01-01T22:37:23Z) NO CHANGE; engine finding: two-word count >= 60 s on v44
