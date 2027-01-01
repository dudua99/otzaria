claim flaky0101
start: 2027-01-01T08:13:14Z
worker: 00-B
instructions: FIX.md + notes/jan01.md section flaky0101
plan: collect flaky tests (CI runs of Otzaria/otzaria last 7 days + bot comments #5216), cause per test, repairs on tests/flaky-0101
heartbeat: 2027-01-01T08:15:07Z
source: Otzaria/otzaria runs + #5216 comments are NOT reachable (API/web 403, add_repo refused: same-name repo). Substitute: fork runs last 7 days (29 Flutter Tests, 2 failures = known daf_selection_actions_test compile error, no run_attempt>1) + prbody reports since 25.12.
candidates: library_index_life_test "an update while the first build runs is built too" (fix8445-fix: unstable on dev); library_release_network_message (covered by tests0101); plugin_disable_other_window (fixed in close7883f)
next: install flutter 3.50.1, stress library_index_life_test
heartbeat: 2027-01-01T08:35:17Z
wip: wip/fix-flaky0101 9b166c60a
found: library_index_life_test "an update while the first build runs is built too": 1/24 under load on dev (Bad state: seforim.db is held for an external write, from the first index() -> _untilSearchable -> _openNow). Deterministic proof: a 1 s external write -> 4/4 fail on dev; waiting for libraryJob==build first -> pass.
next: stress repaired test 8x3 under load, related tests, BODY/VERDICT
done: prbody/flaky0101-fix 9714b6b6e (tests/flaky-0101 @ 7f9252b2d) 2027-01-01T08:49:32Z
