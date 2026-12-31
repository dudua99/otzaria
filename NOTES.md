# mem31 wip
- app built from upstream/dev aa70ad07f in a worktree (/home/user/base) with build.sh (env.sh = CI Linux env).
- library: v44 seforim.db (sha of parts checked against manifest) at ~/.local/share/otzaria/books.
- PDF of 300 pages: /tmp/w/pdf/p300.pdf from gen_pdf300.py.
- search index (new engine): `build/linux/x64/profile/bundle/otzaria build-release-index --library ~/.local/share/otzaria/books --index ~/.local/share/otzaria/index --data ~/.local/share/otzaria`
- run: copy mem31_test.dart to integration_test/, then
  `xvfb-run -a -s "-screen 0 1600x1000x24" flutter drive --profile -d linux --driver=test_driver/integration_test.dart --target=integration_test/mem31_test.dart --dart-define=MEM_OUT=/tmp/w/mem31 --dart-define=CYCLES=5 --dart-define=WAIT_MIN=2`
