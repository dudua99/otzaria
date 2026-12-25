NOT READY
BELOW THRESHOLD: C1 is implemented and tested, but the day click improves by only -18% in widgets (3,389 -> 2,771 normal, 2,753 weak; 5 launches per side), times within noise; round24 asks for >= 20%. Coordinator decides: the branch is complete; if accepted it can go straight to QA.

Branch: perf/calendar-topbar-btn-tools1b-v2 @ d6d303cb4 (2 commits on upstream/dev 5d1510840). Ignore perf/calendar-topbar-btn-tools1b @ 16a3f5e35: same code, but the numbers in the commit message are swapped, and force-push is not allowed.
PR title: ביצועים: בחירת יום בלוח לא בונה מחדש את כפתורי הסרגל העליון
lib: calendar_top_bar.dart +122/-88 (net +34). calendar_screen.dart (#8113) not touched. Refs #1692.

What was done (notes/btn-tools1b.md step 1, per HANDOVER.md of 99-U8):
- 8 BarButton + the view switcher are kept in the State, keyed on _buttonsInputs = (density, search open, settings open, side panel visible, active side view, calendar view). Google status, dividers and the date text are built as before.
- #8207 rule: _withClose checks "search open" at press time, and every onPressed reads widget.X at press time. No closure in the kept buttons captures CalendarState: the print button used to capture the screen's build-time state. Test: print after 3 day clicks prints the last day.
- After the fix, a day click rebuilds 18 widgets of the top bar: the AppTopBar shell + the date text. The scout's estimate of ~1,800-2,400 was wrong: the 22 AppIconButton (1,254 widgets) are NOT in the top bar. They are the zman alert bells of CalendarTimesPanel (_ZmanCard._bell), which show the new day's times (legit). Keeping them = candidate C3 (the bell closure holds the day's option -> needs a live lookup).

Measurements (real app, Linux profile, Xvfb, v44, probe f1509e686; raw TSV + logs: wip/fix-btn-tools1b-meas):
| action | widgets before -> after (normal / weak) | max frame build weak (warm) |
| calendar select day | 3,389 -> 2,771 / 3,389 -> 2,753 | 23.2 -> 21.8 ms |
| calendar next month | 8,519 -> 7,946 / 8,511 -> 7,939 | 89.2 -> 60.7 ms (noise: 2 cold samples 110/116) |
Reproduce: integration_test/action_probe/tools1_test.dart from prbody/btn-tools1-fix, run_action_probe.sh --count-builds --only 'calendar select day,calendar next month' --runs 5, normal and weak --no-build; base = upstream/dev lib, after = this branch's calendar_top_bar.dart (script measure.sh in wip/fix-btn-tools1b-meas).

Step 2 (other actions, the branch build, weak, 2 launches x (cold + 1 warm), scenario tools1b_test.dart in this prbody): see ACTIONS.tsv t4-t12.
- Over budget: open calendar from the tools, 139 ms max build on weak, 19,794 widgets -> candidate C4. The widget-test attribution of CalendarWidget alone gives 3,735 widgets: 42 cells 58%, top bar 20%. ~16,000 in the app are outside the calendar and not attributed yet -> PARTIAL per btn.md section 8.
- Borderline (45-62 ms, 2 launches only): measurement converter, calendar settings panel, gematria (also 8.4 s CPU after opening).
- Fine: tools launcher, week view, jump to date, times panel, events panel.

Tests: new file 8 tests (4 fail on dev: 8 bar buttons rebuilt per day click in narrow/medium/wide + next month). test/tools/calendar: branch 695 passed / 12 skipped / 0 failed; base 687 / 12 / 0. analyze + format clean; ui_lint: 0 new, baseline unchanged.
Conflicts: merge-tree against all 38 open PRs: no new conflict. #8156 edits the lines right after the buttons, so the trailing Row stays in build untouched.
Ledgers: FILES.tsv 52 files: 2 yes, 4 partial, 46 no -> continue from lib/tools/calendar/bloc/calendar_state.dart. ACTIONS.tsv 12 rows.
No visual change (the same widgets with the same values) -> no screenshots needed.
