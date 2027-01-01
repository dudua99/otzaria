claim: fix-fix8617
time: 2027-01-01T03:11:27Z
worker: 00-E
instructions: WORKER.md + FIX.md + notes/jan01.md section fix8445/fix8617/fix8157 + prbody/fresh0101-qa part 3 + wip/fresh-3
wip: wip/fix-fix8617 (none yet)
next: read fresh0101-qa part 3, run failing test from wip/fresh-3 on dev
progress 2027-01-01T03:16:00Z: wip: wip/fix-fix8617 13afb7916 (test + fix). New test test/find_ref/find_ref_parasha_joined_heading_test.dart fails on dev (4 of 5), passes.
open item: "פרשת" in parent heading + name in child heading still fails in the per-heading indexes (alt_toc_flat_index, seforim_repository ownTokens); works in find_ref_repository (wholePath).
running: flutter test test/find_ref + importers on branch and dev
next: counts, analyze/format/ui_lint, merge-tree, prbody/fix8617-fix
done: prbody/fix8617-fix 14b7fa75c (2027-01-01T03:26:07Z) READY, fix/find-ref-joined-portions-8617 @ 13afb7916
