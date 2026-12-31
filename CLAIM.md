claim fix-regress31
start: 2026-12-31T14:06:42Z
worker: 00-D
plan: list PRs merged into dev since 28.12 (git log --merges upstream/dev), review behaviour changes, prove regressions with tests parent-vs-dev
instructions: WORKER.md + notes/dec31.md section regress31
wip: wip/fix-regress31
next: list merges
heartbeat: 2026-12-31T14:07:05Z 97 first-parent commits on dev since 28.12 (upstream/dev aa70ad07f) split in 3 lists, reviewed by 3 parallel agents; next: collect proven regressions
heartbeat: 2026-12-31T14:22:42Z (loop, 3 review agents running)
done: prbody/regress31-fix 2acd706ac (READY fix/toc-comma-literal-words-8327 @ 4d59ecfef) at 2026-12-31T14:34:55Z
