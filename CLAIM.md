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
- code pushed (UNTESTED yet, no test run while a build runs = OOM risk): dudua99/SeforimLibrary fix/inline-sefaria-links-7617 @ ba7108d8 = 82a05b19 + 82d439f4 test + 25b6a2c5 fix + f143dc20 test (titleVariant alias) + ba7108d8 fix
- prbody/lib7617 pushed with VERDICT IN PROGRESS + expected counts (offline simulation on v1 sidecar)
- local env: run.sh compiles first then kills KotlinCompileDaemon and runs with -Dorg.gradle.jvmargs=-Xmx3g + in-process kotlin (first v1 attempt OOM-killed); ~/.gradle/init.d/no-google.gradle strips google() repos
- phase: v1 full RUNNING since 19:40Z, log /home/user/work/v1.log, cmd: bash /home/user/work/pipe_v1.sh
next:
- /home/user/work/pipe_v2.sh (log pipe_v2.log, resumable via done.* markers) is RUNNING: waits for done.v1, then tests, test-before-fix compile checks, v2 full, cmp, compress, patch
- then: analysis (count rows per table/book, resolved vs stripped, stripped refs), DELTA.md, PR_BODY.md, VERDICT READY
- old plan: after v1: :sefariasqlite:jvmTest on the fix branch (and on 82d439f4 to show it fails), then v2 full seeded with v1 FINAL buildstate, cmp, compress, producePatchAndVerify
heartbeat: 2026-12-17T19:43:06Z
heartbeat: 2026-12-17T19:48:00Z (loop)
heartbeat: 2026-12-17T19:49:06Z
heartbeat: 2026-12-17T20:03:03Z (loop)
heartbeat: 2026-12-17T20:18:06Z (loop)
heartbeat: 2026-12-17T20:33:09Z (loop)
heartbeat: 2026-12-17T20:48:12Z (loop)
heartbeat: 2026-12-17T21:03:15Z (loop)
heartbeat: 2026-12-17T21:18:18Z (loop)
heartbeat: 2026-12-17T21:33:21Z (loop)
heartbeat: 2026-12-17T21:48:24Z (loop)
progress 2026-12-17T21:58:59Z:
- v1 DONE 131 min (/home/user/work/v1/build/seforim.db)
- :sefariasqlite:jvmTest on ba7108d8: 1332 passed / 0 failed / 0 skipped (11 in SefariaInlineRefLinksTest)
- test-before-fix: 82d439f4 and f143dc20 each fail to compile against the code before their fix
- phase now: v2 full running since 21:56Z (log /home/user/work/v2.full.log), pipeline pipe_v2.sh continues with cmp, ana, compress, patch
heartbeat: 2026-12-17T22:03:27Z (loop)
heartbeat: 2026-12-17T22:18:30Z (loop)
heartbeat: 2026-12-17T22:33:32Z (loop)
heartbeat: 2026-12-17T22:48:35Z (loop)
heartbeat: 2026-12-17T23:03:38Z (loop)
heartbeat: 2026-12-17T23:18:41Z (loop)
heartbeat: 2026-12-17T23:33:44Z (loop)
heartbeat: 2026-12-17T23:48:46Z (loop)
- 2026-12-17T23:55:03Z: container restart killed v2 at buildTiferetYisraelAltToc (v2 log showed 6388 linked / 15 stripped as predicted); v2 full RE-RUN from scratch via pipe_v2.sh
heartbeat: 2026-12-18T00:10:02Z (loop)
heartbeat: 2026-12-18T00:25:05Z (loop)
heartbeat: 2026-12-18T00:40:07Z (loop)
heartbeat: 2026-12-18T00:55:10Z (loop)
heartbeat: 2026-12-18T01:10:13Z (loop)
- 2026-12-18T01:24:04Z: container rebooted AGAIN (v2 killed at 73% of appendOtzariaLines). Switched to /home/user/work/stage_v2.sh: one gradle task at a time (-x all others), checkpoint copy of v2/build to /home/user/work/v2ckpt after each task >=4 min, markers in /home/user/work/v2stage. AFTER A REBOOT: just rerun 'nohup setsid bash /home/user/work/pipe_v2.sh > /home/user/work/pipe_v2.log 2>&1 &' (it resumes; stage_v2 restores the checkpoint if a task was interrupted) and restart the heartbeat loop.
heartbeat: 2026-12-18T01:38:58Z (loop)
heartbeat: 2026-12-18T01:54:01Z (loop)
heartbeat: 2026-12-18T02:09:04Z (loop)
heartbeat: 2026-12-18T02:24:07Z (loop)
heartbeat: 2026-12-18T02:39:10Z (loop)
heartbeat: 2026-12-18T02:54:13Z (loop)
heartbeat: 2026-12-18T03:09:16Z (loop)
heartbeat: 2026-12-18T03:24:19Z (loop)
heartbeat: 2026-12-18T03:39:21Z (loop)
heartbeat: 2026-12-18T03:54:24Z (loop)
heartbeat: 2026-12-18T04:09:27Z (loop)
heartbeat: 2026-12-18T04:24:30Z (loop)
heartbeat: 2026-12-18T04:39:33Z (loop)
- 2026-12-18T04:44:49Z: first staged v2 finished; full compare found version_line 6,401 changed rows (editions kept raw anchors, stopped inheriting the line) + 5 edition-only anchors (Kaf HaChaim OC 'Kol Yaakov References'). Added 436d328e (test) + 3e9d93c7 (fix: rewrite version_line too), pushed. v1 is now COMPRESSED (done.compress.v1) -> cmp/ana must decode zstd line_content (python zstandard installed).
- now: pipe_v2.sh rerunning tests (+tbf for 436d328e) then staged v2 from scratch; it stops at V2-READY-FOR-CMP; next: decode-aware cmp + ana, compress v2, producePatchAndVerify, results.
heartbeat: 2026-12-18T04:54:36Z (loop)
- 2026-12-18T05:08:40Z: tests 1333/0/0 on 3e9d93c7 (12 in SefariaInlineRefLinksTest); tbf 82d439f4/f143dc20/436d328e all fail before fix. v2 staged rebuild: sefaria phase done (lines 6388 linked/15 stripped; editions 6392/14). appendOtzariaLines running. After V2-READY-FOR-CMP run: nohup setsid bash /home/user/work/pipe_post.sh > /home/user/work/pipe_post.log 2>&1 &
heartbeat: 2026-12-18T05:09:39Z (loop)
heartbeat: 2026-12-18T05:24:42Z (loop)
heartbeat: 2026-12-18T05:39:45Z (loop)
heartbeat: 2026-12-18T05:54:47Z (loop)
heartbeat: 2026-12-18T06:09:50Z (loop)
heartbeat: 2026-12-18T06:24:53Z (loop)
heartbeat: 2026-12-18T06:39:56Z (loop)
heartbeat: 2026-12-18T06:54:59Z (loop)
heartbeat: 2026-12-18T07:10:02Z (loop)
heartbeat: 2026-12-18T07:25:05Z (loop)
heartbeat: 2026-12-18T07:40:08Z (loop)
heartbeat: 2026-12-18T07:55:11Z (loop)
heartbeat: 2026-12-18T08:10:14Z (loop)
done: prbody/lib7617 78d7252e (2026-12-18T08:21:58Z); code dudua99/SeforimLibrary fix/inline-sefaria-links-7617 @ 3e9d93c7
