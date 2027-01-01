claim: fix-fresh0101e
time: 2027-01-01T06:14:51Z
worker: 00-D
instructions: WORKER.md + FIX.md + notes/jan01.md sections fresh0101e, fresh0101c
plan: merges into upstream/dev since 30.12 00:00Z (all authors, minus crash/hang, a11y, linker); open PRs #8584 #8682 #8690 first; failing tests on wip/freshe-<n>
progress 2027-01-01T06:15:46Z:
- 93 first-parent merges since 30.12 on dev 1c6c0fe91; fresh0101 read 84 up to 23f98fdfd; this is a second pass. Left out: #8335 (read whole in fresh0101b), tzurat_hadaf/#8577 (reverted by open #8690), a11y #8601 #8595 #8576 #8568, hang #8471 #8548.
- 4 read-only reviews running over 34 merges (A: 8659 8654 8591 8570 8650 8599 8607 8651; B: 8419 8619 8612 8534 8270 8259 8194; C: 8157 8445 8506 8457 8079 8500 8503; D: 8511 8625 8459 8437 8538 8433 8382 8427 8502 8465 8481 8516)
next: test each candidate on dev 1c6c0fe91 (worktree /home/user/base, needs apt libgtk-3-dev), wip/freshe-<n>, prbody/fresh0101e-fix
heartbeat: 2027-01-01T06:15:46Z
done: prbody/fresh0101e-fix 8669e8a45 (2027-01-01T06:25:44Z)
