claim: 2026-12-29T05:37:53Z
worker: 00-D (routine)
what: implement re8073c per notes/new29b.md + FIX.md
instructions: FIX.md + notes/new29b.md

progress 2026-12-29T05:39:36Z:
wip: wip/fix-re8073c 02c07c49d (old PR #8073 head 6cfdccf67 replayed cleanly on upstream/dev 26d891e0d)
instructions: FIX.md + notes/new29b.md (re8073c) + notes/in/rev8073.md (all Y-PLONI reviews) + notes/re8073.md + prbody/re8073b-fix
plan: persisted closure log (user-state list, seq per disable/remove/enable entry, written at the DB commit point);
  every window consumes entries > its consumed seq (close live tabs, no closed-history); workspace records carry a watermark seq,
  WorkspaceRepository applies entries > watermark on load (in memory) and inside every mutate (frozen snapshots carry their capture seq);
  backup restore resets watermarks to the current max (not an event); warning counts all windows + all saved workspaces and warns when they cannot be read.
next: flutter SDK setup, then port the 4+4+4 review scenarios to failing tests
