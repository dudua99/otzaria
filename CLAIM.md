claim: fix-lib8642 by worker 00-C at 2026-12-31T21:11:13Z
instructions: WORKER.md + FIX.md + notes/dec31.md section lib8642 (+ prbody/toc8642b-fix)
wip: wip/fix-lib8642 (not yet)
done so far: -
next: read toc8642b evidence, find split in SeforimLibrary generator
heartbeat 2026-12-31T21:16:46Z
done so far: split is generator/sefariasqlite SefariaPeriMegadimSplit.kt (Otzaria/SeforimLibrary @75318fe). Local branch fix/split-book-names-8642: test a6d85ff + fix 92b3d5c (retitle line 0 h1 + root tocText of the retained book; heRef kept on purpose: the reference index uses book.heRef as alias, see test pipelineKeeps...). Not pushed yet (shallow clone, unshallowing).
running: ./gradlew --no-daemon --max-workers=1 :sefariasqlite:jvmTest --tests '*SefariaPeriMegadimSplitTest*' (maven central 429, retry loop)
next: run the test on a6d85ff (must fail) and 92b3d5c (pass) + whole :sefariasqlite:jvmTest; push wip; result prbody/lib8642-fix
heartbeat 2026-12-31T21:27:11Z
wip: dudua99/SeforimLibrary wip/fix-lib8642 92b3d5c (test a6d85ff + fix 92b3d5c on Otzaria/SeforimLibrary 75318fe)
v45 count done: 50 roots level0 != title; 48 = Maharsha author-prefix display titles (other mechanism, heading keeps heTitle on purpose), 2 = Peri Megadim split (3875 old root = the bug; 8576 root "אשל אברהם" fine). Only 1 split record in schema_meta.
local-only build hacks to run tests here (never commit): android plugin removed from build/core/dao kts, compose runtime stub in core; JDK25 at /root/jdk25; dl.google.com blocked.
next: test results base vs fix, then prbody/lib8642-fix
done: prbody/lib8642-fix 0fe9c3f6bd93f556ae6ce4a1d01af3bcb48ec5fd (2026-12-31T21:40:31Z); library branch dudua99/SeforimLibrary fix/split-book-names-8642 @ 92b3d5c
