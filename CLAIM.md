time: 2027-01-01T03:27:16Z
worker: 00-C
claimed: 2027-01-01T03:27:16Z speed52 perf (open a book from library/find/link/bookmark/history)
instructions: WORKER.md + FIX.md + notes/jan01.md speed52 (rules speed43-45) + notes/dec31.md + notes/round29.md perf29
wip: wip/fix-speed52 (none yet)
next: read older TABLE.tsv of speed*/perf*, set up flutter
2027-01-01T03:34:13Z progress
done so far: older TABLE.tsv read (speed35 covered library/find-ref/search result opening: no win; perf30-first2 first opening). flutter 3.50.1 in /opt/flutter, branch perf/openbook-0101 on upstream/dev 1c6c0fe91
scope of this unit: the entry points NOT covered by speed35: link, bookmark, history (what each does before the tab opens: saves, DB reads, history captures, rebuilds)
next: code read of TabsBloc._onOpenOrFocusTab / bookmark_screen._openBook / history_screen._open / html_link_handler; count saves+captures in a bloc test
2027-01-01T03:40:44Z progress
wip: wip/fix-speed52 725434dc1 (test 4591f623a fails on dev 2!=1, fix 725434dc1: TabsBloc._resolveTextTabLocationTitle goes through TextBookTab.ensureLocationTitle -> one breadcrumb read instead of two when the same book is already open: link / find-ref). tabs_bloc_test 166/166
next: related tests (test/tabs test/history test/navigation test/bookmarks test/find_ref test/text_book) branch vs base worktree /home/user/base, analyze, ui_lint, merge-tree vs open PRs, prbody with TABLE.tsv
2027-01-01T03:45:08Z progress
final branch: perf/openbook-0101 @ 7d5c0d53a (test moved to NEW file test/tabs/bloc/tabs_bloc_location_title_reads_test.dart, because open PR #8342 splits tabs_bloc_test.dart and conflicted); merge-tree vs 65 open PRs: no new conflict
running: related tests -j 1 (test/tabs history navigation bookmarks find_ref text_book + 23 files that use OpenOrFocusTab/ensureLocationTitle) branch=/home/user/otzaria (same lib) log /tmp/w/branch.log, base=/home/user/base log /tmp/w/base.log; script /tmp/w/run.sh <dir> <log>
next: compare counts, prbody/speed52-fix with TABLE.tsv
2027-01-01T04:03:38Z heartbeat: related tests still running (branch +4951 ~7 -1, base +4594 ~7 -2 so far; only failure = root-only navigation_repository_test on both + the new test on base); TABLE.tsv drafted
2027-01-01T04:29:57Z heartbeat: related tests still running (branch +8271 ~8 -1, base +8250 ~8 -2)
2027-01-01T04:39:03Z done: prbody/speed52-fix 399fcddc6 (READY, branch perf/openbook-0101 @ 7d5c0d53a)
