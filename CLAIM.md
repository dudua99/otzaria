claim: 2027-01-01T07:27:27Z worker 00-A
item: speed63 perf — scrolling a text book with open commentaries on a weak machine. Branch perf/scroll-0101
instructions: notes/jan01.md speed61-63 (rules of speed43-45) + notes/round29.md perf29 rules + notes/round24.md + notes/btn.md 7-12
base: head of #8678 (perf/round-0101)
wip: wip/fix-speed63 (none yet)
next: read older TABLE.tsv (speed52/53/55, perf29, perf30), find a counting test that fails on base
heartbeat: 2027-01-01T07:29:27Z
base: perf/round-0101 = PR #8678 head 35ffe1b87
done so far:
- code read: per-scroll work in commentary_list_base / bloc _onUpdateVisibleIndecies already cached (chipKeys, grouping, links); speed31/perf30-weak/speed36/btn-comm* tables read
- plan: re-measure speed31 scenario (wip/fix-speed31 measure31/reading_test.dart + action_probe_quiet.patch, tools of perf/action-probe-btn) on #8678 head, normal + weak, CPU profile, look for removable work
running: tool/perf_probe/setup_linux_probe_env.sh + fetch_real_library.sh (v44)
next: profile build of reading_test, runs weak/normal, compare with speed31 dev numbers
heartbeat: 2027-01-01T07:34:44Z
- env ready (setup_linux_probe_env.sh, v44 in ~/.cache/otzaria-real-library), profile build of reading_test OK
running: ACTION_PROBE_QUIET_NO_LAG=1 tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/reading_test.dart --cpu weak --data real --runs 2 --warm 2 --no-build --out base-weak.tsv
  (scenario = measure31/reading_test.dart, main() trimmed to ברכות, בראשית scroll + tail בראשית, plus a [PANE] print)
- candidate A: text_book_screen.dart _focusContentAfterFrame (post-frame on every loaded build) runs isContentCovered + isTextInputFocusNode (2 ancestor walks) before the cheap "content already focused" check; reorder = same behaviour (speed31 profile: isTextInputFocusNode ~2%)
done: prbody/speed63-fix 85bcdf6 (SCOUT DONE, no change; data wip/fix-speed63 81fa1e9) 2027-01-01T08:03:37Z
