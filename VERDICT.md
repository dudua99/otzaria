PARTIAL
Scout + measurement, no branch, no PR: every measured action of the area is inside the budget on weak by the trusted UI numbers (max_build_ms, lag_run_ms; notes/btn.md section 11), and the one candidate (change of a shortcut, 11,825 widgets) needs a change of a shared widget for a rare action (see "next").
Base: upstream/dev 6bd20bed1. Probe: perf/action-probe-btn f1509e686 (>= 68c650bb3), real library v44 + index, Linux profile build, Xvfb. Worker 99-U8.
Scenario: settings2b_test.dart (in this branch; put it in integration_test/action_probe/). 12 actions, a text book (בראשית) open behind the settings.

## Commands (reproduce)
  tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/settings2b_test.dart --cpu normal --data real --runs 5 --warm 2 --count-builds --only 'shortcut change,books list open,report dialog open' --out before-normal.tsv
  tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/settings2b_test.dart --cpu weak --data real --runs 3 --warm 1 --out before-weak.tsv
  tool/perf_probe/run_action_probe.sh ... --cpu normal --runs 1 --warm 1 --count-builds --only 'shortcuts tab open,shortcut change,shortcut change no book,settings switch per-book' --out tab-normal.tsv
Tables: TABLE-weak.md, TABLE-normal.md; ledger rows m1-m12 in ACTIONS.tsv.

## Measured (median; weak = 3 launches, normal = 5 launches for m2/m5/m7, else 1-2)
| action | widgets built | weak max build ms (cold/warm) | weak content ms (cold/warm) | verdict |
|---|---|---|---|---|
| shortcut change (one entry chosen in a shortcut menu) | 11,825 | 32 / 28 | 151 / 145 | candidate, not fixed (next N1) |
| same, no book open | 10,296 | 24 / 19 | 151 / 133 | reader share = 1,529 widgets |
| shortcuts tab open (btn-settings1's) | 5,981 | 72 / 80 (one cold 384) | 202 / 214 | btn-settings1 |
| books list open (מערכת > הצג רשימה) | 5,671 | 32 / 20 | 162 / 146 | fine |
| books list typing | - | 6 / 4 | 239 / 236 | fine |
| report dialog open (אודות) | 5,120 | 17 / 49 | 571 / 242 | app code fine; cold wait is engine side (N3) |
| dynamic shortcut dialog open | - | 23 / 20 | 156 / 149 | fine |
| library setup dialog open (אפשרויות מיקום > מתקדם) | - | 8 / 11 | 123 / 136 | fine |
| create backup (צור כעת) | - | 33 / 16 | 446 / 228 | fine (async I/O, fresh data root) |
| restore menu | - | 6 / 6 | 124 / 114 | fine |
| reset settings dialog (cancelled) | - | 6 / 6 | 108 / 100 | fine |
| switch row (per-book, settings_card.dart) | 8,224 | 19 / 18 | 166 / 171 | btn-settings1 (the tab + reader behind) |
Reaction/content include ~100-150 ms of software raster per frame here (no GPU); ui_block_ms on weak is mostly throttling/wait, not own work.

## Candidates looked at
| # | what | number | verdict |
|---|---|---|---|
| C1 | Changing ONE shortcut rebuilds 11,825 widgets: the whole shortcuts tab (47 tiles, 5,981), the open reader behind the settings window (1,529: 35 ReaderLineBlock/SmartTextWidget + toolbar), and ~4.3k of chrome/library buttons with tooltips (67 other BlocBuilder<SettingsBloc>). | normal UI block 49 / 58 ms, weak max build 32 / 28 ms (inside the 50 ms must) | NOT fixed: every tile's menu list ("used by others" filter) really changes, so only building the list when the menu opens saves the tiles; AppDropdownField computes the menu min width from `entries` (app_dropdown_field.dart:118), so lazy entries change the menu width -> quality risk, needs a widget API change; rare action. -> next N1 |
| C2 | Any SettingsState change rebuilds the whole reader: `BlocBuilder<SettingsBloc, SettingsState>` without buildWhen at lib/text_book/view/text_book_screen.dart:985; its own builder uses settingsState only for LoadContent (fontSize, defaultRemoveNikud), but descendants read `context.read<SettingsBloc>().state` in build (e.g. text_book_screen.dart:3707 fontFamily/fontBold/lineHeight) and rely on it. | 1,529 widgets for בראשית per settings change | NOT fixed: needs an audit of every settings read under the reader (narrowing without it = stale text). -> next N2 |
| C3 | Report dialog first open: 414 ms normal / 571 weak vs warm 162 / 242. Local timestamps (report-dialog-cold-timestamps.txt, never committed): bloc + push at +29 ms, collection done at +113 ms, Dart event loop free (timer at +39 ms), but the first frame BEGINS only at +455 ms; warm: frame begins at +29 ms. | ~425 ms before the first frame, Dart idle | engine/raster side (software GL, first frame of that route), not app code. -> N3: check on a real weak PC with a GPU |
| C4 | Books list: one row per library book built in initState on every open | weak build 20-32 ms | fine |
| C5 | After launch the app is not quiet for the first ~1-2 minutes (cpu ~2 s per 15 s window with 1 frame) | early actions only | btn-idle (launch), not this area |

## Next
- N1 (shortcuts editor, rare action, only if wanted): build the shortcut menu list when the menu opens, keep the min width from the full list in AppDropdownField (one optional `entriesBuilder`), then each tile rebuilds only when its own value changes and the parent only when the configured set or a dynamic-shortcut conflict changes. Expected: 11,825 -> ~4.5k widgets. Count test: rebuilds of ShortcutDropDownTile after one change = 1.
- N2 (every settings switch, all users): audit `context.read<SettingsBloc>()` in build under text_book_screen.dart:985 and give that BlocBuilder a buildWhen of the fields the reader really shows (+ shortcuts for the toolbar tooltips). Same question for lib/library/view/library_browser.dart:1124 (search bar, no buildWhen; outside #8046's hunks? check).
- N3: measure the first open of the report dialog on a real Windows PC.
- Files: FILES.tsv yes 3, part 12, no 127. Continue from lib/settings/dialogs/change_location_dialog.dart, safer_mode_password_dialog.dart, color_picker_dialog.dart, hidden_books_picker_dialog.dart, lib/app_report/view/widgets/*, lib/update/*, lib/android_update/* (Android-only, no emulator here).
- Not measured: update check (needs network; api.github.com is blocked here), books-list CSV export and backup export/restore from file (native file dialogs), sending a report.
