claim: fix-split29d 2026-12-29T12:39:17Z
worker: 99-U7
instructions: notes/round29.md (split29 rules)
skip: system_settings_tab.dart + shortcuts_settings_tab.dart (open PR #3036 touches both)
next: split lib/theme/app_fonts.dart, lib/tools/calendar/widgets/calendar_times_panel.dart on refactor/split-d-2912
---
2026-12-29T12:41:40Z
wip: wip/fix-split29d e0e602dda (3 commits on upstream/dev 26b643ca2: app_fonts.dart 1632 -> 1130; font_models.dart, sfnt_font_coverage.dart, system_font_family_accumulator.dart)
renames: _sfnt{SupportsHebrew,Scripts,SupportsTaamim,MapsSpace,CoversAny,Category} -> sfnt* (top-level); _FontFaceInfo -> SystemFontFaceStyle; _FamilyAccumulator -> SystemFontFamilyAccumulator; _faceKey -> systemFontFaceKey; _splitFaceKey -> splitSystemFontFaceKey
done so far: dart analyze lib/theme clean, format clean, split_check: only renames/static-drop/formatter rewraps
next: flutter analyze whole project, ref counts, full test branch vs base (shards), Xvfb start; then calendar_times_panel.dart (not started)
---
2026-12-29T12:47:07Z
wip: wip/fix-split29d 9c1813b56 (5 commits: app_fonts x3, calendar_times_panel x2 -> calendar_time_entry.dart, zman_card.dart)
done so far: split_check explained, ref counts equal, ui_lint 0 new
running: flutter analyze + flutter test -j 3 on 206 test files (calendar|fonts) branch then ../base (upstream/dev)
next: results -> TABLE.tsv, VERDICT, prbody/split29d-fix; full suite + Xvfb start left for QA/next run if time runs out
---
2026-12-29T12:59:43Z
running: full flutter test -j 2 on branch (/tmp/fullb.log) and upstream/dev (/tmp/fullbase.log) in parallel. Re-run: flutter test -j 2 in each tree.
done: analyze whole project clean; calendar+font tests 206 files: branch 4643/~24/-1 = base 4643/~24/-1 (same env failure plugin_bridge_adapter_test protected-file, root)
heartbeat: 2026-12-29T13:14:45Z (loop)
