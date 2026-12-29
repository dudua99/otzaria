claim: qa-hang-db
time: 2026-12-29T16:55:17Z
worker: 99-U9
what: independent QA of prbody/hang-db-fix (branch fix/attached-commentators-off-ui-8402 @ 82019f0a5)
instructions: QA.md + QUEUE line hang-db qa + notes/hang29.md + prbody/hang-db-fix
wip: wip/qa-hang-db (none yet)
next: setup flutter, read fix
heartbeat: 2026-12-29T17:07:33Z
done so far:
- repro test fails on dev 26b643ca2 ([] vs ['רש"י על בראשית']), passes on branch 82019f0a5
- own scratch: 524k links attached: max UI gap dev 157-164ms, branch 2-5ms; small book latency median dev ~1.5-2.3ms, branch ~3.9-4.5ms (off UI); 10 concurrent ok; deleted file on linux: dev returns list, branch throws (caught by bloc); detach mid-call same both
next: related suites branch vs dev, analyze/format/ui_lint, merge-tree vs open PRs, write prbody/hang-db-qa
done: prbody/hang-db-qa 47845dc (2026-12-29T17:19:56Z)
