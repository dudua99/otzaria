claim: fix-7922
worker: U10
started: 2026-12-21T12:13:35Z
instructions: FIX.md + notes/7922.md + notes/in/7922.md
wip: wip/fix-7922 (none yet)
next: read notes, write failing tests
wip: wip/fix-7922 ee2f1520c (final branch feat/tools-group-leave-on-background-tap-7922 @ 47f194040 = same + comment wording)
done so far:
- failing test 83c406e80 (test/tools/plugin_group_launcher_test.dart "a tap on the empty background leaves the folder"), fix: GestureDetector(onTap: activeGroup==null?null:_leaveGroup) around grid area
next: related tests branch vs base running (test/tools/ + 5 files), merge-tree, ui_lint, real shots (behavior only - probably not needed), BODY/VERDICT
heartbeat: 2026-12-21T12:16:54Z
heartbeat: 2026-12-21T12:26:41Z (related tests running)
done: prbody/7922-fix 69e22b2e381da1bd885a65b6e70cb55549b4d95b (branch feat/tools-group-leave-on-background-tap-7922 @ 47f194040) 2026-12-21T12:44:49Z
