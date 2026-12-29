lib8399: SeforimLibrary branch otzaria @ 7d0e3e8 + patch 0001 (local branch fix/gra-oc-dibbur-anchors-8399 @ 52f141a).
Measured on a subset DB built from release v44-20261218123905 (SA OC book 382 + Gra OC book 3816, all their lines with
decompressed content in line.content, all links between them, existing link_anchor rows).
Gradle cannot build here (dl.google.com blocked for the Android plugin), so build.sh compiles DibburMatchedAnchors and its
dependencies with kotlinc 2.3.20; Main.kt runs buildDibburMatchedAnchors on a DB; Main2.kt runs the two new test scenarios.
Before: 0/9476 Gra OC links anchored. After: 8258/9476 (87.1%), Biur Halacha unaffected (0/3464 dibburim change).
verify30.txt: 30 random anchors with the base text up to the anchor point (seed 42).
