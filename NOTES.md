# speed45 (worker 00-C, 01.01)
Base upstream/dev ca66bd5a2. Scripts taken from wip/fix-idle32 + make_session3.py (book+pdf+calendar tabs) + run_idle3.sh.
build: measure/build.sh <worktree>; instrumented tree = measure/apply.sh on a copy (never commit).
run: measure/run_idle3.sh <bundle> <out.json> <0|1|2 current tab> launch:60,idle:600,hidden:180
