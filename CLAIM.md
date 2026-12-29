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
