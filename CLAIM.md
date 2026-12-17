claim qa-4394f
2026-12-17T09:13:26Z worker 00-B: independent QA per QA.md of prbody/4394f-fix (branch feat/commentary-marker-spacing-4394f head eee79591b)
instructions: QA.md + notes/4394f.md
wip: wip/qa-4394f (none yet)
next: setup flutter, fetch branch, run fail-on-base
2026-12-17T09:22:21Z progress: flutter 3.50.1 + libgtk-3-dev installed; fail-on-base OK (new tests on dev e0293da15... wait base=upstream/dev: 10 fail/5 pass).
next: suites branch vs base (-j 1 test/book_common test/widgets/smart_text test/text_book test/printing), review regressions, analyze/format/ui_lint, merge-tree.
2026-12-17T09:27:28Z progress: analyze/format/ui_lint clean, merge-tree clean (no new conflicts vs 51 open PRs). Finding: table contradicts Bshlomecha 7.12 (notes/4394-input.md, notes/4394d.md item 2): "מג"א מרובע, ט"ז רש"י" — branch has ט"ז square, מג"א Mekorot. Plan: QA commits (test + fix) swap MA/TZ and forced ש"ך/סמ"ע; BH/ST pair → open decision; re-shoot oc/yd/cm per SHOTS.md -> qa-shots/4394f-real2.
next: wait suites (/tmp/suite_*.log), commit swap, shots env.
2026-12-17T09:38:18Z progress: QA commits on local branch qa-swap (worktree /home/user/qa2): 2e4f5fff5 test + c7a1d5b04 fix (MA/ש"ך square, TZ/סמ"ע Mekorot); related tests +781 -0. Pushing to wip/qa-4394f. next: scan, suites, shots real2
2026-12-17T09:43:38Z progress: global scan v42 with swap = 0 collisions; table 17 square rows / 68,530 (35%). Running: final suite in /home/user/qa3 (qa-swap c7a1d5b04) -> /tmp/suite_final.log; base suite /home/user/base; real AFTER shots build /home/user/qa2 (/tmp/shots/run_after.sh). next: real2 shots push, BODY/VERDICT, push commits to feat/commentary-marker-spacing-4394f
heartbeat: 2026-12-17T09:58:52Z (loop)
heartbeat: 2026-12-17T10:13:55Z (loop)
2026-12-17T10:23:46Z done: prbody/4394f-qa 9091e927b (READY; pushed 2e4f5fff5+c7a1d5b04 to feat/commentary-marker-spacing-4394f, head c7a1d5b04; shots qa-shots/4394f-real2 cb1c622ea)
