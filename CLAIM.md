claim: qa-split31e by worker 00-A at 2026-12-31T15:30:22Z
instructions: QA.md + notes/dec31.md split31/split31d + notes/round29.md split29 rules
wip: none yet
done so far:
- claimed
next: read prbody/split31e-fix, verify moves
heartbeat: 2026-12-31T15:31:33Z
- worktree of refactor/split31-e @ be469044a; split_check same as author (MISSING 10 = prefixed refs, names 11->11)
- found: _closePreview IS torn off 3x (onClose/onClosePreview); receivers (BookPreviewPanel, AdaptiveSidePane, SearchResultsLayout) never compare callbacks -> harmless, note only
next: analyze/format/ui_lint, related tests branch vs dev, merge-tree dev 7c7efc06c + open PRs, check CI runs of author

takeover: 2026-12-31T17:08:59Z from 6ada2fd13 (worker 00-B; last commit 98 min ago)
next: analyze/format/ui_lint, related tests branch vs dev, merge-tree, CI runs of author, prbody/split31e-qa

heartbeat 2026-12-31T17:15:17Z: split_check same as author (MISSING 10 = class prefixes inside extensions), per-commit analyze clean (5), format clean, tear-offs: only _closePreview, receivers never compare. running /tmp/w/qa4.sh (shamor_zachor + semantic_search + subclass tests) branch vs df9820af5

done: prbody/split31e-qa c241efbcd (READY, no new commits; branch refactor/split31-e @ be469044a) 2026-12-31T17:32:18Z
