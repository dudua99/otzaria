claim: 2026-12-18T08:17:59Z worker 00-C
will do: 7665r2 round 2 fix per FIX.md + notes/7665.md ROUND 2
instructions: FIX.md + notes/7665.md
heartbeat: 2026-12-18T08:24:36Z
wip: wip/fix-7665r2 c74d11d60
done so far:
- branch feat/reader-forward-next-to-back-7665-r2 = old head da6dd9be4 + merge upstream/dev (a3a511108)
- test commit: PDF split pane 208/320/360 RTL x1.3 forward test; text reader widths 210/300/320/360/1200
next: run tests on old head (need libgtk-3-dev for native assets), then fix: PDF forward as own foldable AppTopBarItem + mergeFoldedIntoTrailingMenu + absorbTopBarFolds
