claim: fix-split32a
time: 2026-12-31T15:27:14Z
worker: 00-C
what: split32a refactor per notes/dec31.md split32 + split31d + round29.md split29 rules. Branch refactor/split32-a.
instructions: FIX.md + notes/dec31.md (split31, split31c, split31d, split32) + notes/round29.md split29 rules
wip: wip/fix-split32a (not yet)
done so far: claimed
next: pick up to 3 longest lib files not touched by open PRs nor split31a-e

progress 2026-12-31T15:28:37Z:
base: upstream/dev 7c7efc06c
files (73 open PRs checked 15:35Z, none touches these; not taken by split31a-e): lib/tools/tikkun_korim/view/tikkun_korim_screen.dart (1087), lib/plugins/view/plugin_webview_host.dart (1087), lib/book_common/utils/link_anchor_markers.dart (1080)
next: read files, plan moves, one commit per new file on wip/fix-split32a

takeover: 2026-12-31T17:30:13Z from ca1c97b1f by worker 00-F (stale, no heartbeat 75 min, no wip)
instructions: FIX.md + notes/dec31.md (split31, split31c, split31d, split32) + notes/round29.md split29 rules
next: verify file choice vs split32b/c and open PRs, then moves
heartbeat: 2026-12-31T17:35:56Z
wip: wip/fix-split32a (branch refactor/split32-a on dev 7c7efc06c)
done so far:
- a453a89fb link_anchor_markers.dart -> link_anchor_commentator_styles.dart (commentator variants table, hidden-on-base, style index, _titleMatches; old file exports it). test/book_common 683 pass.
- (committing) tikkun page indicator -> view/widgets/tikkun_page_indicator.dart (_PageIndicator renamed TikkunPageIndicator + super.key; ui_lint baseline entry path moved). test/tools/tikkun_korim 589 pass.
- plugin_webview_host.dart: leave (one security mixin, 360-line initPluginHost, tests read the file as text by path).
next: tikkun top bar + selectors as part/extension, then split_check, analyze, fork CI probe tmp/split32a-probe vs dev run of tmp/split32b-dev (same 7c7efc06c), Xvfb start check
heartbeat: 2026-12-31T17:45:29Z
- branch refactor/split32-a @ b056ab54e: a453a89fb link_anchor commentator styles; 83f740ba7 TikkunPageIndicator (+baseline path); b056ab54e tikkun selectors part/extension (top bar stays: setState not allowed in extension)
- split_check: MISSING 5 = the _PageIndicator rename lines only; names 43->43; ref counts equal; flutter analyze clean
- CI: probe run 53010803506 (tmp/split32a-probe, workflow_dispatch) vs dev run 53003773424 (tmp/split32b-dev, all success)
- running: Xvfb start check integration_test/start_split_test.dart (local) in /home/user/app
next: wait CI, dev start check, merge-tree open PRs, TABLE.tsv + prbody/split32a-fix
heartbeat: 2026-12-31T17:53:00Z waiting CI 53010803506; Xvfb start check branch == dev (0 errors); merge-tree 75 open PRs + split32-b: no new conflict
done: prbody/split32a-fix 2dbc7b965330457ae626de5f7278df4660d6f8f5 (READY, refactor/split32-a @ b056ab54e) 2026-12-31T18:13:04Z
