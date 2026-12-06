# On hold — do NOT fix or QA these (owner decision pending)

5853 — waits for a maintainer decision (owner commented on the issue, 23.11)
4016, 5744, 5502, 5934 — reworks of closed PRs handled by dedicated coordinator agents (25.11); workers must NOT fix or QA them
5672u, 5672s, 5672t, 5672r — PR #5672 was APPROVED by palmoni5 at 40aec0539 (5.12 23:16Z); do NOT QA, do NOT push anything to feat/dense-tabs-close-active-only-3797 (a new push would void the approval)
6232 — PR #6406 closed and issue closed NOT_PLANNED by Y-PLONI (6.12 09:41Z: "folders should come before single books"); do NOT fix or QA it again
6080 — Y-PLONI closed our second PR #6727 (6.12 13:24Z): the text-size button is clipped / outside the hit area in a supported pane layout, plus 3 regressions (Escape after pinned→overlay width change; delayed find requests open the preview after the width dropped below the threshold and came back). A new PR only with a design that keeps every action visible within the design limit — coordinator decides; do NOT take 6080/6080b.
6706r / 6610 — Y-PLONI closed our PR #6706 (6.12 14:04Z) and keeps #6610 open to submit a focused fix himself (3 regressions: links request starts before the final commentator choice; Opacity(0) still hit-tests/focuses; wait timer can be created after the BLoC closed). STOP 6706r: no QA, no PR from fix/inline-markers-single-render-6610-v2. Do not take 6610.
6726f — ypl pushed the fix himself (af7470b722, 6.12 14:50Z: await _initialCommentators + currentSession() re-check in the viewer-ready continuation) and Y-PLONI returned #6726 to Ready (14:52Z). STOP 6726f: no push to fix/commentary-autopen-available-6650. If you already have a result, write VERDICT NOT READY 'superseded by af7470b722' and push only prbody.
