claim qa-8126q by 99-U1 at 2026-12-23T19:50:18Z
will do: independent QA of feat/jump-to-commentator-8126 @ dd035a92e per QA.md + notes/8126q.md
instructions: QA.md + notes/8126q.md + notes/8126.md
wip: wip/qa-8126q (none yet)
next: setup flutter, read code
heartbeat: 2026-12-23T20:05:40Z
wip: wip/qa-8126q 5d6560fa1
done so far:
- found: below-mode jump targets missed notes (הערות) and heading sections, and said "אין ל.. קטע" when no paragraph selected; fixed in 2 commits on wip (test fails on dd035a92e: test/text_book/view/commentators_list_jump_below_test.dart 3/3)
next: related suites branch vs base, merge-tree vs #8118 #7801, then push to feat/jump-to-commentator-8126 + prbody/8126q-qa
heartbeat: 2026-12-23T20:11:20Z
wip: wip/qa-8126q 8ac5fcf7a (4 QA commits on top of dd035a92e)
done so far: + tab fix (book without TOC: panel used [] while list uses selection) with test commentators_tab_jump_test.dart; merge-tree vs dev and 7 open PRs touching the files: no new conflict
running: flutter test -j 1 test/text_book test/widgets/lists test/book_common (branch, log /tmp/suite_branch.log) and same on upstream/dev 4ba95a19d
next: suite counts, push 4 commits to feat/jump-to-commentator-8126 (fast-forward), prbody/8126q-qa
heartbeat: 2026-12-23T20:16:02Z running: real Linux app check of commentators tab (worktree /tmp/app @ 8ac5fcf7a, harness integration_test/shots_8126q_test.dart local only) + suites
heartbeat: 2026-12-23T20:34:49Z real tab check done: qa-shots/8126q-real cbe56c94b; ui_lint/format/analyze clean; waiting suites; next: push branch + prbody
done: prbody/8126q-qa f8e7df885 (READY; branch feat/jump-to-commentator-8126 @ 8ac5fcf7a; shots qa-shots/8126q-real cbe56c94b) 2026-12-23T20:48:00Z
