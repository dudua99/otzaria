claim: func45
time: 2027-01-01T08:38:36Z
worker: 00-D
what: func45 refactor per notes/jan01.md (split42 / func45), base refactor/func44 + split41
instructions: WORKER.md + FIX.md + notes/jan01.md func45 + func32/func39 rules
progress 2027-01-01T08:44:49Z: base = origin/refactor/func44 @ 9bd3c5dee + merge origin/refactor/split41 @ 01c44dd3c = local b8db7ec7a (branch refactor/func45). Excluded files of 80 open PRs + our refactor/perf/tests branches since 27.12 (incl. stack).
candidates: _extractAsset (raw_asset_extractor, 109), cleanRawText (raw_text_cleaner, 110), TabBackgroundPainter.paint (113), SearchResultsExportAction._open (123)
wip: wip/fix-func45 (not yet pushed)
next: one commit per method, then tests branch vs base, analyze, format, ui_lint, merge-tree, prbody
