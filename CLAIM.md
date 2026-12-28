claim qa-8378
started: 2026-12-28T08:46:12Z
worker: 00-W5
what: independent QA of prbody/8378-fix per QA.md

heartbeat: 2026-12-28T08:47:14Z
instructions: QA.md + notes/new28.md 8378 + prbody/8378-fix VERDICT
done so far:
- repro test: dev 1/4 pass (3 fail), branch 4/4
next: suites branch vs base running (run.sh, targets: find_ref utils migration data_providers data + files using find_ref); own real-library query check; merge-tree
