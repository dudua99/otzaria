QA of lib8399. DB: github.com/Otzaria/SeforimLibrary/releases/download/v44-20261218123905/seforim-schema7.db.zst.part-000 + part-001 (cat | zstd -d).
subset.py <out.db> 382,3816 builds a subset with decompressed line.content (then copy the indexes of those tables from the full DB).
build.sh <jar> compiles DibburMatchedAnchors + deps with kotlinc 2.3.20 (jars: kermit 2.0.4, kotlinx-serialization 1.10.0, sqlite-jdbc 3.47.1.0).
Main.kt runs buildDibburMatchedAnchors; Q.kt lists withoutSeifLabel changes for a book id; T.kt edge cases; check2.py checks every anchor against its dibbur.
