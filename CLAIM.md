2026-12-16T16:48:11Z worker 00-E: fix 7323f per FIX.md + notes/7323f.md (page-shape tab takes focus on activation) -> prbody/7323f-fix
wip: wip/fix-7323f (none yet)
instructions: FIX.md + notes/7323f.md
next: setup, reproduce
2026-12-16T17:00:15Z progress: wip: wip/fix-7323f 2ac34eb79
instructions: FIX.md + notes/7323f.md
done so far:
- commit 1 test (group 'issue #7323' in test/tabs/reading_screen_text_input_focus_test.dart): view unfocused event, then switch to tab 1; regular view passes on dev, page-shape fails (primaryFocus stays Root Focus Scope). Needs apt libgtk-3-dev for flutter test native build.
- commit 2 fix in text_book_screen.dart post-frame callback: page-shape no longer returns early; goes through same guards + requestTabContentFocus (SimpleTextViewer requester), no outer-node fallback. File test 22/22.
- root cause: 0c476e1ec page-shape early return; reading_screen skips when _viewBlurred (7de8d5af6)
next: base check with _viewBlurred gate disabled (../base), related suites branch vs base, analyze/format/ui_lint, merge-tree open PRs, prbody
2026-12-16T17:03:44Z RUNNING: related suites (114 files, /tmp/related.txt = tests importing text_book_screen/reading_screen + test/tabs + page_shape + plugin focus) with 'flutter test -j 1 -r expanded' on branch and ../base; logs /root/suite-branch.log /root/suite-base.log
2026-12-16T17:20:05Z done: prbody/7323f-fix edd4205e5b0159d496da831d3d5ea42bcc884f5d (WINDOWS-LOCAL-RECHECK, branch fix/page-shape-tab-focus-7323 @ 2ac34eb79)
