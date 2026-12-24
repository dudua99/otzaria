PARTIAL
No branch (nothing implemented). btn-tools1 scout of the calendar's daily actions; the measuring tree is upstream/dev 6bd20bed1 + probe perf/action-probe-btn f1509e686 + a local attribution patch (action_probe.dart.local in this prbody: per-frame build durations, bursts, widgets/ms inside named subtrees; never committed).

Measured (real app, Linux profile, Xvfb, library v44, normal, 1 launch x 5 samples per action; raw: wip/fix-btn-tools1 @ d67e0a4 base1/burst1/sub1/sub2):
| action | widgets built | frame-1 build (normal) | sum of frame builds |
|---|---|---|---|
| calendar next month | 8,519 | 43-69 ms | 61-92 ms |
| calendar previous month | 8,313 | 50-72 ms | 76-98 ms |
| calendar select day | 3,659 | 20-32 ms | 25-43 ms |
Weak not measured (no time left in this run).

Attribution (subtree counts by nesting of the build timeline; LayoutBuilder content is built at layout time, so Builder/LayoutBuilder rows overlap):
- next month frame 1 (8,221): the new month grid (AnimatedSwitcher + 48 HoverableDayCell) 3,692 widgets / 23-31 ms = the month itself. The grid gets a new key on purpose: the old month fades out while the new one fades in; reusing the elements would remove that animation -> rejected (quality). Top bar AppTopBar 547 + 20 AppIconButton 1,140 + BarButton 614; side panel 608 (times 364 legit: new day; events 233).
- select day (3,659): the grid is already narrow (buildWhen + context.select: 2 cells, 58 widgets) thanks to #8162. The rest is the screen BlocBuilder (calendar_screen.dart:300, no buildWhen) rebuilding the top bar (shows the selected date: calendar_top_bar.dart:221/270) with its 22 AppIconButton (1,254 widgets) and 10 BarButton (614), and the side panel 528 (times 284 + events 233: both show the selected day -> legit).

Candidates (next):
- C1 (best): on a day click only the date text of the top bar changes, but every top-bar button is rebuilt (~1,800-2,400 of 3,659 widgets, ~50-65%). Options: a buildWhen on the screen BlocBuilder plus a BlocSelector for the date label inside CalendarTopBar, or pass the top bar only the fields it reads. calendar_screen.dart is held by #8113 (19 lines, print); calendar_top_bar.dart is free. Needs: count test (AppIconButton builds on selectDate), equality of the bar in all three widths (narrow/medium/wide), jump-to-date search state (_pendingJumpDate in didUpdateWidget).
- C2: next month frame 1 is over 50 ms on normal; after C1 the grid (~45%) remains: per-cell cost ~77 widgets (hidden add button IconButton+Tooltip ~40 of them). Lazy add button rejected: it is keyboard-focusable while hidden.
- Not measured: open calendar from tools, week view, jump to date, settings/events/times panel toggles, print dialog (held by #8113), tools/view launcher, measurement converter, gematria.

Ledgers: FILES.tsv 52 files: 1 yes, 4 partial, 47 no -> continue from lib/tools/calendar/bloc/calendar_state.dart. ACTIONS.tsv: 3 of 208 handlers (grep count over the 4 directories) measured.
Scenario: tools1_test.dart (this prbody), run with run.sh.
