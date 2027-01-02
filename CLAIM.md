claim: fix-speed97
worker: 00-C
time: 2027-01-01T23:27:15Z
instructions: FIX.md + notes/jan01.md section speed97 + notes/round29.md perf29 rules
what: setState and wide listeners of TextBookScreen on app switch, minimize, side panel open/close, shortcuts (speed81 rules)
wip: -
done so far: -
next: read code path
heartbeat: 2027-01-01T23:40:14Z
done so far:
- probe (widget test, windows platform, ReaderRig): app switch / minimize: TextBookScreen 0 builds (only Flutter's Focus widgets, 51 per round trip). Ctrl+F, Esc: 0.
- nav pane open/close: whole top bar rebuilt (445 of 1,335 at 800px overlay; 445 of 2,694 at 1400px push) + TextBookScaffold subtree (493 at 800px) though neither reads showLeftPane
next: count test (AppTopBar/TextBookScaffold builds on ToggleLeftPane), then: shouldRebuildReader ignores showLeftPane; NavSidePanel + toggle button select showLeftPane in Builders with hoisted children
heartbeat: 2027-01-01T23:44:52Z
wip: wip/fix-speed97 c0e533e36 (branch perf/textscreen-0102 on dev d568bacbf)
done so far:
- 380beec2c count test test/text_book/view/text_book_nav_pane_toggle_rebuild_test.dart (3 fail on dev: topBar 2, reader 2)
- c0e533e36 change: shouldRebuildReader ignores showLeftPane; toggle button + NavSidePanel use context.select; pane/main content hoisted. probe: 800px open 1335->408, close 1211->200; 1400px open 2694->1767, close 2570->1559; top bar 445->36
running: related suite (410 files: test/text_book + importers) -j 1 on fix (/work/fix) and base (/work/base @380beec2c); script /work/run_suite.sh <wt> <name>, list /tmp/suite.txt
next: compare counts, analyze/ui_lint, merge-tree vs open PRs, TABLE.tsv + BODY + VERDICT
heartbeat: 2027-01-01T23:59:47Z (loop)
heartbeat: 2027-01-02T00:14:49Z (loop)
heartbeat: 2027-01-02T00:29:52Z (loop)
done: prbody/speed97-fix 5051f72ab (branch perf/textscreen-0102 @ eb9db56b3) 2027-01-02T00:33:23Z
