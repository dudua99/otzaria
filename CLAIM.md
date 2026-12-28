claim: qa-8379
time: 2026-12-28T09:13:30Z
worker: 00-B
instructions: WORKER.md + QA.md + notes/new28.md section 8379
will: independent QA of prbody/8379-fix, branch fix/find-ref-rosh-daf-8379 @ 796630d78
wip: wip/qa-8379 (not yet)
next: setup flutter, check branch
progress 2026-12-28T09:20:44Z: new test fails on dev 68c5cad04 (3 of 5), passes on branch (5/5). Code review: fallback only when results empty; .first safe (requestIndex needs non-empty tail).
next: flutter test -j 1 test/find_ref on branch (/home/user/otzaria) and dev (/home/user/base); analyze/format/ui_lint; merge-tree vs open PRs; own edge queries (volume requirement + daf); prbody/8379-qa
