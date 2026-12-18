claim qa-7665r3 by worker 00-B, 2026-12-18T14:23:10Z
doing: independent QA per QA.md of prbody/7665r3-fix (branch feat/reader-forward-next-to-back-7665-r2 @ e1a298944)
instructions: QA.md + notes/7665.md
wip: wip/qa-7665r3 (none yet)
done so far: -
next: setup flutter, check out branch, reproduce
2026-12-18T14:36:30Z heartbeat
done so far: flutter 3.50.1 + libgtk-3-dev; branch e1a298944 test/pdf_book/pdf_page_keys_test.dart 33/33 pass; code review: fold threshold only (keepFoldedItemsIf), ok so far
next: fail-on-base (worktrees ../base3 = d03495da6 + branch test file, ../basedev = upstream/dev), related suites, analyze/format/ui_lint, merge-tree
2026-12-18T14:45:41Z running related suites (223 files from /tmp/suite.txt = grep -rlE 'app_top_bar|reader_nav_center|AppTopBar|ReaderNavCenter|pdf_book|responsive_action_bar|ResponsiveActionBar|text_book_screen|ui_lint' test) on branch and on d03495da6, -j 1, detached
done so far: fail-on-base OK: new test 0/2 on d03495da6 (field not hittable at 252), 2/2 on branch, 2/2 on upstream/dev (reference); pdf_page_keys_test branch 33/33, base 31/2 fail
next: compare suite counts, analyze/format/ui_lint, merge-tree vs open PRs, write prbody/7665r3-qa
heartbeat: 2026-12-18T15:00:44Z (loop)
heartbeat: 2026-12-18T15:15:47Z (loop)
done: prbody/7665r3-qa 6b5c78a77 (2026-12-18T15:27:17Z) — NOT READY: fold threshold uses center estimate with trailing at minimum; folds forward at 424–472 where round 2 had it inline with field 72–94
