claim: 2026-12-22T07:57:09Z worker U7
what: QA of OPEN PR #8025 (fix/plugin-permissions-dialog-fixed-size-7943 @ 1ef941da9) per QA.md
instructions: QA.md + notes/7943.md + prbody/7943-fix
2026-12-22T08:07:06Z progress:
done so far: fail-on-base confirmed (new test 3 fail/1 pass on 61a147647); probes 360x640/640x360/800x300/1280x720/1536x864, textScale 1/2, long name, 0/8 perms: button rect identical, no exceptions (no commit)
running: flutter test -j 1 test/plugins + settings_plugins_responsive on branch (/home/user/otzaria) and base (/tmp/w/base)
next: counts, analyze/format/ui_lint, merge-tree vs open PRs, prbody/7943-qa
2026-12-22T08:22:27Z done: prbody/7943-qa 2b197c3766e4d4de5a3d183abc8dd036a783e041
