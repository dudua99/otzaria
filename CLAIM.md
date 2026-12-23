claim fix-lib8042 (worker 99-U8)
started: 2026-12-23T08:55:53Z
what: #8042 + otzaria-library#1560 commentaries on שו"ע linked to several סעיפים (analysis + SeforimLibrary patch)
instructions: WORKER.md + notes/olib23.md section lib8042 + notes/in/8042.md + notes/in/otzaria-library_1560.md
wip: wip/fix-lib8042 (not yet)
done so far: -
next: download newest DB, count multi-סעיף links per commentary
heartbeat: 2026-12-23T08:58:57Z
done so far:
- v44 DB (SeforimLibrary release v44-20261218123905, source_commit 3850004d) at /tmp/l42/seforim.db (line_content zstd+zstd_dict).
- example: book 3855 (ש"ך יו"ד) idx 7458 = קפט ס"ק נ; COMMENTARY links prov=2 from SA YD 189:18 (anchor 'נ', inline itag Siftei Kohen 50) AND 189:25 (no anchor, no itag) -> wrong.
- SeforimLibrary narrowDeclaredBasesToSeif (1a6a7cba/04eb6d3d/3fd65e14, 17-18.12, #7315) postdates v44 source commit; it only demotes baseProvenance 2->0, does not delete.
next: does app page-shape ignore prov-0 links? Then count per book on v44 + simulate the narrowing plan.
