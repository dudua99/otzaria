claim: split31e
time: 2026-12-31T14:27:12Z
worker: 00-C
plan: split the next longest lib files after split31a-d (notes/dec31.md split31d + round29 split29 rules)
instructions: WORKER.md + notes/dec31.md split31/split31d + notes/round29.md split29 rules

progress 2026-12-31T14:41:12Z:
wip: wip/fix-split31e 946cd446c (3 commits on upstream/dev df9820af5)
files: lib/tools/shamor_zachor/providers/shamor_zachor_data_provider.dart (1178->767: category_tree / toc_sections / tracked_lists parts, test/shamor_zachor 222 pass each commit); next lib/semantic_search/view/semantic_search_results_screen.dart (1146). No open PR (71 open, 14:30Z) touches either.
env: flutter 3.50.1 /root/flutter, apt libgtk-3-dev; tools /tmp/sc/carve.py rng.py qualify.sh (local)
next: split semantic_search_results_screen.dart, then proofs (split_check, ref counts, flutter analyze, ui_lint, tests branch vs dev, Xvfb start), TABLE/BODY/VERDICT

progress 2026-12-31T14:59:45Z:
wip: wip/fix-split31e be469044a (5 commits on upstream/dev df9820af5; = tmp/split31e-probe)
done so far: data provider 1178->767 (3 parts), semantic results screen 1146->508 (2 parts). split_check: MISSING 10 = static prefixes only, names 11->11; ref counts equal (+13 ShamorZachorDataProvider = 3 ext headers + 10 prefixes, +2 _SemanticSearchResultsScreenState headers); flutter analyze whole clean; ui_lint 0 new, baseline unchanged; related tests branch = dev 1590/13/1 (same root-only failure semantic_models_test).
running: fork Actions Flutter Tests 52985514270 on tmp/split31e-probe; dev baseline = run 52985300324 (tmp/dead31-dev = df9820af5)
next: Xvfb app start (shamor zachor + semantic screen), compare CI, TABLE/BODY/VERDICT, final branch refactor/split31-e, delete tmp/split31e-probe
heartbeat: 2026-12-31T15:25:26Z (loop)

done: prbody/split31e-fix c530308 (READY, refactor/split31-e @ be469044a) 2026-12-31T15:27:06Z
