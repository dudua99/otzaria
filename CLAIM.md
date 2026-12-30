claim: qa-swap5994
started: 2026-12-30T10:10:25Z
worker: 99-U10
instructions: QA.md + notes/pal30.md section swap5994-qa
plan: independent QA of prbody/swap5994-fix
wip: none (QA writes tests only; scratch)
done so far:
- fail-before: new test fails on dev (1171/1493/1596), passes on branch 3/3 (Flutter 3.50.1, libgtk-3-dev needed)
next: own scenario tests (start at 0x0, one dim 0, DPR/textScale change, keyboard rebuild count, constraints<size, semantics/focus, cost while minimised)
heartbeat: 2026-12-30T10:19:46Z
done: found+fixed plugin theme.changed density from View size while minimised: test c8f41461d (fails on 3f7c6826b, passes on dev), fix 483203ac9 pushed to fix/layout-swap-5994
own scenarios OK: start 0x0, one dim 0, DPR/textScale restore, keyboard insets rebuilds = dev, rotation, dialog/focus/semantics, minimised cost = dev
next: related suites branch vs dev, analyze/format/ui_lint, merge-tree open PRs, prbody
heartbeat: 2026-12-30T10:23:32Z
done: prbody/swap5994-qa (branch head 483203ac9)
