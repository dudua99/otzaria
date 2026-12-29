claim: fix-split29b
time: 2026-12-29T12:25:18Z
worker: 99-U1
what: split29b refactor (empty_library_bloc.dart, library_update_repository.dart, semantic_search_repository.dart), branch refactor/split-b-2912
instructions: notes/round29.md (split29 rules) + WORKER.md
next: check open PRs touching the 3 files, read files, start base full test run

## progress 2026-12-29T12:29:42Z
wip: wip/fix-split29b 84847baf7
instructions: notes/round29.md (split29 rules)
done so far:
- library_update_repository.dart: 4 move-only extractions (progress, delta result, exceptions, service interface); old file imports+exports them; a fixup! commit restores one line the formatter (run before pub get, so without the repo's trailing_commas config) had joined -> squash it into commit 1 when building refactor/split-b-2912 (GIT_SEQUENCE_EDITOR=: git rebase -i --autosquash upstream/dev)
- split_check.py upstream/dev HEAD: MISSING 0, names 18->18, RESULT OK
next: the big class bodies (LibraryUpdateRepository ~2200 lines, EmptyLibraryBloc ~2500, SemanticSearchRepository ~2300, already has 2 parts) need part files + private extensions; then proofs 2-6 (ref counts, analyze, full flutter test branch+base, Xvfb start)
