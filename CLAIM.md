claim: qa-4278j
worker: 99-U1
started: 2026-12-24T18:43:04Z
what: independent QA of fix/settings-slow-scroll-jitter-4278 @ 22d4553d5 (not written by this worker)
instructions: WORKER.md + QA.md + notes/4278j-qa.md
wip: wip/qa-4278j (not yet)
next: read branch, tests, real-app pixel check (Linux probe env already in this container)

heartbeat: 2026-12-24T18:47:43Z
wip: this claim branch (qa/: pixel test + runner)
done so far: hostile read OK (paint-only shift; own-layer children get the shifted offset via paintChild; hit-test off < 0.5 phys px); unit test fails on dev (1/2), passes on branch (2/2)
running: /root/q/run.sh /root/qa branch (integration test in real app, debug, Xvfb, v44); then same on upstream/dev worktree
next: compare together-counts, integer-offset hashes dpr 1.0 dev vs branch, test/settings both sides, merge-tree, BODY
