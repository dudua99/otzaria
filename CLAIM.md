claim: 2027-01-01T06:28:09Z worker 00-B
item: func43 refactor per notes/jan01.md split40/func43 + dec31.md func32 rules
instructions: notes/jan01.md split40/func43, notes/dec31.md func32/split33, notes/round29.md
wip: wip/fix-func43 (none yet)
next: read rules, build base
base: refactor/split-round-0101 b81219b95 + merge split39 f2f30c489 + merge func42 e65c3d60a = 02cbf251d (local)
files taken (split40: please avoid): lib/pdf_book/utils/pdf_font_fallback.dart, lib/tzurat_hadaf/utils/talmud_daf_locator.dart, lib/search/models/personal_notes_query_plan.dart, lib/plugins/declarative/compiler/declarative_program_compiler.dart (_validateValue)
next: read the 4 methods, one commit per method
heartbeat: 2027-01-01T06:29:06Z
wip: wip/fix-func43 5b32e57c7 (3 commits on base 02cbf251d = split-round-0101 b81219b95 + merge split39 + merge func42)
done so far:
- 7cd41b928 _validateValue -> _referenceKind; e48f0f90e locateTalmudDaf -> _entriesCoveringLine, _locationFromSources; 5b32e57c7 planPersonalNotesQuery -> _unsupportedOptions, _supportedPlan
- skipped PdfFontFallback.documentRef (recursive async closures, would only move complexity)
- split_check MISSING 10, all explained (assignment -> return; putIfAbsent joined on one line)
running: flutter test -j 2 test/plugins/declarative test/personal_notes test/tzurat_hadaf test/search on branch (/home/user/otzaria) and base worktree /home/user/fb @ 02cbf251d
next: compare counts, flutter analyze, ui_lint, merge-tree vs open PRs, TABLE.tsv + BODY + VERDICT, push refactor/func43
heartbeat: 2027-01-01T06:30:58Z
done: prbody/func43-fix b50cff90c (branch refactor/func43 @ 5b32e57c7) 2027-01-01T06:47:12Z
