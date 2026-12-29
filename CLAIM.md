claim fix-8411 by worker 00-C
time: 2026-12-29T05:26:56Z
will do: FIX.md + notes/new29.md section 8411 (find-ref deciding word mishna/gemara)
instructions: FIX.md + notes/new29.md#8411
wip: wip/fix-8411 (none yet)
next: read the issue, reproduce
heartbeat: 2026-12-29T05:33:39Z
done so far:
- env: flutter 3.50.1 at /root/flutter, v44 db (/root/lib44/seforim.db), harness = wip/fix-8385q:wip-8385q/fv_harness_test.dart
- dev 8b45a5be5: "שבת כג ב בגמרא/גמרא/גמ'/במשנה/מתניתין/בסוגיה" all give both mishna+bavli as partial; "מתני'/גמרא/סוגיית/מתניתין שבת כג ב" give nothing
- plan: strip deciding word (first/last token), run normal path, drop opposite kind by top category (משנה vs תלמוד בבלי/ירושלמי)
next: implement in _findRefs (find_ref_repository.dart), failing test first
heartbeat: 2026-12-29T05:38:16Z
- wip: wip/fix-8411 @ 76320b652 (test c5651501d, fix e78404bc4 on dev 8b45a5be5, + wip-8411/ harness+queries 3842)
- running: FV_DB=/root/lib44/seforim.db FV_Q=wip-8411/queries.txt FV_OUT=full_{dev,br}.tsv FV_TOP=100 flutter test test/fv/fv_harness_test.dart (dev worktree and branch)
next: diff full_dev vs full_br, classify changes, related tests, analyze, merge-tree, prbody
heartbeat: 2026-12-29T05:49:03Z
- final branch fix/find-ref-mishna-gemara-word-8411 @ 22ab8582a pushed (test 84ade9629 fails 12/16 on dev)
- measurement 3842 queries: only deciding-word queries change; branch == dev(query without word) minus other side 395/395
- running related tests branch+base (list in /root/w/tests.txt: test/find_ref test/book_aliases ...)
next: counts, write prbody/8411-fix
done: prbody/8411-fix 3458ef8 (branch fix/find-ref-mishna-gemara-word-8411 @ 22ab8582a)
