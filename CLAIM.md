claim: qa-speed81
time: 2027-01-01T17:47:32Z
worker: 00-E (scheduled run)
will: independent QA of prbody/speed81-fix, branch perf/tabswitch-0101 @ 9959769642
instructions: WORKER.md 2a + QA.md + notes/jan01.md speed81 (rules speed43-45, 11:10Z)
wip: wip/qa-speed81 (none yet)
next: setup flutter 3.50.1, check fail-on-base of the 3 counting tests, read diff
2027-01-01T17:59:04Z progress:
wip: wip/qa-speed81 8b0c46fbe
done so far:
- fail-on-base: 3 new tests fail on 0b92e019e (4 builds), pass on branch
- FINDING: real TabsBloc switch (TickerMode from currentTabIndex, like ReadingScreen) -> PdfBookScreen 4 builds / 3,952 widgets on BOTH base and branch: the _isShown BlocListener setState (pdf_book_screen.dart ~4625) rebuilds it anyway. Only the extra didChangeDependencies is saved. PdfCommentatorsTabScreen saving is real: 2,738 -> 50 widgets (2 round trips).
- pushed QA commit on perf/tabswitch-0101: comment + test name corrected (no logic change)
next: related tests branch vs base (test/pdf_book test/tabs attached_external_links), merge-tree vs dev + open PRs, write prbody/speed81-qa
heartbeat: 2027-01-01T18:14:16Z (loop, related tests running: /work/suite.sh)
done: prbody/speed81-qa a82e9cb (2027-01-01T18:19:00Z)
