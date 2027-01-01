claim flaky0101
start: 2027-01-01T08:13:14Z
worker: 00-B
instructions: FIX.md + notes/jan01.md section flaky0101
plan: collect flaky tests (CI runs of Otzaria/otzaria last 7 days + bot comments #5216), cause per test, repairs on tests/flaky-0101
heartbeat: 2027-01-01T08:15:07Z
source: Otzaria/otzaria runs + #5216 comments are NOT reachable (API/web 403, add_repo refused: same-name repo). Substitute: fork runs last 7 days (29 Flutter Tests, 2 failures = known daf_selection_actions_test compile error, no run_attempt>1) + prbody reports since 25.12.
candidates: library_index_life_test "an update while the first build runs is built too" (fix8445-fix: unstable on dev); library_release_network_message (covered by tests0101); plugin_disable_other_window (fixed in close7883f)
next: install flutter 3.50.1, stress library_index_life_test
