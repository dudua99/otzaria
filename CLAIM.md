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
