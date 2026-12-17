claim: lib-lib7617
started: 2026-12-17T19:3xZ
instructions: cloud-notes LIB_BUILD.md + notes/lib7617.md (+ notes/lib7315r.md, prbody/lib7315r recipe pipeline.sh/run.sh/dl.sh, prbody/7617-fix finding)
result: prbody/lib7617 (dudua99/otzaria); code: dudua99/SeforimLibrary fix/inline-sefaria-links-7617
wip: wip/lib7617 (scripts)
build inputs: identical to prbody/lib7315r dl.sh (sefaria 2026-12-11_03-13-48688316753-1, otzaria library-links-48692331114-1-640ae774b3d8, fordb d6a67aca, acronymizer 20261208, seed v43 buildstate)
v1 = upstream Otzaria/SeforimLibrary otzaria @ 82a05b19 (+ local_workarounds.diff, Stable stub, ~/.gradle/init.d no-google init script)
done so far:
- app form chosen: otzaria://inline-link?path=<title>.txt&index=<lineIndex+1>&ref=<heRef> (supported in app since <=0.9.80+576 2026-01-12 through 0.9.98.3+809; library already ships it in שמירת שבת כהלכתה - מפתחות)
- export scan: anchors in TES 6252, Kaf HaChaim OC 77 / YD 72 (all -> 'Kol Yaakov', not in library), Tosafot BK 1 (section ref), Drashot Maharal 1 (href-only 'Derashat_Shabbat_HaGadol'), Mishnat Eretz Yisrael Avot 21 (check if imported)
- phase: v1 full build RUNNING since 2026-12-17T19:32:57Z, log /home/user/work/v1.log, cmd: bash /home/user/work/pipe_v1.sh (run.sh v1 full, generatorHeap 9g, seeded v43 buildstate)
next:
- implement fix in sefariasqlite (resolve via refsByCanonical/prefix, rewrite after Peri Megadim split), tests first, then v2 build seeded with v1 FINAL buildstate
