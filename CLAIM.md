claim: qa-btn-click300
by: worker 99-U1
started: 2026-12-24T11:05:45Z
plan: independent QA + 2 required corrections of perf/first-click-now-btn-click300 per notes/btn-click300-qa.md + QA.md
instructions: QA.md + notes/btn-click300-qa.md + notes/round24.md + notes/btn.md
wip: wip/qa-btn-click300 3ca397146 (on top of perf/first-click-now-btn-click300 f085b0eda)
done so far (2026-12-24T11:12:29Z):
- correction 1 (pane off -> dev BookGridItem with onBookDoubleTap) and 2 (kDoubleTapMinTime countdown, Timer like Flutter: test pointer timestamps are zero) written
- QA finding: pane on, Shift+double selected a range / Ctrl+double moved anchor+order (dev: nothing) -> FirstTapNow.waitIf: selection clicks wait like dev; static waiting count keeps cross-card order (test 'rapid modifier clicks')
next: tests (library_search_result_links_test + library_multi_select_open_test), related suites on branch+base, merge #8046, probe/xdotool
