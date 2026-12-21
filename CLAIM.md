claim fix-7074i
time: 2026-12-21T10:58:35Z
worker: 99-U9
what: 7074i — change nav-rail toggle icon to panel_right contract/expand on feat/nav-rail-toggle-6996v4 (FF only)
instructions: FIX.md + QUEUE line 7074i + notes/6996v4.md
wip: wip/fix-7074i (not yet)
next: read code, change icon, tests

update 2026-12-21T11:10:27Z:
wip: wip/fix-7074i 1b49d43f4
done so far:
- test 9df06dc1a fails on 49b44b8a2 (expects panel_right_contract_20 / expand_20), passes after fix
- fix: custom_title_bar RtlIcon(panel_left_contract/expand_20_regular) + RtlIcon map entries
next: related tests branch vs base (running), ui_lint, real-app shots per SHOTS.md, prbody
