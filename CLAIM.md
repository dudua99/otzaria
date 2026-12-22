claim fix-7845b
started: 2026-12-22T11:56:57Z
worker: 99-U9
what: #7845 old smart-search segments cleanup per notes/7845b.md
instructions: FIX.md + notes/7845b.md
progress 2026-12-22T11:59:34Z:
- engine = Otzaria/otzaria_search_engine e5b040a (7.6.2), vector store = Otzaria/otzaria-semantic-search 05693cf (segment_set/mod.rs: collect_garbage, retire_previous)
- app: semantic_search_repository.dart _compact/_shouldRetirePrevious (bae402b4e) calls retirePreviousOpenedSemanticGeneration once per generation
- running: cargo test --features semantic-mock --test semantic_artifact (build in /tmp/w/engine/rust) to reproduce A->B->C with a session open
next: add rust test: install A, open session, install B (reload), retire; list segments/ PREVIOUS
done: prbody/7845b-fix 8e4f97b (NOT READY, NEEDS REPORT + WINDOWS-LOCAL-CHECK)
