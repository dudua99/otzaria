time: 2026-12-31T21:37:36Z
worker: 00-D
what: qa-lib8644 — independent QA of prbody/lib8644-fix (dudua99/SeforimLibrary fix/shaar-hatziyun-heref-8644 @ 7b7bcee)
instructions: QA.md + notes/dec31.md section lib8644 + prbody/lib8644-fix BODY/VERDICT
wip: wip/qa-lib8644 (not yet)
next: clone SeforimLibrary fork, JDK, review diff, run tests branch vs base, own scenarios on the real book
heartbeat: 2026-12-31T21:43:52Z
done so far:
- diff reviewed (Generator.kt + SimanSeifKatanRefs.kt): lineIndex = raw input index in both passes, OK
- real book (otzaria-library HEAD c2e3711, 18,680 lines) re-counted with my own python: 17,796 addressed (same), dup-letter lines 177 (author wrote 178; 187 -> 186)
- v45 DB (seforim-schema8): MB->SHT 17,980 COMMENTARY links all anchored; 7 without label = all starred "(X*)" lines -> heRef unchanged -> no new injected marker; LINKER links from SHT anchored only on SHT side -> UI needs anchorStart -> no marker change
- app consumers checked: refUpToDaf, turShulchanAruchTarget, parseHeRefAmud (needs . or :), anchorMarkerLetter, display depth -> "שער הציון, שטז, יח"
- local build: jvmToolchain 21 + android/cli removed locally only (no JDK25 / dl.google.com)
next: gradle :otzariasqlite:jvmTest branch vs base 75318fe, generator-common line_ref check, BODY/VERDICT
done: prbody/lib8644-qa 8f8b4cd6924c8509cefeafa69887dd30045a32b4 (READY, no code commits; branch 7b7bcee unchanged)
