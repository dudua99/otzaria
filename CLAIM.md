claim: fix-7664r3
started: 2026-12-19T17:00Z (worker 00-A)
instructions: FIX.md + QUEUE line 7664r3 (PR #7709 round 3, Nathaniel-260 19.12 16:47Z)
wip: wip/fix-7664r3 b83714837
done so far:
- e4fb12c48 test (fails on 524371aa6: switch tile 168 icon missing / switch beside text)
- b83714837 fix: SettingsSwitchTile < 220 -> stacked column layout, icon kept, switch under text (actionsUnderText), disabled greyed
- targeted tests 15/15 pass; merge-tree vs upstream/dev clean
- env for real shots ready (apt CI deps, WPE 2.48.7 + lunar libicu72/libavif15 (pool/universe)/libdav1d6 (pool/universe)/libjpeg62, library v41 + index in ~/.local/share/otzaria)
- shot test: /home/user/shots/integration_test/shots_7664r3_test.dart = prbody/7664-shots REPORT test adapted: widths 300/252/232/200 light, 200/232/252/300 dark
next: related tests running (logs /tmp/cl/branch.log, /tmp/cl/base.log - lost if container dies; re-run cmd: flutter test -j 1 test/settings test/text_book/view/page_shape test/design_system test/widgets test/plugins/view test/tools test/text_display on branch vs 524371aa6); linux build in worktree ../shots; shots before=524371aa6 after=b83714837; then qa-shots/7664r3-real + prbody/7664r3-fix
heartbeat: 2026-12-19T17:19:35Z (loop)
heartbeat: 2026-12-19T17:34:38Z (loop)
done: prbody/7664r3-fix 382e164d1 (branch fix/settings-tile-narrow-stack-7664 @ b83714837, shots qa-shots/7664r3-real @ b00316fef) 2026-12-19T17:49:36Z
