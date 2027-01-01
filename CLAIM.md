claim: 2027-01-01T21:23:12Z worker 00-B
item: oldvectors0101 (text for old-format vectors folder)
instructions: FIX.md + notes/jan01.md oldvectors0101 + prbody/firstup0101b-fix
next: read firstup0101b, find text, failing test
2027-01-01T21:29:28Z progress:
- branch fix/old-vectors-text-0101 on upstream/dev d568bacbf, flutter 3.50.4 ready
- texts: settings/panels/semantic_data_panel.dart needsDownload + semantic_search/view/semantic_mode_panel.dart; engine SemanticEngine.vectorsFormat returns 'oxv' for old set
next: flag in SemanticAvailability from RoutingSemanticBackend format check, failing widget test
2027-01-01T21:40:18Z progress:
- wip: wip/fix-oldvectors0101b cee440ad6 (clean 2 commits: test 230fdafaf fails on dev d568bacbf, fix cee440ad6); wip/fix-oldvectors0101 = obsolete first test
- test: test/settings/panels/semantic_data_panel_previous_format_test.dart 2/2 on branch
next: related tests branch vs base (/tmp/w/base worktree), ui_lint, merge-tree, prbody
2027-01-01T21:50:04Z running: related tests on base: /tmp/w/run.sh /tmp/w/base /tmp/w/base.log (branch: +3141 ~15 -5)
2027-01-01T21:57:24Z done: prbody/oldvectors0101-fix bc30a86 (branch fix/old-vectors-text-0101 cee440ad6)
