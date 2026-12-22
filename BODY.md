# 7625f — CI failure of engine PR #125 (locate_matches_the_paged_ranking_across_segments_and_deletes)

## Cause (proven, not a locate bug)
The test builds 6 segments, then deletes one row of every book + all of book 1 and commits. The engine writer's
`SizeAwareMergePolicy` then starts **background reclaim merges** of the delete-heavy segments. When they finish they
commit new segment metas, and the reader (`ReloadPolicy::OnCommitWithDelay`, search_engine.rs:6401) reloads in the
middle of the test loop. `full_page()` and `locate()` then read two different index snapshots: in Relevance order the
tie-break (DocAddress = segment order) and BM25 statistics (deleted docs purged) change, so positions move.

Proof (scratch test, not committed): run the setup, take the pages, sleep 3 s, reload:
```
before=["b3cb3fb4:2/3", "5fbb49ec:2/3", "45e27367:2/3", "79ef1078:2/3", "fac43ffe:2/3"]
after =["ec29bda8:2/2", "1bc41bd2:2/2", "44b11c10:2/2", "373e89fb:2/2", "a5781bb9:2/2"]   <- all 5 segments rewritten, deletes purged
MISMATCH Relevance /root/a: locate=Some(0) old page=Some(1)
MISMATCH Relevance /root/b: locate=Some(1) old page=Some(2)
MISMATCH Relevance /root/b/y: locate=Some(1) old page=Some(3)
MISMATCH Relevance /root/c: locate=Some(2) old page=Some(0)
fresh-snapshot mismatches=0   <- page + locate on the SAME (new) snapshot, all 3 orders x 3 groupings x 5 targets
```
So on one snapshot locate == paged ranking; the failure is only the snapshot change between the two calls.

Reproduction of the CI flake with the unpatched test binary (47e2ba3), 12 busy-loop CPU hogs on 4 cores, 4 parallel loops:
**3 failures / 40 runs**. Without load 0/100 (that's why default/onnx jobs passed by luck).

## Fix (test only)
`disable_auto_merge(&mut engine)` (existing helper, `NoMergePolicy`, search_engine_tests.rs:1650) at the start of
`locate_matches_the_paged_ranking_across_segments_and_deletes`, and in `ranking_fixture()` (used by
`locate_matches_the_paged_ranking`, `locate_fuzzy_and_advanced_match_their_paged_ranking`,
`locate_user_regex_matches_its_stream_and_honours_cancel`). The test still has >1 segment and real deleted docs
(assert kept). The fixture has one commit and no deletes (no reclaim candidate today), so there it is defensive only.
`locate_finds_categories_merged_beyond_the_sibling_cap` and `locate_grouped_above_the_group_cap`: one commit, no
deletes, a single segment — no merge candidate, no race; left unchanged. No sleeps/retries.

## Checks (engine, Linux, cargo 1.97)
- patched test under the same CPU load: **0 / 200** failures
- all 7 `locate_` tests, 200 loops: 0 failures
- `cargo test --locked --all-targets --features semantic-mock`: 1648 passed, 0 failed (lib: 1422 passed, 42 ignored)
- `cargo test --locked --all-targets` (default): 1278 passed, 0 failed
- `cargo fmt --check`: clean; `cargo clippy --locked --all-targets --features semantic-mock`: 0 warnings
- onnx job not run here (needs model download); the change is test-only and feature-independent.

## For the later app PR
The app's page request and locate request also hit a live reader. After locate returns N, the caller must check that the
result at N (page containing N) is in the target facet; if not, the index changed in between — re-run locate once
(or fall back to a normal scroll) instead of scrolling to a stale position.
