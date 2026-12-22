claim: fix-7973b
time: 2026-12-22T14:48:48Z
worker: 99-U8
instructions: FIX.md + notes (see QUEUE line)
wip: none yet
next: read notes
heartbeat: 2026-12-22T14:59:59Z
instructions: FIX.md + notes/rest22.md (7973b) + notes/in/7973.md
wip: wip/fix-7973b cc0665b80
done so far:
- root cause: _findRefsForQuery era shortcut (9a2a7cfeb) returns before personal books; test fdc39bc74 fails on dev, fix cc0665b80 passes
next: suites -j1 branch vs base (test/find_ref + importers), analyze/format/ui_lint, merge-tree vs #8014 #8019, BODY/VERDICT
heartbeat: 2026-12-22T15:05:23Z
- real v41 check (scratch test, not committed): branch finds personal book for 'ראשונים בענין' (era path returns 'תשובות רבנו יעקב - בענין תפלה' only on dev)
- merge-tree vs 45 open PRs: no new conflict
next: wait suites (/tmp/w/suite.sh branch+base), base scratch run, write BODY/VERDICT, push fix/find-ref-personal-title-prefix-7973 + prbody/7973b-fix
done: prbody/7973b-fix bfb8c8ff6 (2026-12-22T15:15:51Z)
