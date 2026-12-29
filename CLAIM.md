claim fix-8114c
time: 2026-12-29T05:05:39Z
worker: 00-W6
what: fix 8114c per FIX.md + notes/new29.md
wip: wip/re-8114 c94b223b960c617441a8fc76a0b22ab4a0d1150a
instructions: FIX.md + notes/new29.md section 8114c
done so far:
- merged upstream/dev 2f553ff46 into pr-8114 head bcff02a2f (clean merge)
- the only analyze error: test #8169 (from dev) used onOpen: () => opened++; fixed to (_) => opened++; flutter analyze whole project clean
next: run flutter test -j 1 on the 4 touched test files, branch vs base; write prbody/8114c-fix
heartbeat: 2026-12-29T05:11:44Z
progress 2026-12-29T05:26:47Z: wip/re-8114 b44fab63d: second fix — #8169 test now picks the sticky opener (.first) and expects shown.first (each new place has its own opener since #8054). 4 touched files: branch 82 pass, base dev 81 pass. flutter analyze whole project clean.
running: flutter test -j 2 test/book_common test/text_book on branch then on ../base (upstream/dev)
next: write prbody/8114c-fix
done: prbody/8114c-fix c9ef08ccc (2026-12-29T05:47:57Z)
