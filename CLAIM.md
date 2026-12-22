claim qa-7945
2026-12-22T07:56:51Z worker 99-U10: independent QA of OPEN PR #8026 fix/copy-rema-small-7945 @ 98f37045a5 per QA.md -> prbody/7945-qa
instructions: QA.md + prbody/7945-fix + notes/7945*.md
wip: wip/qa-7945 (none yet)
next: read prbody/7945-fix, checkout branch, run tests
2026-12-22T07:57:47Z heartbeat
wip: none (QA, no code changes yet)
done so far:
- read prbody/7945-fix + diff; reviewing marker injection vs reader (bodyAnchorLinksAt/shownCommentators)
next: flutter 3.50.1 install, run new test on base/branch, probe shownCommentators case, suites
2026-12-22T08:08:24Z heartbeat
wip: wip/qa-7945 511b26ed7
done so far:
- new test fails on base 2/68, passes on 98f37045a 68/68
- found gap: commentator loaded (heading section / forceLoadAll) but not shown in body (#6994 shownCommentators) -> copy injects its marker, slice fails, HTML plain. test ff103bfd7 (fails on 98f37045a), fix 511b26ed7 (isBodyAnchorLink shared with bodyAnchorLinksAt)
running: flutter test -j 1 $(cat /tmp/w/tests.txt) on qa and base (49 files from grep selected_text_copy|reader_paragraph_copy|link_anchor_markers|bodyAnchorLinksAt|shownCommentators|buildSelectedTextCopy)
next: counts, merge-tree vs dev + open PRs (#7669), push to fix/copy-rema-small-7945, prbody
2026-12-22T08:29:16Z done: prbody/7945-qa 4cfdcbb; branch fix/copy-rema-small-7945 @ 511b26ed7
