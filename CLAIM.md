claim: fix-8332b
time: 2026-12-27T12:54:25Z
worker: 00-W1
what: 8332b - second part of 8332 selection check (commentary pane, page-shape, double-click, shift+arrows, real Hebrew font at 100/125/150%)
instructions: FIX.md + QUEUE row 8332b + prbody/8332-fix VERDICT + wip/fix-8332

heartbeat: 2026-12-27T12:59:34Z
done so far:
- dev e34af2750, flutter 3.50.1, v44 db at /tmp/lib44 (SeforimLibrary release parts, python zstandard to decompress). rashba.json via wip/fix-8332 dump.py (book 2478).
next: real-font (FontLoader FrankRuhlCLM) drag probe in CombinedView: release on the space / on the first pixels of next word, 100/125/150%; then double-click, shift+arrows, commentary pane, page-shape.
