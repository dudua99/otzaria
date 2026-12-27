claim qa-lib8166
worker: 00-E
started: 2026-12-27T05:46:51Z
instructions: QA.md + QUEUE row lib8166 qa + notes/ms27.md lib8166
next: read prbody/lib8166-fix, write own harness
progress 2026-12-27T05:53:09Z:
wip: wip/qa-lib8166 52b3575 (h/ = own harness: sim.py CSV->rows.pkl, gate2.py gate, mapdb.py map to v44 links, sample.py, sys.py)
done so far:
- my own sim: 5,855 export rows demoted -> 5,682 v44 COMMENTARY links (4,218 lines, 165 books); author said 5,084: their sim filtered dep title endswith base title, so 587 Gur Aryeh links were never counted/sampled.
- 0 lines left with no COMMENTARY (confirmed).
- FOUND: 50 links where the comment's own header declares a verse range covering the demoted verse, e.g. Ramban Gen 7:8:1 '[ח-ט]' -> 7:9 demoted, Malbim Ezek 21:14:1 '(יד-טו)' -> 21:15. True home lost -> NOT READY candidate.
next: tests base/branch running (/tmp/w/runtests.sh), then try a fix for range headers or write NOT READY.
heartbeat 2026-12-27T05:59:51Z: base jvmTest 1409/1409 pass; branch suite running (/tmp/w/runtests.sh); VERDICT draft = NOT READY (range headers)
done: prbody/lib8166-qa 839c492 (2026-12-27T06:05:19Z) NOT READY
