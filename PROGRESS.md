# 6805 stage C — progress log

- 2026-12-07 08:30Z: inputs downloaded and verified (sha256 all match ROOT.md):
  Sefaria archive 6c6a7adb…a01c (release_metadata 0d8b4158…dbfd9), otzaria_latest.zip 7aa72f6b…5289 (provenance target b51a108c),
  fordb_latest.zip a2500c01…2097, acronymizer.db (20261125.72) 8eefc174…19e3.
- Trees: v1 = SeforimLibrary adb91b28 + local_workarounds; v2 = adb91b28 + `git am fix-6805.patch` (→ a061a1a5, applied cleanly) + local_workarounds.
  SeforimMagicIndexer a5a0245b in both. JDK Oracle 25.0.5.1.
- 08:36Z: v1 Sefaria phase (`:sefariasqlite:generateSefariaSqlite`) started.
