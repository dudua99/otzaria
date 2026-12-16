# On hold — do NOT fix or QA these (owner decision pending)

5853 — waits for a maintainer decision (owner commented on the issue, 23.11)
4016, 5744, 5502, 5934 — reworks of closed PRs handled by dedicated coordinator agents (25.11); workers must NOT fix or QA them
5672u, 5672s, 5672t, 5672r — PR #5672 was APPROVED by palmoni5 at 40aec0539 (5.12 23:16Z); do NOT QA, do NOT push anything to feat/dense-tabs-close-active-only-3797 (a new push would void the approval)
6232 — PR #6406 closed and issue closed NOT_PLANNED by Y-PLONI (6.12 09:41Z: "folders should come before single books"); do NOT fix or QA it again
6080, 6080b — superseded by 6080c (6.12, owner-approved third PR on a NEW branch fix/narrow-search-preview-6080c). Do NOT take 6080/6080b; 6080c is a normal queue item.
6706r / 6610 — Y-PLONI closed our PR #6706 (6.12 14:04Z) and keeps #6610 open to submit a focused fix himself (3 regressions: links request starts before the final commentator choice; Opacity(0) still hit-tests/focuses; wait timer can be created after the BLoC closed). STOP 6706r: no QA, no PR from fix/inline-markers-single-render-6610-v2. Do not take 6610.
6726f — ypl pushed the fix himself (af7470b722, 6.12 14:50Z: await _initialCommentators + currentSession() re-check in the viewer-ready continuation) and Y-PLONI returned #6726 to Ready (14:52Z). STOP 6726f: no push to fix/commentary-autopen-available-6650. If you already have a result, write VERDICT NOT READY 'superseded by af7470b722' and push only prbody.
6752v2 — done: #6783 was merged upstream (6.12); v2 branch not needed
6802b — NOT READY: PDF complete (9/9 pages, 23/23 lines); only the 'עד' picker misleads — awaiting owner decision/reporter questions
- 6806t — NOT READY (7.12 10:13Z): the measured blink matches the native splash fade, not TextBookLoading; waits for the owner's answer (Windows observation). Branch fix/text-book-open-blink-6806t @ f0e4a6050 kept, no PR. Workers: do NOT touch 6806t.
- 6806 — DONE 8.12: Otzaria/pdfrx#24 merged 7.12 22:26Z; Y-PLONI bumped the app pin in #6863 (merged). Nothing left for workers.
6837 — OWNER DECISION: new setting (optional PDF go-to-page shortcut); Y-PLONI suggests closing. Do NOT fix or QA.
2835f — Nathaniel-260 rejected 'chevron only' on PR #7307 (14.12 17:43Z: "בשום פנים ואופן לא ... עדיף לחיצה פעמיים אם כבר"). Do NOT QA prbody/2835f-fix and do NOT build on feat/commentary-chevron-no-setting-2835-b until the coordinator queues a new round.
7145fd — Nathaniel-260 rejected option א (reset-to-defaults also clears the filter/query, 14.12 17:41Z) and asked Y-PLONI; do NOT implement 7145fd (7145g = the approved alternative, OK to take).
7121n — do NOT QA 7121n-fix on its own (no qa-7121n): Nathaniel added a tear-out threshold (14.12 18:28Z), 7121t adds commits on the same branch; QA runs once on 7121t-fix, which includes 7121n.
7520 — Word import / original Word rendering: designer Nathaniel-260 "אל תגע בזה" (16.12), label ספק; PR #7565 closed. Do NOT fix or QA until a decision.
