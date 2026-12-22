claim: qa-7973b
time: 2026-12-22T15:50:00Z
worker: 99-U7
instructions: QA.md + QUEUE line 7973b qa + prbody/7973b-fix + notes/rest22.md
wip: wip/qa-7973b (none yet)
next: read QA.md, fix result
progress 2026-12-22T15:51:08Z: fail-on-base confirmed (personal_books test 'ראשונים בענין' fails on f4a5074dc); era hits are official-only (no dup). running test/find_ref + importers branch vs base (logs /tmp, rerun: flutter test -j 1 test/find_ref + grep -rl find_ref_repository.dart test)
next: counts, analyze/format/uilint, merge-tree, other era words + cost, prbody
progress 2026-12-22T16:04:04Z: QA commits pushed 196a88ed6 (test other era word/order/dup) + 5b347a24d (skip second run without personal/attached books; v44: era query 1-2ms -> ~200ms with toggle on otherwise). branch suite re-running.
next: counts, prbody/7973b-qa
done: prbody/7973b-qa 45198d7 (branch @ 5b347a24d) 2026-12-22T16:10:20Z
