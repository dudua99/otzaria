# engcheck108 wip (00-A)
- corpus.py (from wip/fix-idxsize8533) on seforim.db v41 (SeforimLibrary release v41-20261126162443, seforim-schema7.db.zst.part-000/001) -> pages10000.jsonl
- engine worktrees: v0.3.5 and 6ff4dc32, `cargo build --release --locked -p seforim-engine --no-default-features --features onnx` (FAISS not needed for the lexical index)
- demo pubspec: user_defines otzaria_search source: file, path to target/release/libseforim_search_native.so
- mk108.dart (v0.3.5 package): ROUNDS re-index rounds, FLUSH_MB=4, close + reopen at once -> orphans
- rows108.dart (6ff package): modes search / writer / merge / query
