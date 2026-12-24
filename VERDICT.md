PARTIAL
Scout only, no branch, no PR. Read: the settings engine (how a switch is written and what it re-reads); 136 of 142 files of the area NOT read (FILES.tsv "no"). Continue from lib/settings/widgets/settings_card.dart (26 handlers, the switch rows), then lib/settings/shortcuts/dynamic_shortcut_dialog.dart, lib/settings/dialogs/library_setup_dialog.dart, lib/app_report/view/app_report_dialog.dart, lib/settings/services/backup_service.dart.
Base: upstream/dev 6bd20bed1 (code read), real-app count on f5804bbf2 (dev build + one local debugPrint, never committed). Worker 99-U8; the first part of this run went to btn-click300d (prbody/btn-click300d-fix), so ~1 h was left for this unit.

## Ledgers
- FILES.tsv: the 142 .dart files of the area (lib/settings/{dialogs,engine,services,shortcuts,widgets,l10n}, lib/update, lib/android_update, lib/reports, lib/app_report): lines, read yes/part/no, finding. yes 1, part 5, no 136.
- ACTIONS.tsv: 182 handler lines found by grep `onPressed|onTap|onTapUp|onSelected|onChanged|onSecondaryTap|onLongPress|onInvoke|onSubmitted|onReorder|onAccept|GestureDetector|CallbackShortcuts` in those files (one row each, file:line); none measured one by one. (The 332 of notes/btn-areas.md was counted on 4d8293300 with a wider pattern / together with menus; not reconciled.)

## Findings (measured)
| # | what | number | verdict |
|---|---|---|---|
| E1 | Every write into the Hive settings box — by SettingsBloc itself or by any other code that uses `Settings.setValue` (≈60 files) — reaches SettingsBloc as `ExternalSettingChanged` (Hive `box.watch()` reports every key), which re-reads ALL settings (`readSettings`, ~150 getValue) + builds a new state + Equatable compare. | JIT unit harness (flutter test, MemoryCacheProvider): 0.58 ms per event; `readSettings` alone 0.03 ms. | Not a win: real app (dev, normal, examples scenario, 12 actions + 30 s idle): 13 box writes in the whole launch: 8 at launch, 5 during the 12 actions (fixed-page-book-groups, in-book-search-defaults, and key-last-search-typing x3 while typing/submitting a search) and 0 in the 30 s idle (HIVE-WRITES.txt). A toggle = 1 write = 1 re-read (< 1 ms even on weak). Nothing repeats. |
| E2 | Repository methods that write 2 keys (2 box events, 2 re-reads) | updateIndexUpdateMode, updateShortcut only | negligible |
| E3 | No SettingsBloc handler writes twice per event | — | fine |

## For btn-settings1 (outside this unit, seen on the way)
The settings tabs rebuild whole on ANY settings change: `BlocBuilder<SettingsBloc, SettingsState>` without buildWhen at design_settings_tab.dart:172, text_settings_tab.dart:259, system_settings_tab.dart:621, panels/library_settings_panel.dart:151, panels/tools_management_panel.dart:288 (shortcuts_settings_tab.dart:709 has buildWhen). A switch in one tab rebuilds the whole tab content; worth a count there.

## Not done
- No action-probe measurement of the area's own actions (backup, export, reset, shortcuts editor, report dialog, update check), no weak numbers.
- Reproduce E1: test/zz_probe/settings_read_cost_test.dart (in this prbody as settings_read_cost_test.dart; drop it into test/zz_probe/); the write count: add to HiveCache.init after openBox `_preferences!.watch().listen((e) => debugPrint('[hivewrite] ${DateTime.now().toIso8601String()} ${e.key}'));`, build the probe, `run_action_probe.sh --cpu normal --runs 1 --warm 1 --idle 30`, `grep hivewrite <work>/run-1/app.log`.
