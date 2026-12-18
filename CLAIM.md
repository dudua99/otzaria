claim: lib-lib7611
started: 2026-12-18T07:22Z
instructions: cloud-notes LIB_BUILD.md + notes/lib7611.md; recipe prbody/lib7315r (dl.sh/run.sh/pipeline.sh/local_workarounds.diff)
result: prbody/lib7611 (dudua99/otzaria); code: dudua99/SeforimLibrary fix/boaz-sequential-labels-7611 (from upstream otzaria 7d8ebd84)
build inputs: identical to prbody/lib7315r dl.sh (sefaria 2026-12-11_03-13-48688316753-1, otzaria library-links-48692331114-1-640ae774b3d8, fordb d6a67aca, acronymizer 20261208, seed v43 buildstate)
v1 = upstream Otzaria/SeforimLibrary otzaria @ 7d8ebd84 (+ local_workarounds.diff minus the 'new file' line, Stable stub, ~/.gradle/init.d/no-google.gradle removing google.com repos, LANG=C.UTF-8); run.sh adds -PgeneratorHeap=8g -Dorg.gradle.jvmargs=-Xmx3g -Pkotlin.compiler.execution.strategy=in-process
done so far:
- findings: Sefaria Yachin text has NO printed Boaz markers (419 '(X)' in Yachin, only 5 of 1474 linked Boaz notes coincide; no itags, no charLevelData on the 1588 Boaz<->Yachin links). So the Yachin anchor goes at the END of the linked Yachin line (consistent rule).
- app (Otzaria dev link_anchor_markers.dart): side-0 anchor in the Yachin (source) line, label stored or heRef tail of the Boaz note.
- phase: v1 full RUNNING since 07:33Z, log /home/user/work/v1.log, cmd: nohup setsid bash /home/user/work/pipe_v1.sh > /home/user/work/pipe_v1.log 2>&1 &
- code DONE + pushed: dudua99/SeforimLibrary fix/boaz-sequential-labels-7611 @ 5d19027d (93f76b05 test fails before: leaves 8!=10, anchors 0!=9; 5d19027d fix; TY tests 10/10)
- prbody/lib7611 pushed with VERDICT IN PROGRESS
next:
- after v1: full :sefariasqlite:jvmTest on 5d19027d (not concurrently with a build)
- then v2 full seeded with v1 FINAL buildstate, cmp, compress both, producePatchAndVerify, counts.
progress 2026-12-18T07:39:23Z: code pushed, v1 running
heartbeat: 2026-12-18T07:48:31Z (loop)
heartbeat: 2026-12-18T08:03:34Z (loop)
heartbeat: 2026-12-18T08:18:37Z (loop)
heartbeat: 2026-12-18T08:33:40Z (loop)
heartbeat: 2026-12-18T08:48:43Z (loop)
heartbeat: 2026-12-18T09:03:46Z (loop)
heartbeat: 2026-12-18T09:18:49Z (loop)
heartbeat: 2026-12-18T09:33:52Z (loop)
heartbeat: 2026-12-18T09:48:55Z (loop)
heartbeat: 2026-12-18T10:03:58Z (loop)
heartbeat: 2026-12-18T10:19:00Z (loop)
heartbeat: 2026-12-18T10:34:03Z (loop)
heartbeat: 2026-12-18T10:49:07Z (loop)
heartbeat: 2026-12-18T11:04:09Z (loop)
progress 2026-12-18T11:20Z:
- v1 DONE 218 min (/home/user/work/v1/build/seforim.db; log: TY 'Boaz books=58 leaves=1472, Yachin books=63 leaves=4179')
- :sefariasqlite:jvmTest on 5d19027d: 1348 passed / 0 failed / 0 skipped
- phase now: v2 full RUNNING since 11:15Z (log /home/user/work/v2.log) via /home/user/work/pipe_rest.sh (resumable via done.* markers; rerun: nohup setsid bash /home/user/work/pipe_rest.sh > /home/user/work/pipe_rest.log 2>&1 &); then cmp, compress v1/v2, producePatchAndVerify
- next after pipeline: python3 -I /home/user/work/ana/ana7611.py on v1/v2 (NOTE: cmp/ana need plain DBs -> ana must run BEFORE compress or decode zstd), DELTA.md, BODY_SL.md, VERDICT READY
heartbeat: 2026-12-18T11:19:12Z (loop)
heartbeat: 2026-12-18T11:34:15Z (loop)
heartbeat: 2026-12-18T11:49:18Z (loop)
heartbeat: 2026-12-18T12:04:21Z (loop)
heartbeat: 2026-12-18T12:19:24Z (loop)
heartbeat: 2026-12-18T12:34:27Z (loop)
heartbeat: 2026-12-18T12:49:30Z (loop)
heartbeat: 2026-12-18T13:04:32Z (loop)
heartbeat: 2026-12-18T13:19:35Z (loop)
heartbeat: 2026-12-18T13:34:38Z (loop)
heartbeat: 2026-12-18T13:49:41Z (loop)
heartbeat: 2026-12-18T14:04:44Z (loop)
heartbeat: 2026-12-18T14:19:47Z (loop)
heartbeat: 2026-12-18T14:34:50Z (loop)
heartbeat: 2026-12-18T14:49:53Z (loop)
heartbeat: 2026-12-18T15:04:56Z (loop)
heartbeat: 2026-12-18T15:20:00Z (loop)
done: prbody/lib7611 84f83ac1 (2026-12-18T15:34:35Z); fork branch fix/boaz-sequential-labels-7611 @ 5d19027d
