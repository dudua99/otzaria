# btn-search4 — what btn-search3 left (24.12)
Rules: notes/round24.md + notes/btn.md, QUALITY FIRST. Read prbody/btn-search3-fix:VERDICT.md section "Left" first, FILES.tsv and ACTIONS.tsv there, and prbody/btn-search2-* + prbody/btn-nav-* (the in-book search changes that are on their way to a PR; measure on top of their combined branch perf/in-book-search-btn-search2-qa if it exists).
1. In-book search in the real app: open the pane, key → highlight, next/previous, clear, close, a user regex, advanced options, PDF. Normal and weak, press → visible.
2. The rest of lib/search: 80 files, 27,604 lines, none read yet: every handler and every build().
3. lib/indexing: indexing_repository.dart ~1010-2290 and 2480-3342 and the 29 small files.
Do not touch what notes/perf-avoid-files.md lists. The library-search results screen waits for #8046.
Result: prbody/btn-search4-fix.
