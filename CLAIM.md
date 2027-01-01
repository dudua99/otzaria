claim: tocamud6457 by worker 00-B at 2027-01-01T10:23:12Z
instructions: WORKER.md + FIX.md + notes/jan01.md section tocamud6457
plan: toc_filter.dart _amudQueryKey reads "עמוד" as Hebrew number; wip/freshg-1 test; branch fix/toc-amud-query-6457
next: read prbody/fresh0101g-qa, fetch wip/freshg-1
wip: wip/fix-tocamud6457 881e07780
done so far:
- test commit 07e0f04a2 fails on dev (toc_filter_amud_word_test + page_map_builder_test)
- fix 881e07780 in hebrewNumeralValue (one tens + one units letter, except טו/טז); tests pass
next: related tests branch vs base, analyze, merge-tree, prbody
done: prbody/tocamud6457-fix f8dc6d1c3 (branch fix/toc-amud-query-6457 @ 881e07780)
