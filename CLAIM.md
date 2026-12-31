claim: fix-lib8642 by worker 00-C at 2026-12-31T21:11:13Z
instructions: WORKER.md + FIX.md + notes/dec31.md section lib8642 (+ prbody/toc8642b-fix)
wip: wip/fix-lib8642 (not yet)
done so far: -
next: read toc8642b evidence, find split in SeforimLibrary generator
heartbeat 2026-12-31T21:16:46Z
done so far: split is generator/sefariasqlite SefariaPeriMegadimSplit.kt (Otzaria/SeforimLibrary @75318fe). Local branch fix/split-book-names-8642: test a6d85ff + fix 92b3d5c (retitle line 0 h1 + root tocText of the retained book; heRef kept on purpose: the reference index uses book.heRef as alias, see test pipelineKeeps...). Not pushed yet (shallow clone, unshallowing).
running: ./gradlew --no-daemon --max-workers=1 :sefariasqlite:jvmTest --tests '*SefariaPeriMegadimSplitTest*' (maven central 429, retry loop)
next: run the test on a6d85ff (must fail) and 92b3d5c (pass) + whole :sefariasqlite:jvmTest; push wip; result prbody/lib8642-fix
