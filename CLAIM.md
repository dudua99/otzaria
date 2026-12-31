claim: fix-a11y31
time: 2026-12-31T07:47:36Z
worker: 00-E
instructions: FIX.md + notes/dec31.md section a11y31
plan: read prbody/winreader30-fix, winsem30, wincaret30, PR #8576; find proven a11y gaps with failing semantics tests; build first three branches; TABLE.tsv + MANUAL.md
heartbeat: 2026-12-31T07:51:50Z
done so far: winreader30 TABLE read (rows 1-3,9 = winsem30; 5 = wincaret30). Gaps chosen (proven by grep, tests next): G1 search-results MergedSiblingsSection toggle has no expanded state (tantivy_search_results.dart ~1880); G2 reader heading lines (<h1-6>) have no header semantics; G3 search card with preview on: activation only toggles preview, no 'open' semantics action. Listed only: context-menu action on reader lines, PDF text select, high contrast (MediaQuery.highContrastOf unused).
next: failing semantics tests per gap on branches fix/a11y-*-a11y31
heartbeat: 2026-12-31T07:56:03Z
done: G2 headings: branch fix/reader-heading-semantics-a11y31 (local) test commit + fix in SmartTextWidget._withHeadingSpacing (Semantics header+headingLevel); test 10/10 after, 8 fail before. Env: apt libgtk-3-dev needed.
next: push wip/fix-a11y31, cost measurement (nodes/frame, 20k lines), G1 siblings expanded (ExpandingChevron), G3 search card open action
