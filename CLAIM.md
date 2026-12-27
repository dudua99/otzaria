claim: fix-load-newsearch
time: 2026-12-27T13:52:24Z
worker: 00-W3
plan: measure app side of search with new engine (load-newsearch queue row), fix largest app-side item
instructions: FIX.md + notes/round24.md + notes/load27.md
wip: wip/fix-load-newsearch (not yet)
done so far:
- read load27.md, round24.md, prbody/load-search-fix, prbody/eng99-fix, PR #8336 (lexicons on demand; do not touch seforim_backend lexicons)
heartbeat: 2026-12-27T13:53:30Z
- v44 at /root/eng99lib/library/seforim.db, index build running (eng99 probe test/nsprobe/build_index_test.dart; needs libgtk-3-dev for native assets + LD_LIBRARY_PATH with libzstandard_linux_plugin.so symlink)
- probe written: counting engine proxy + BlocObserver, scenario open/submit/loadmore x3/filter/order/resolve/close
next: run scenario probe, build LOADS table
heartbeat: 2026-12-27T14:02:10Z
