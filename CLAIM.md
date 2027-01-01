claim: 2027-01-01T08:23:07Z fix-speed65 by worker 00-B
item: speed65 perf per notes/jan01.md (opening a search result and going back to the results). Base: head of #8678 (perf/round-0101). Branch perf/resultopen-0101
instructions: notes/jan01.md speed43-45 rules + speed64-66, WORKER.md
next: read older TABLE.tsv (search related), set up flutter, counting test
heartbeat: 2027-01-01T08:28:02Z
done so far:
- base perf/round-0101 @ 35ffe1b87; flutter 3.50.1 in /opt/fl; pub get ok
- read speed49 (results open/back: preview anim builds removed; tab hide/show 6/18 widgets) and speed35 (book open from a search result ~230 ms, measured) -> not measured again
next: probe test/probe/speed65_probe_test.dart: tap a result (preview off / on + open button), count rebuilt widgets on the search side and the TabsBloc events; preview->reader double content load?
heartbeat: 2027-01-01T08:33:52Z
wip: wip/fix-speed65 fb4a0eefd (test 7dd0b80f2 fails on base: 20 handle builds; fix fb4a0eefd)
- probe test/probe/speed65_probe_test.dart (local, not committed): click with preview 560 -> 408 widget builds; preview off: tap 32/12 builds, hide/show 3 -> nothing to remove
next: preview -> open in reader: is the content loaded twice? related tests branch vs base, analyze, ui_lint, merge-tree, BODY/VERDICT/TABLE
