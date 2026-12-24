# שחזור המדידה של p24-reader
1. המסד: `B=https://github.com/Otzaria/SeforimLibrary/releases/download/v44-20261218123905; curl -L $B/seforim-schema7.db.zst.part-000 -o p0; curl -L $B/seforim-schema7.db.zst.part-001 -o p1; cat p0 p1 | zstd -d -o /tmp/db/seforim.db` (sha256 של הארכיון 13ba97ef…4fc7, כמו במניפסט `seforim-schema7.db.zst.manifest.json`).
2. libzstd בשם של התוסף: `mkdir -p /tmp/zlib && ln -sf /usr/lib/x86_64-linux-gnu/libzstd.so.1 /tmp/zlib/libzstandard_linux_plugin.so`. בדיקות Flutter על Linux צריכות גם `libgtk-3-dev`.
3. `cp p24_reader_probe_test.dart <repo>/test/perf/` (לא לקומיט), ואז ב-dev ובענף:
   `LD_LIBRARY_PATH=/tmp/zlib P_BOOK=רות P_CAT=4 P_FROM=0 flutter test test/perf/p24_reader_probe_test.dart`
   וגם `אסתר 4 0`, `בראשית 2 0`, `בראשית 2 1180` (P_BOOK P_CAT P_FROM). המספר: `calls={range: N}` בשורה `SCROLL`, ו-`TABSWITCH`.
