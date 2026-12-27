claim: fix-load-newsearch
time: 2026-12-27T13:52:24Z
worker: 00-W3
plan: measure app side of search with new engine (load-newsearch queue row), fix largest app-side item
instructions: FIX.md + notes/round24.md + notes/load27.md
wip: wip/fix-load-newsearch (not yet)
done so far:
- read load27.md, round24.md, prbody/load-search-fix, prbody/eng99-fix, PR #8336 (lexicons on demand; do not touch seforim_backend lexicons)
next: Flutter 3.50.1 + v44 DB download, build index with eng99 probe (wip/eng99 probe/real_library.dart, ~9 min), then a counting probe of SearchBloc over the real engine per user action
heartbeat: 2026-12-27T13:53:30Z
