# idxsize8533 wip
- corpus.py: pages from seforim.db v41 (HTML + marks stripped, 70 chars x 35 lines per page, 300 pages per book, seed 8533) -> pages3000/pages10000.jsonl
- idxsize.rs: copy into otzaria_search_engine v7.0.1 rust/examples; `cargo run --release --example idxsize <corpus> <dir> <commitEveryBooks>`
- idxsize.dart: copy into SeforimSearchEngine v0.3.5 otzaria/demo/bin; `dart run bin/idxsize.dart <corpus> <root> <libseforim_search_native.so>`
