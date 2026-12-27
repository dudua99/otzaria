claim: fix-8332b
time: 2026-12-27T12:54:25Z
worker: 00-W1
what: 8332b - second part of 8332 selection check (commentary pane, page-shape, double-click, shift+arrows, real Hebrew font at 100/125/150%)
instructions: FIX.md + QUEUE row 8332b + prbody/8332-fix VERDICT + wip/fix-8332

heartbeat: 2026-12-27T12:59:34Z
done so far:
- dev e34af2750, flutter 3.50.1, v44 db at /tmp/lib44 (SeforimLibrary release parts, python zstandard to decompress). rashba.json via wip/fix-8332 dump.py (book 2478).
next: real-font (FontLoader FrankRuhlCLM) drag probe in CombinedView: release on the space / on the first pixels of next word, 100/125/150%; then double-click, shift+arrows, commentary pane, page-shape.

heartbeat: 2026-12-27T13:22:13Z
wip: wip/fix-8332b 9c70989
done so far:
- reader (CombinedView) with REAL font FrankRuhlCLM, dpr 1/1.25/1.5, Rashba lines 3-5 + br lines 4/6/11: drag released in last letter/edge/space 1/4,1/2,3/4/first 0-3px of next word, double-click, double-click+drag, shift+arrows: selectedText, live range, projected target all exact (0 bad of ~2000).
- Rashba has <br> in 311/1363 lines -> SelectionFillRichText hard-break shift (dx~9.4) active; still exact.
next: page-shape view probe; commentary pane harness (selection empty in test scene); diff of selection code since 0.9.98.3.

done: prbody/8332b-fix 5d62fa0 (NOT READY / NEEDS REPORT; still clean in reader, page-shape, commentary content, dialog highlight, copy; real fonts, windows platform). wip: wip/fix-8332b 1dc9bb6
