claim: lib-lib7617
started: 2026-12-17T19:3xZ
instructions: cloud-notes LIB_BUILD.md + notes/lib7617.md (+ notes/lib7315r.md, prbody/lib7315r recipe pipeline.sh/run.sh/dl.sh, prbody/7617-fix finding)
result: prbody/lib7617 (dudua99/otzaria); code: dudua99/SeforimLibrary fix/inline-sefaria-links-7617
wip: wip/lib7617 (scripts)
build inputs: identical to prbody/lib7315r dl.sh (sefaria 2026-12-11_03-13-48688316753-1, otzaria library-links-48692331114-1-640ae774b3d8, fordb d6a67aca, acronymizer 20261208, seed v43 buildstate)
v1 = upstream Otzaria/SeforimLibrary otzaria @ 82a05b19 (+ local_workarounds.diff, Stable stub, ~/.gradle/init.d no-google init script)
done so far:
- app form: otzaria://inline-link?path=<title>.txt&index=<lineIndex+1>&ref=<heRef> (app since <=0.9.80+576 2026-01-12 .. 0.9.98.3+809; library already ships it in שמירת שבת כהלכתה - מפתחות)
- export scan: TES 6252, Kaf HaChaim OC 77 / YD 72 (-> 'Kol Yaakov'), Tosafot BK 1 (section ref), Drashot Maharal 1 (href 'Derashat_Shabbat_HaGadol'), Mishnat Eretz Yisrael Avot 21 (check if imported)
- code pushed (UNTESTED yet, no test run while a build runs = OOM risk): dudua99/SeforimLibrary fix/inline-sefaria-links-7617 = 82a05b19 + 82d439f4 (test) + 25b6a2c5 (fix: SefariaInlineRefLinks.kt, importer collects+resolves, GenerateSefariaSqlite applies after Peri Megadim split)
- local env: run.sh compiles first then kills KotlinCompileDaemon and runs with -Dorg.gradle.jvmargs=-Xmx3g + in-process kotlin (first v1 attempt OOM-killed); ~/.gradle/init.d/no-google.gradle strips google() repos
- phase: v1 full RUNNING since 19:40Z, log /home/user/work/v1.log, cmd: bash /home/user/work/pipe_v1.sh
next:
- after v1: :sefariasqlite:jvmTest on the fix branch (and on 82d439f4 to show it fails), then v2 full seeded with v1 FINAL buildstate, cmp, compress, producePatchAndVerify
heartbeat: 2026-12-17T19:43:06Z
heartbeat: 2026-12-17T19:48:00Z (loop)
