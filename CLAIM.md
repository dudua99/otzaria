claim: fix-7664r3
started: 2026-12-19T17:00Z (worker 00-A)
instructions: FIX.md + QUEUE line 7664r3 (PR #7709 round 3, Nathaniel-260 19.12 16:47Z)
wip: wip/fix-7664r3 b83714837
done so far:
- e4fb12c48 test (fails on 524371aa6: switch tile 168 icon missing / switch beside text)
- b83714837 fix: SettingsSwitchTile < 220 -> stacked column layout, icon kept, switch under text (actionsUnderText), disabled greyed
- targeted tests 15/15 pass; merge-tree vs upstream/dev clean
next: related tests branch vs 524371aa6 (flutter test -j 1 test/settings test/text_book/view/page_shape test/design_system test/widgets test/plugins/view test/tools test/text_display), ui_lint, real shots per notes/linuxshots/SHOTS.md (200/232/252/300 light+dark, before 524371aa6 / after), prbody/7664r3-fix
