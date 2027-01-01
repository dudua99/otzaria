claim: 2027-01-01T06:28:01Z worker 00-E
unit: qa-outline8225 (QA backlog: prbody/outline8225-fix READY)
instructions: QA.md + notes/jan01.md section outline8225
wip: wip/qa-outline8225 (not yet)
done so far: -
next: read prbody/outline8225-fix, checkout branch, fail-on-base, related tests
heartbeat: 2027-01-01T06:30:37Z
done so far:
- regression found: page change during outline drag moves only the highlight; with the fix (compare to _activeNode) later pages in that entry never open the chain (dev opened it for 3+ levels)
- test 36ac06631 (fails on branch, passes on dev), fix ab692258b (_chainEntry) pushed to fix/pdf-outline-deep-collapse-8225
running: flutter test -j 2 test/pdf_book on branch; outline files on dev
next: counts, analyze/format/ui_lint, merge-tree vs open PRs, VERDICT/BODY -> prbody/outline8225-qa
done: prbody/outline8225-qa 27404ef (READY, branch @ ab692258b, regression fixed: chain after outline drag) 2027-01-01T06:45:02Z
