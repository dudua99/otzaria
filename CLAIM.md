claim fix-8073b 2026-12-23T06:46:34Z
worker: 99-U7
will do: notes/pr23.md section 8073b (confirm dialog when disabling/uninstalling a plugin with open tabs, on PR #8073 branch)
instructions: FIX.md + notes/pr23.md section 8073b
wip: wip/fix-8073b (not yet)
next: read PR branch, find plugin disable/uninstall code
--- 2026-12-23T06:58:52Z
wip: wip/fix-8073b 978042b9a (on pr-8073 ce3d2aed8; test 27afd1610 + fix 978042b9a)
done so far: dialog in togglePluginEnabled + batch disable (tools_management_panel) + warning line in both delete dialogs; 12 new tests + 3 panel tests pass
next: prove tests fail on 27afd1610 (worktree), regression suites, ui_lint, real shots
--- 2026-12-23T07:15:40Z
done so far: tests fail on 27afd1610 (11 fail) and pass on 978042b9a; branch regression 74 files: 1967 pass, only fixture-load "fail"; base run in /tmp/w/base running; format+ui_lint clean; no new conflicts with 26 open PRs
next: real shots (BEFORE=ce3d2aed8, AFTER=978042b9a) with harness from prbody/7883z-shots adapted (togglePluginEnabled + showDeletePluginDialog); then prbody/8073b-fix
heartbeat: 2026-12-23T07:17:54Z (loop; regression suites running: bash /tmp/w/run.sh)
done: prbody/8073b-fix b9695f6fce (branch fix/plugin-disable-open-tabs-warning-8073b @ 978042b9a, shots qa-shots/8073b-real @ 84e95d909) 2026-12-23T07:27:36Z
