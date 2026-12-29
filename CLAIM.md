claim: fix-taam8469
time: 2026-12-29T17:57:45Z
worker: 99-U1
instructions: FIX.md + notes/new29d.md section taam8469

update: 2026-12-29T18:13:00Z
wip: wip/fix-taam8469 ee757ebba
done so far:
- failing test test/search/snippet_taamim_font_test.dart (4 fail on dev) + gematria card test
- fix in SnippetBuilder (_taamimFallbackFamily) + personal notes, pdf empty query, gematria, correction editor
- root cause f70c1cef2 (#2727) without c071ba2bf (#1028) fallback
next: related suites branch vs base (../base worktree), ui_lint, merge-tree, real shots

heartbeat: 2026-12-29T18:17:52Z running related suites branch+base (/tmp/w/*.log), shots harness prepared

heartbeat: 2026-12-29T18:33:08Z shots done qa-shots/taam8469-real d9fd2c374 (global before Rubik / after FrankRuhlCLM); suites still running

done: prbody/taam8469-fix 1b981b2fe151a7af26eaac029c74bfb8a039bfc8 (branch fix/search-taamim-font-8469 @ ee757ebba, shots qa-shots/taam8469-real d9fd2c374, report prbody/taam8469-shots)
