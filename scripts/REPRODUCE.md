# Reproduce (Linux x64, 4 cores, 15 GB RAM)

```bash
# library v44 (release parts, sha256 checked against the release manifest)
base=https://github.com/Otzaria/SeforimLibrary/releases/latest/download
curl -sSfLO $base/seforim-schema7.db.zst.part-000; curl -sSfLO $base/seforim-schema7.db.zst.part-001
cat seforim-schema7.db.zst.part-00* > seforim-schema7.db.zst   # sha256 13ba97ef…94fc7
zstd -d --long=31 seforim-schema7.db.zst -o seforim.db           # 4,441,571,328 bytes, 8,068,680 lines

# present prebuilt index (otzaria_search_engine 7.6.2), sha256 a59ace02…a7ef
curl -sSfLO $base/otzaria-library-index.tar.zst.part-000; curl -sSfLO $base/otzaria-library-index.tar.zst.part-001
cat otzaria-library-index.tar.zst.part-00* | zstd -d --long=31 | tar -x

# new engine (SeforimSearchEngine 50fedd9)
git clone https://github.com/Otzaria/SeforimSearchEngine sse && cd sse
git submodule update --init engine/tantivy engine/SeforimSemanticSearch
CARGO_PROFILE_RELEASE_LTO=false CARGO_PROFILE_RELEASE_CODEGEN_UNITS=16 \
  cargo build --release -p seforim-engine --no-default-features --features onnx
# otzaria/demo/pubspec.yaml: hooks.user_defines.otzaria_search: {source: file, path: <abs>/target/release/libseforim_search_native.so}
cd otzaria/demo && dart pub get
dart run bin/otzaria_demo.dart build --db seforim.db --index marks-parts --keep-marks --text-parts
dart run bin/otzaria_demo.dart build --db seforim.db --index plain
dart run bin/otzaria_demo.dart build --db seforim.db --index nopos --keep-marks --text-parts --no-positions

# per-component / per-field sizes (tantivy space_usage): scripts/spaceuse_main.rs + spaceuse_Cargo.toml
cargo build --release && target/release/spaceuse <index dir>
# download size of an index archive
tar -C marks-parts -cf - . | zstd -19 -T4 --long=31 -o marks-parts.tar.zst
```
