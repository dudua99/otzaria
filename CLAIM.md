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
