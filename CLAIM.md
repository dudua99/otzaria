claim: qa-flaky0101
time: 2027-01-01T08:53:56Z
worker: 00-A
what: independent QA (QA.md) of prbody/flaky0101-fix, branch tests/flaky-0101 @ 7f9252b2d
instructions: QA.md + notes/jan01.md section flaky0101
wip: wip/qa-flaky0101 (none yet)
done so far:
- claimed
next: setup flutter, fetch branch, verify test fails on dev with slow write, passes on branch
heartbeat: 2027-01-01T09:03:01Z
done so far:
- branch tests/flaky-0101 @ 7f9252b2d = dev 1eb40eb62 + 2 commits (dev not moved)
- life test file -j1 on branch: +44 -2 (2 root-only failures)
- probe: 1s delay after closeForExternalWrite in test/support/small_seforim_library.dart (local only): dev 3/3 FAIL held for an external write, branch 3/3 PASS
next: hang check of the wait loop when the build never starts; base counts; analyze/format; merge-tree open PRs; prbody
done: prbody/flaky0101-qa ebadbeab01a048db53a2ebcfd1d19b03d0b7ac49 (READY, branch tests/flaky-0101 @ 2e58ea22d) 2027-01-01T09:12:56Z
