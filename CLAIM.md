claim: qa-re8304
time: 2026-12-27T03:52:34Z
worker: 00-W1
what: independent QA of prbody/re8304-fix (library psl/target-layouts-re8304 + app fix/scrollbar-thumb-stable-on-estimate-8037-v4)
instructions: QA.md + notes/re8304.md + WORKER.md
wip: wip/qa-re8304 (none yet)
done so far:
- 03:57Z env: Flutter 3.50.1, apt gtk deps; worktrees /tmp/w/{psl,app,dev}; app uses local package_config -> /tmp/w/psl (pubspec override, pubspec restored)
next: run scrollbar test file on branch / #8304 code / dev; own adversarial tests (same-layout scroll+estimate, jump before frame, wheel/drag/keys/track, separated+reverse, header anchoring, list swap, cost), library tests, related suite
