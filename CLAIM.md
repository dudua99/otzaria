claim: fix-re8297
started: 2026-12-27T01:54:50Z
worker: 00-W3
instructions: FIX.md + notes/re8297.md
heartbeat: 2026-12-27T01:56:27Z
wip: wip/fix-re8297 39aa221b0
done so far:
- cherry-picked closed v3 (fix/find-ref-numeral-location-7955-v3 @3d07be796) onto upstream/dev 51519e9ca cleanly
- v44 db: SeforimLibrary v44-20261218123905 seforim-schema7.db.zst.part-000/001, zstd -d (in /root/v44, not durable)
next: failing tests on v3 for each of Y-PLONI's 4 points (amud order, isExactAlias, alt toc without line, no full alt toc before single toc hit), then fix
