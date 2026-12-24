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
progress 2026-12-24T11:22:47Z: commits on wip/qa-btn-click300-clean (0dd9f1ab3 tests fail on f085 5/11, pass on dev; 81ea22d74 fix). Related suites (59 files) running qa vs base. Probe running: /tmp/w/probe/run.sh = scenario library_click_test.dart (folder single click, book single click, book double click open), base then qa, normal x5 + weak x3. Merge with #8046 clean, no other open PR touches the files.
next: collect suite counts + probe medians, xdotool 50 double clicks (regular profile build), push to perf/first-click-now-btn-click300, prbody/btn-click300-qa
heartbeat: 2026-12-24T11:37:49Z (loop)
heartbeat: 2026-12-24T11:52:51Z (loop)
heartbeat: 2026-12-24T12:07:53Z (loop)
heartbeat: 2026-12-24T12:22:56Z (loop)
interrupted: 2026-12-24T12:45Z the 5-hour usage limit stopped the run (12:04Z), its container is gone
next: read the HANDOVER paragraph in notes/btn-click300-qa.md (cloud-notes), then continue with what it lists as left
