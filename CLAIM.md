claim: fix-lib8166d
time: 2026-12-27T08:05Z
worker: 00-W3
what: library lib8166d (QUEUE line 4): SeforimLibrary #8166 patch round 4 (type A mid-segment range header; type B gate exemption for long-essay commentators)
instructions: FIX.md + QUEUE line 4 + prbody/lib8166c-qa (VERDICT/BODY, MY-SAMPLE.tsv) + prbody/lib8166c-fix patches
wip: wip/fix-lib8166d (not yet)
done so far:
- data downloads started to /tmp/w/data (v44 seforim-schema7.db.zst parts from SeforimLibrary release v44-20261218123905; SefariaExport 2026-12-17_17-12-50085246524-1 tar.zst via github.com releases/download)
next: rebuild harness from wip/fix-lib8166c + wip/qa-lib8166c (h/unz.py, sim.py, gate2.py, mapdb.py), then rules
