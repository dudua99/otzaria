# speed68 (worker 00-B, 01.01)
Base upstream/dev 32216a1b2. Scripts from wip/fix-speed45 + make_session_ten.py (window1: 10 tabs: Bereshit+3 comm, Shemot, Berakhot page shape, PDF, search, calendar, Mishna Berura, Vayikra+Rashi, Shabbat, Devarim; window2: Bamidbar, Bereshit+2 comm).
lib v44 seforim.db sha256 71fa24b0dbc2cddfe24304faf365e788c23f80e2105a69500106cee35d905c2b
setup: measure/setup.sh; build: measure/build.sh <tree>; instrumented tree = measure/apply.sh on a worktree (never commit)
run: measure/run_ten.sh <bundle> <out.json> launch:90,idle:600,hidden:180 [tabs]
