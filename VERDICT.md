SCOUT DONE
NEEDS LOCAL RUN: the only lead that can reach the win threshold (R2 below: the warm-up search of the first smart query) needs the real v44 vectors; the cloud cannot fetch them (release pages and api.github.com answer 403, the vector asset names carry an unknown id; the model files themselves download fine by URL).

Unit btn-smart (worker 99-U9, 24.12). No branch in any repository, no PR, no comments. Area: lib/semantic_search, 47 files, 12,177 lines, all read (FILES.tsv).
ACTIONS.tsv: 46 rows for 63 handlers (S13 = 3 pointer handlers in one row; the 12 handlers of semantic_result_card.dart are the card rows S15–S23; F-d..g = 4 pass-through handlers). Plus 13 bloc handlers (5 + 8) with no UI of their own, covered by the rows that send their events.

## Candidates (all looked at)
| id | what | where | measured | decision |
|---|---|---|---|---|
| R2 | first smart query after (re)open: _open starts a warm-up search ('בריאת העולם', facet תנ״ך; ~1 s by the code's own comment) and search() does not cancel it, so on one core the user's first query shares the CPU with it | semantic_search_repository.dart:1104, 1119-1138, 597-613 | not here (needs vectors) | NEEDS LOCAL RUN; also a behaviour trade-off (the warm-up exists so the first FILTERED query is fast) |
| R1 | every search() re-runs _open → refresh(): 2× status FFI + vectorsInfo FFI + 2 File.exists + catalogue stat per query | repository:589, 1044, 954, 985, 1057; results_source:66-77 | not here | off the UI isolate, a few ms; a fast path would stop detecting model files deleted from outside → not worth the risk now |
| T1 | telemetry: every shown result is parsed again with the HTML5 parser (semanticSnippetText) on the UI isolate, 30 per page | semantic_feedback_snapshots.dart:92-122 via semantic_results_bloc.dart:732 | 6.7 ms per page of 30 (median of 10, one normal core, JIT, 300 snippets of ~360 chars from v44 tocText with 3 marks + 1 b) → ≈17–34 ms on weak | rejected: < 20% of the action (one smart query = model inference + search); next, if the probe shows a UI block over 50 ms at page arrival |
| V2 | load-more and stage emits rebuild the results frame and the facet tree, although the frame does not read isLoadingMore/morePages/message/stage | semantic_search_results_screen.dart:68-76 | not measured in the real app | next: 4 fields in copyWith, same UI; only one frame per page load → unlikely ≥20% of a load-more that waits for the engine |
| V1 | results BlocBuilder without buildWhen: a vote or a highlight batch rebuilds every visible card | results_screen:741 | not measured | next (structural change, per-card BlocSelector) |
| V6 | SettingsBloc builder without buildWhen around the list | results_screen:834 | not measured | next; gain only if settings emit while results are shown |
| R3 | fp32 passage model (168 MB) SHA-256 again after every session reopen (cache cleared in _closeSession) | repository:1156, 1394, 2573 | not measured | rare (reopen only after quantization change / install / move); next |
| P3 | releases.json read + decoded twice on the UI isolate per download/update job | semantic_release_locator.dart:81, 132 | not measured (release list needs the blocked API) | next; once per job |
| M1 | mirror job: 50 ms Timer.periodic watchdog for the whole job; pure-Dart sha256 of a multi-GB segment | semantic_mirror_update.dart:198; semantic_drive_files.dart:238 | not measured | next (USB mirror only) |
| L1 | data-failure log writes synchronously on the UI isolate | semantic_data_failure_log.dart:53-63 | - | rare (≤1 per 10 min, failure only); next |
Idle / launch: nothing in this area runs at launch or on a timer (the repository is lazy; the only timers are 2-min retries after a failure). Model + vectors stay loaded after the first smart query for the app's lifetime (no idle release) — memory on a 4 GB machine is a question for the LOCAL RUN (RSS after the first query, after 10 min idle).

## LOCAL RUN (coordinator's PC, real v44 with vectors + model installed)
1. Release build, smart search ready. Fresh launch, open the search dialog in smart mode, query "מה הדין בשכח להתפלל" ×5 launches: time click → first results (log or probe), CPU of the process.
2. Same with a local edit that skips `_warmUp()` when the open came from `search()` (repository:1104): if the first query gets ≥20% and ≥20 ms faster on a 1-core/40% profile AND a first FILTERED query (scope תנ״ך) is not slower → a unit can implement it; otherwise keep.
3. RSS right after the first query and after 10 min idle.
Measure T1 locally: `python3 -I make_snippets.py <seforim.db> /root/w/h/snippets.json`, copy snippet_text_measure_test.dart into test/, `taskset -c 0 flutter test test/snippet_text_measure_test.dart`.
