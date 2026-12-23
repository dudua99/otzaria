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
heartbeat: 2026-12-23T09:03:06Z
done so far (2):
- per-book multi-seif counts on v44 (/tmp/l42/w/ana.py): ~4079 commentary lines linked to >1 seif of same SA part.
- itag (Sefaria <i data-commentator data-order>) evidence: read 24 sampled + 12 conflict cases: 24/24 correct, conflicts ~2/12 wrong.
- ROOT: SefariaExport 2026-12-17 links CSV: 189:18 <-> Shach 189:50:1 type 'commentary'; 189:25 <-> same, type BLANK (citation 'כדלקמן סכ"ה'). SefariaLinksImporter.inferBlankConnectionType promotes blank same-siman rows to COMMENTARY (prov 2).
- CSV: 4366 blank same-siman rows whose dependant ref has a typed commentary home elsewhere; 1196 blank same-siman rows without any typed home (leave).
next: map DB links -> CSV type, verify rule precision (comment cites the blank seif?), lines left without link = 0; then patch inferBlankConnectionType + test.
done: prbody/lib8042-fix bd8cf42d8f7c80d67e235d33d40bbabe4a83e184 (2026-12-23T09:24:19Z)
