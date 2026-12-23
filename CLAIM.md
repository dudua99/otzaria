claim qa-8038f
started: 2026-12-23T16:22:00Z
worker: 99-U1
instructions: WORKER.md 2a + QA.md + notes/new2312c.md section 8038f; fix = prbody/8038f-fix (branch fix/find-ref-reopen-flicker-8038 @ 0dbb71a1c)
wip: none yet
done so far:
- nothing
next: read QA.md, fix branch, run tests fail-on-base
wip: none (QA, no fix commits yet)
done so far:
- 3 new tests in find_ref_open_result_test fail on upstream/dev 4ba95a19d (copied) — verified
- code review of bloc/dialog/service diff: OK so far
next: related suites -j 1 on branch (/home/user/otzaria qa) and base (/tmp/basewt), list /tmp/qa_tests.txt (test/find_ref + importers)
heartbeat: 2026-12-23T16:25:34Z

interrupted: 2026-12-23T16:52:41Z usage limit, the session is over (coordinator)
done so far: 3 new tests fail on dev and pass on the branch; branch suite 86 files: 1400 passed, 6 skipped, 0 failed; analyze/format/ui_lint clean; merge-tree clean vs dev and all open PRs >= 7700; code review done (keep the author's plugin-cache design, mandated by the task note; report the narrow edge case as an open decision).
next: run the same 86 files on the dev base for comparison, optional real-app look (qa-shots/8038-real @ dbdef1318 exists), then write prbody/8038f-qa

takeover: 2026-12-23T16:57:13Z from dc8e53641 (99-U10)
next: base run of the same 86 files, then prbody/8038f-qa
