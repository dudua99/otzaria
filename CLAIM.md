claim fix-7669r
time: 2026-12-23T06:46:35Z
worker: 99-U9
will do: PR #7669 rebase on dev, SourceSelection + Tur seif spaces normalised after selection restore; then 4394p/4394q -r23
instructions: FIX.md + notes/pr23.md section 7669r
wip: wip/fix-7669r (not yet)
next: read code
wip: wip/fix-7669r 255319471
done so far (2026-12-23T06:55:40Z):
- PR branch adf7ca7b0 rebased clean on upstream/dev 5d9aabf7e
- failing test bb068517d (selected_text_copy_test 'בטור: רווחי תג הסעיף...'): markers leaked when copy channel hides them
- fix 255319471: withTurSeifSpaces moved after SourceSelection restore (selected_text_copy.dart)
next: full related tests branch vs base, analyze, ui_lint, then 4394p/4394q -r23 rebases
2026-12-23T06:58:42Z: pushed feat/commentary-marker-spacing-4394f-r23 @255319471, feat/oc-beer-heitev-shaarei-teshuva-4394p-r23 @3a941b924, feat/page-shape-commentary-markers-4394q-r23 @233e7bc38 (clean rebases). conflicts vs open PRs: none new. analyze/format/ui_lint clean.
running: related tests (/tmp/tests7669.txt = PR tests + importers of selected_text_copy/restore/inline_section_markers/text_renderer_service) branch vs upstream/dev
next: counts, tests of 4394p/q r23, prbody/7669r-fix
done: prbody/7669r-fix 3b92260bb (2026-12-23T07:12:10Z)
